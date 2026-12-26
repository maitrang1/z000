const std = @import("std");
const Wrds = struct { buff: [4096]u8 = undefined, size: usize = 0, strt: [512]u16 = undefined, endz: [512]u16 = undefined, cntz: usize = 0 };
fn wrdsMake(text: []const u8, wrds: *Wrds) void { wrds.size = 0; wrds.cntz = 0; var inwd = false;
for (text) |byte| { if (std.ascii.isAlphanumeric(byte)) { if (wrds.size >= wrds.buff.len) break; if (!inwd) { if (wrds.cntz >= wrds.strt.len) break; wrds.strt[wrds.cntz] = @intCast(wrds.size); inwd = true; } wrds.buff[wrds.size] = std.ascii.toLower(byte); wrds.size += 1; } else if (inwd) { wrds.endz[wrds.cntz] = @intCast(wrds.size); wrds.cntz += 1; inwd = false; } }
if (inwd) { wrds.endz[wrds.cntz] = @intCast(wrds.size); wrds.cntz += 1; } }
fn phraOkay(cptw: *const Wrds, phrw: *const Wrds) bool { if (phrw.cntz == 0 or phrw.size < 2) return false;
for (0..phrw.cntz) |indx| { const tokn = phrw.buff[phrw.strt[indx]..phrw.endz[indx]]; var fond = false; for (0..cptw.cntz) |jndx| { if (std.mem.eql(u8, cptw.buff[cptw.strt[jndx]..cptw.endz[jndx]], tokn)) { fond = true; break; } } if (!fond) break; if (indx + 1 == phrw.cntz) return true; }
if (phrw.cntz < 2) return false;
const joiz = phrw.buff[0..phrw.size];
for (0..cptw.cntz) |indx| { var posz: usize = 0; var jndx = indx; while (jndx < cptw.cntz) : (jndx += 1) { const word = cptw.buff[cptw.strt[jndx]..cptw.endz[jndx]]; if (posz + word.len > joiz.len or !std.mem.eql(u8, joiz[posz .. posz + word.len], word)) break; posz += word.len; if (posz == joiz.len) return true; } }
return false; }
pub fn capsScor(text: []const u8, bran: []const u8, mode: []const u8, dict: []const []const u8) i8 {
if (bran.len == 0 and mode.len == 0) return 0;
var cptw: Wrds = .{}; wrdsMake(text, &cptw); var phrw: Wrds = .{};
if (bran.len > 0) { wrdsMake(bran, &phrw); if (phraOkay(&cptw, &phrw)) return 1; }
if (mode.len > 0) { wrdsMake(mode, &phrw); if (phraOkay(&cptw, &phrw)) return 1; }
for (dict) |toke| { wrdsMake(toke, &phrw); if (phraOkay(&cptw, &phrw)) return -1; }
return 0; }
pub fn yearMany(text: []const u8) bool { var seen: [4]u16 = undefined; var cntz: usize = 0; var indx: usize = 0;
while (indx + 4 <= text.len) : (indx += 1) { if (text[indx] != '2' or text[indx + 1] != '0') continue; if (!std.ascii.isDigit(text[indx + 2]) or !std.ascii.isDigit(text[indx + 3])) continue; if (indx > 0 and std.ascii.isDigit(text[indx - 1])) continue; if (indx + 4 < text.len and std.ascii.isDigit(text[indx + 4])) continue;
const valu = std.fmt.parseInt(u16, text[indx .. indx + 4], 10) catch continue; if (valu < 2000 or valu > 2035) continue; var dupz = false; for (seen[0..cntz]) |onez| { if (onez == valu) dupz = true; } if (!dupz and cntz < seen.len) { seen[cntz] = valu; cntz += 1; } }
return cntz >= 2; }
pub fn hashCaps(text: []const u8) u64 { var hash: u64 = 0xcbf29ce484222325; for (text) |byte| { if (!std.ascii.isAlphanumeric(byte)) continue; hash ^= std.ascii.toLower(byte); hash *%= 0x100000001b3; } return hash; }
pub fn hashSend(frmz: []const u8) u64 { var hash: u64 = 0x9e3779b97f4a7c15; for (frmz) |byte| { hash ^= byte; hash *%= 0x100000001b3; } return hash; }
pub fn scorClam(valz: i32) u32 { return @intCast(std.math.clamp(valz, 0, 100)); }
