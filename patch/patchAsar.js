"use strict";
/**
 * Zero-dependency, integrity-preserving Electron ASAR patcher for Antigravity 2.x (incl. 44.9.1).
 * Preserves all `unpacked: true`, `executable: true`, and `integrity` metadata for untouched files,
 * updates only `dist/utils.js`, `dist/ipcHandlers.js`, and `dist/pixelTheme.js`, and verifies the
 * resulting archive before returning.
 *
 * Usage: node patch/patchAsar.js <inputAsar> <outputAsar> <injectorPath>
 */

const fs = require("fs");
const crypto = require("crypto");
const vm = require("vm");

const BLOCK_SIZE = 4 * 1024 * 1024; // 4 MiB (matches @electron/asar default)

function computeIntegrity(buf) {
  const hash = crypto.createHash("sha256").update(buf).digest("hex");
  const blocks = [];
  if (buf.length === 0) {
    blocks.push(crypto.createHash("sha256").update(Buffer.alloc(0)).digest("hex"));
  } else {
    for (let off = 0; off < buf.length; off += BLOCK_SIZE) {
      const slice = buf.subarray(off, Math.min(off + BLOCK_SIZE, buf.length));
      blocks.push(crypto.createHash("sha256").update(slice).digest("hex"));
    }
  }
  return { algorithm: "SHA256", hash, blockSize: BLOCK_SIZE, blocks };
}

function readAsar(asarPath) {
  const buf = fs.readFileSync(asarPath);
  if (buf.length < 16) {
    throw new Error("Invalid ASAR: file too small");
  }
  const sizeBufPayloadSize = buf.readUInt32LE(0);
  const headerSize = buf.readUInt32LE(4);
  const headerPayloadSize = buf.readUInt32LE(8);
  const jsonLen = buf.readUInt32LE(12);
  if (sizeBufPayloadSize !== 4) {
    throw new Error("Unexpected ASAR pickle prefix: " + sizeBufPayloadSize);
  }
  if (16 + jsonLen > buf.length || 8 + headerSize > buf.length) {
    throw new Error("Corrupted ASAR header bounds");
  }
  const header = JSON.parse(buf.subarray(16, 16 + jsonLen).toString("utf8"));
  const dataOffset = 8 + headerSize;
  return { buf, header, dataOffset, headerPayloadSize };
}

function extractEntryBuffer(asar, entry) {
  if (!entry || entry.unpacked) {
    return null;
  }
  const start = asar.dataOffset + parseInt(entry.offset, 10);
  const end = start + entry.size;
  if (end > asar.buf.length) {
    throw new Error("Entry out of ASAR bounds");
  }
  return asar.buf.subarray(start, end);
}

function patchUtilsJs(code) {
  if (code.includes("pixelTheme_1")) {
    return { code, changed: false };
  }

  const A1 = 'const loadingOverlay_1 = require("./loadingOverlay");';
  const A2 = "(0, loadingOverlay_1.attachLoadingOverlay)(win, foregroundColor, backgroundColor);";
  const A4 = "const backgroundColor = isLight ? '#FAFAFA' : '#131313';";
  const A5 = "const foregroundColor = isLight ? '#383A42' : '#FAFAFA';";

  // Support both Antigravity 44.9.1 (BaseWindow + loadHubWindowUrl) and older BrowserWindow builds
  const A3_NEW = "void loadHubWindowUrl(win, url, { skipBootstrapMint });";
  const A3_OLD = "void win.loadURL(url);";
  const A3 = code.includes(A3_NEW) ? A3_NEW : A3_OLD;

  const A6_NEW = "titleBarOverlay: isMacOS() || customWindowControls";
  const A6_OLD = "titleBarOverlay: isMacOS()";
  const A6 = code.includes(A6_NEW) ? A6_NEW : A6_OLD;

  for (const anchor of [A1, A2, A3, A4, A5, A6]) {
    if (!code.includes(anchor)) {
      throw new Error("Missing anchor in dist/utils.js: " + anchor);
    }
  }

  let out = code;
  out = out.replace(A1, A1 + '\nconst pixelTheme_1 = require("./pixelTheme");');
  out = out.replace(
    A2,
    "(0, pixelTheme_1.attachPixelLoadingOverlay)(win, foregroundColor, backgroundColor);"
  );
  out = out.replace(A3, "(0, pixelTheme_1.attachPixelTheme)(win);\n    " + A3);
  out = out.replace(
    A4,
    "const pixelChrome_1 = (0, pixelTheme_1.chromeColors)(isLight);\n    const backgroundColor = pixelChrome_1.background;"
  );
  out = out.replace(A5, "const foregroundColor = pixelChrome_1.foreground;");
  if (A6 === A6_NEW) {
    out = out.replace(
      A6_NEW,
      "titleBarOverlay: !(0, pixelTheme_1.wantsNativeCaption)() || isMacOS() || customWindowControls"
    );
  } else {
    out = out.replace(
      A6_OLD,
      "titleBarOverlay: !(0, pixelTheme_1.wantsNativeCaption)() || isMacOS()"
    );
  }

  return { code: out, changed: true };
}

function patchIpcHandlersJs(code) {
  if (code.includes("__pixelNoNativeCaption")) {
    return { code, changed: false };
  }
  const H_NEW = "if (win && !(0, utils_1.isMacOS)() && !(0, utils_1.hasCustomWindowControls)(win)) {";
  const H_OLD = "if (win && process.platform === 'win32') {";
  if (code.includes(H_NEW)) {
    return {
      code: code.replace(
        H_NEW,
        "if (win && !(0, utils_1.isMacOS)() && !(0, utils_1.hasCustomWindowControls)(win) && !win.__pixelNoNativeCaption) {"
      ),
      changed: true,
    };
  }
  if (code.includes(H_OLD)) {
    return {
      code: code.replace(
        H_OLD,
        "if (win && process.platform === 'win32' && !win.__pixelNoNativeCaption) {"
      ),
      changed: true,
    };
  }
  return { code, changed: false };
}

function writeAsar(outputPath, header, chunks) {
  const jsonBuf = Buffer.from(JSON.stringify(header), "utf8");
  // Chromium Pickle string format:
  //   headerPickle: uint32(payloadSize) + uint32(jsonBuf.length) + jsonBuf + zero-pad to 4-byte boundary
  //   sizePickle:   uint32(4) + uint32(headerPickle.length)
  const padLen = (4 - (jsonBuf.length % 4)) % 4;
  const headerPayloadSize = 4 + jsonBuf.length + padLen;
  const headerPickle = Buffer.alloc(4 + headerPayloadSize);
  headerPickle.writeUInt32LE(headerPayloadSize, 0);
  headerPickle.writeUInt32LE(jsonBuf.length, 4);
  jsonBuf.copy(headerPickle, 8);

  const sizePickle = Buffer.alloc(8);
  sizePickle.writeUInt32LE(4, 0);
  sizePickle.writeUInt32LE(headerPickle.length, 4);

  const fd = fs.openSync(outputPath, "w");
  try {
    fs.writeSync(fd, sizePickle);
    fs.writeSync(fd, headerPickle);
    for (const chunk of chunks) {
      if (chunk.length > 0) {
        fs.writeSync(fd, chunk);
      }
    }
  } finally {
    fs.closeSync(fd);
  }
}

function verifyAsar(asarPath) {
  const parsed = readAsar(asarPath);
  const dist = parsed.header.files && parsed.header.files.dist && parsed.header.files.dist.files;
  if (!dist || !dist["utils.js"] || !dist["pixelTheme.js"]) {
    throw new Error("Verification failed: missing dist/utils.js or dist/pixelTheme.js");
  }
  // Syntax-check all 3 JS files via vm.Script
  for (const name of ["utils.js", "ipcHandlers.js", "pixelTheme.js"]) {
    if (!dist[name]) continue;
    const raw = extractEntryBuffer(parsed, dist[name]).toString("utf8");
    new vm.Script(raw, { filename: "dist/" + name });
  }
  // Verify every packed file offset/size stays inside archive bounds
  let packedCount = 0;
  let unpackedCount = 0;
  function walk(node) {
    if (node.files) {
      for (const k of Object.keys(node.files)) walk(node.files[k]);
    } else if (node.unpacked) {
      unpackedCount++;
    } else if (node.link) {
      // symlink
    } else {
      packedCount++;
      const start = parsed.dataOffset + parseInt(node.offset, 10);
      const end = start + node.size;
      if (end > parsed.buf.length || start < parsed.dataOffset) {
        throw new Error("Verification failed: packed file out of bounds");
      }
    }
  }
  walk(parsed.header);
  return { packedCount, unpackedCount, totalSize: parsed.buf.length };
}

function main() {
  const [, , inputAsar, outputAsar, injectorPath] = process.argv;
  if (!inputAsar || !outputAsar || !injectorPath) {
    console.error("Usage: node patchAsar.js <inputAsar> <outputAsar> <injectorPath>");
    process.exit(1);
  }

  const asar = readAsar(inputAsar);
  const distFiles = asar.header.files && asar.header.files.dist && asar.header.files.dist.files;
  if (!distFiles || !distFiles["utils.js"]) {
    throw new Error("dist/utils.js not found inside " + inputAsar);
  }

  const origUtils = extractEntryBuffer(asar, distFiles["utils.js"]).toString("utf8");
  const patchedUtils = patchUtilsJs(origUtils);

  let patchedIpc = null;
  if (distFiles["ipcHandlers.js"]) {
    const origIpc = extractEntryBuffer(asar, distFiles["ipcHandlers.js"]).toString("utf8");
    patchedIpc = patchIpcHandlersJs(origIpc);
  }

  const injectorBuf = fs.readFileSync(injectorPath);
  const existingInjector = distFiles["pixelTheme.js"]
    ? extractEntryBuffer(asar, distFiles["pixelTheme.js"])
    : null;

  const injectorChanged = !existingInjector || !existingInjector.equals(injectorBuf);
  const needsRepack =
    patchedUtils.changed || (patchedIpc && patchedIpc.changed) || injectorChanged;

  if (!needsRepack && inputAsar === outputAsar) {
    console.log("UP_TO_DATE");
    process.exit(0);
  }

  // Prepare overrides map (relative paths inside archive)
  const overrides = new Map();
  overrides.set("dist/utils.js", Buffer.from(patchedUtils.code, "utf8"));
  if (patchedIpc) {
    overrides.set("dist/ipcHandlers.js", Buffer.from(patchedIpc.code, "utf8"));
  }
  overrides.set("dist/pixelTheme.js", injectorBuf);

  // Ensure dist/pixelTheme.js entry exists in header
  if (!distFiles["pixelTheme.js"]) {
    distFiles["pixelTheme.js"] = { size: 0, offset: "0" };
  }

  // Rebuild compact payload preserving exact metadata for all untouched entries
  const chunks = [];
  let cursor = 0;

  function rebuild(node, prefix) {
    if (node.files) {
      for (const name of Object.keys(node.files)) {
        const rel = prefix ? prefix + "/" + name : name;
        rebuild(node.files[name], rel);
      }
      return;
    }
    if (node.unpacked || node.link) {
      return;
    }
    let data;
    if (overrides.has(prefix)) {
      data = overrides.get(prefix);
      node.size = data.length;
      node.offset = String(cursor);
      node.integrity = computeIntegrity(data);
    } else {
      data = extractEntryBuffer(asar, node);
      node.offset = String(cursor);
    }
    chunks.push(data);
    cursor += data.length;
  }

  rebuild(asar.header, "");
  writeAsar(outputAsar, asar.header, chunks);
  const stats = verifyAsar(outputAsar);
  console.log(
    "PATCHED_OK packed=" +
      stats.packedCount +
      " unpacked=" +
      stats.unpackedCount +
      " bytes=" +
      stats.totalSize
  );
}

main();
