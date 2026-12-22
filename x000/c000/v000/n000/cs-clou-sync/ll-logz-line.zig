const std = @import("std");
const CONS = .{ .maxz = 300, .hexz = "0123456789abcdef", .nonz = "00000000" };
pub const Levl = enum { info, warn, erro };
var tidz: [8]u8 = CONS.nonz.*; var iozz: ?std.Io = null;
pub fn star(ioxx: std.Io) void { iozz = ioxx; var rndz: [4]u8 = undefined; ioxx.random(&rndz); for (rndz, 0..) |byte, indx| { tidz[indx * 2] = CONS.hexz[byte >> 4]; tidz[indx * 2 + 1] = CONS.hexz[byte & 15]; } }
fn nowzMill() i64 { const ioxx = iozz orelse return 0; return @intCast(std.Io.Clock.real.now(ioxx).toMilliseconds()); }
fn putz(buff: []u8, posz: *usize, text: []const u8) void { for (text) |byte| { if (posz.* >= buff.len) return; buff[posz.*] = if (byte < 32 or byte == 127) ' ' else byte; posz.* += 1; } }
pub fn lineDual(buff: []u8, modz: []const u8, levl: Levl, mill: i64, tid2: []const u8, what: []const u8, whyz: []const u8, fixz: []const u8) []const u8 {
if (buff.len < 120) return buff[0..0];
var posz: usize = 0; const secs: u64 = @intCast(@max(@divFloor(mill, 1000), 0)); const epsz: std.time.epoch.EpochSeconds = .{ .secs = secs }; const yday = epsz.getEpochDay().calculateYearDay(); const mday = yday.calculateMonthDay(); const dsec = epsz.getDaySeconds();
const head = std.fmt.bufPrint(buff, "{s} | {s} | {d:0>4}-{d:0>2}-{d:0>2}T{d:0>2}:{d:0>2}:{d:0>2}Z | {s}\n", .{ modz, switch (levl) { .info => "INFO", .warn => "WARN", .erro => "ERRO" }, yday.year, mday.month.numeric(), mday.day_index + 1, dsec.getHoursIntoDay(), dsec.getMinutesIntoHour(), dsec.getSecondsIntoMinute(), tid2 }) catch return buff[0..0];
posz = head.len; const body = @min(buff.len - 1, posz + CONS.maxz); var curz = posz; var limz: usize = body;
putz(buff[0..limz], &curz, what); if (whyz.len > 0) { putz(buff[0..limz], &curz, " - "); putz(buff[0..limz], &curz, whyz); } if (fixz.len > 0) { putz(buff[0..limz], &curz, "; fix: "); putz(buff[0..limz], &curz, fixz); }
if (curz >= limz and limz >= 1) curz = limz - 1; limz = curz; buff[limz] = '\n'; return buff[0 .. limz + 1];
}
pub fn logz(modz: []const u8, levl: Levl, what: []const u8, whyz: []const u8, fixz: []const u8) void { var buff: [640]u8 = undefined; const outp = lineDual(&buff, modz, levl, nowzMill(), &tidz, what, whyz, fixz); std.debug.print("{s}", .{outp}); }
