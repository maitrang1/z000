const std = @import("std");
const tyco = @import("tc-type-core.zig");
const evid = @import("es-evid-scor.zig");
fn candOkay(lins: []const tyco.Line, slot: []const tyco.Slot, indx: u32, tune: tyco.Tune) bool { return lins[indx].kind == .text and slot[indx].plac == .orph and std.mem.eql(u8, slot[indx].whyz, "alone") and lins[indx].text.len >= tune.capb; }
pub fn lateMatc(allo: std.mem.Allocator, lins: []const tyco.Line, slot: []tyco.Slot, bnds: *std.ArrayList(tyco.Bund), frst: usize, bgin: u32, endz: u32, tune: tyco.Tune, dict: []const []const u8) !void {
const bslc = bnds.items[frst..]; if (bslc.len == 0 or endz <= bgin) return;
const bcnt = try allo.alloc(u8, bslc.len); @memset(bcnt, 0); const tcnt = try allo.alloc(u8, endz - bgin); @memset(tcnt, 0); const tlas = try allo.alloc(u32, endz - bgin); @memset(tlas, 0);
var indx = bgin; while (indx < endz) : (indx += 1) { if (!candOkay(lins, slot, indx, tune)) continue; const text = lins[indx].text;
for (bslc, 0..) |bund, kndx| { if (bund.capz >= 0) continue; const gapz = lins[indx].tsms - lins[bund.frst].tsms; if (gapz > tune.late or -gapz > tune.late) continue; if (evid.capsScor(text, bund.bran, bund.mode, dict) <= 0) continue; if (tcnt[indx - bgin] < 255) tcnt[indx - bgin] += 1; if (bcnt[kndx] < 255) bcnt[kndx] += 1; tlas[indx - bgin] = @intCast(kndx); } }
indx = bgin; while (indx < endz) : (indx += 1) { if (tcnt[indx - bgin] != 1) continue; const kndx = tlas[indx - bgin]; if (bcnt[kndx] != 1) continue;
slot[indx] = .{ .plac = .bund, .bund = @intCast(frst + kndx), .role = .capt, .whyz = "late" }; bslc[kndx].capt += 1; bslc[kndx].capz = indx; bslc[kndx].warn |= tyco.WARN_LATE; } }
