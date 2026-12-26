const std = @import("std"); const tyco = @import("tc-type-core.zig");
pub const Burs = struct { frst: u32, last: u32, bran: []const u8 = "", mode: []const u8 = "", colr: []const u8 = "" };
fn eqlc(left: []const u8, rigt: []const u8) bool { return std.ascii.eqlIgnoreCase(left, rigt); }
pub fn fitz(line: tyco.Line, tune: tyco.Tune) bool { return line.kind == .phot and !line.nonv and line.bran.len > 0 and line.bcnf >= tune.bcnf; }
fn majz(lins: []const tyco.Line, frst: u32, last: u32, tune: tyco.Tune, comptime fldz: []const u8) []const u8 { var best: []const u8 = ""; var bcnt: u32 = 0; var indx = frst; while (indx <= last) : (indx += 1) { if (!fitz(lins[indx], tune)) continue; const cand = @field(lins[indx], fldz); if (cand.len == 0) continue; var cntz: u32 = 0; var jndx = frst; while (jndx <= last) : (jndx += 1) { if (fitz(lins[jndx], tune) and eqlc(@field(lins[jndx], fldz), cand)) cntz += 1; } if (cntz > bcnt) { bcnt = cntz; best = cand; } } return best; }
fn featPutz(lins: []const tyco.Line, burs: *Burs, tune: tyco.Tune) void { burs.bran = majz(lins, burs.frst, burs.last, tune, "bran"); burs.mode = majz(lins, burs.frst, burs.last, tune, "mode"); burs.colr = majz(lins, burs.frst, burs.last, tune, "colr"); }
fn spliRunz(allo: std.mem.Allocator, lins: []const tyco.Line, slot: []const tyco.Slot, frst: u32, last: u32, tune: tyco.Tune, outp: *std.ArrayList(Burs)) !void {
var phot: std.ArrayList(u32) = .empty; defer phot.deinit(allo);
var indx = frst; while (indx <= last) : (indx += 1) { if (slot[indx].plac == .open and lins[indx].kind == .phot) try phot.append(allo, indx); }
if (phot.items.len == 0) return;
var strt: usize = 0; var sbra: []const u8 = ""; var scol: []const u8 = ""; var smod: []const u8 = ""; var cand: u32 = 0; var cpos: usize = 0; var cbra: []const u8 = ""; var ccol: []const u8 = ""; var cmod: []const u8 = "";
for (phot.items, 0..) |pixz, posz| { const line = lins[pixz]; if (!fitz(line, tune)) continue;
if (sbra.len == 0) { sbra = line.bran; scol = line.colr; smod = line.mode; continue; }
const strg = !eqlc(sbra, line.bran) or (scol.len > 0 and line.colr.len > 0 and !eqlc(scol, line.colr));
const weak = !strg and smod.len > 0 and line.mode.len > 0 and line.mcnf >= tune.mcnf and !eqlc(smod, line.mode);
if (!strg and !weak) { cand = 0; if (scol.len == 0) scol = line.colr; if (smod.len == 0) smod = line.mode; continue; }
if (cand == 0) { cpos = posz; cbra = line.bran; ccol = line.colr; cmod = line.mode; }
cand += 1; const need = if (strg) tune.smoo else tune.smoo + 1;
if (cand >= need) { try outp.append(allo, .{ .frst = phot.items[strt], .last = phot.items[cpos - 1] }); strt = cpos; sbra = cbra; scol = ccol; smod = cmod; cand = 0; } }
try outp.append(allo, .{ .frst = phot.items[strt], .last = phot.items[phot.items.len - 1] }); }
pub fn bursMake(allo: std.mem.Allocator, lins: []const tyco.Line, slot: []const tyco.Slot, frst: u32, endz: u32, tune: tyco.Tune) ![]Burs {
var outp: std.ArrayList(Burs) = .empty; var rfrs: ?u32 = null; var rlas: u32 = 0; var indx = frst;
while (indx < endz) : (indx += 1) { const line = lins[indx]; if (slot[indx].plac != .open) continue;
if (line.kind == .text) { if (rfrs) |rfrz| { try spliRunz(allo, lins, slot, rfrz, rlas, tune, &outp); rfrs = null; } continue; }
if (line.kind != .phot) continue;
if (rfrs) |rfrz| { if (line.tsms - lins[rlas].tsms > tune.burs) { try spliRunz(allo, lins, slot, rfrz, rlas, tune, &outp); rfrs = null; } }
if (rfrs == null) rfrs = indx; rlas = indx; }
if (rfrs) |rfrz| try spliRunz(allo, lins, slot, rfrz, rlas, tune, &outp);
for (outp.items) |*onez| featPutz(lins, onez, tune); return outp.items; }
pub fn compOkay(left: Burs, rigt: Burs) bool { if (left.bran.len > 0 and rigt.bran.len > 0 and !eqlc(left.bran, rigt.bran)) return false; if (left.colr.len > 0 and rigt.colr.len > 0 and !eqlc(left.colr, rigt.colr)) return false; if (left.mode.len > 0 and rigt.mode.len > 0 and !eqlc(left.mode, rigt.mode)) return false; return true; }
pub fn mergOkay(lins: []const tyco.Line, left: Burs, rigt: Burs, tune: tyco.Tune) bool { return lins[rigt.frst].tsms - lins[left.last].tsms <= tune.merg and compOkay(left, rigt); }
