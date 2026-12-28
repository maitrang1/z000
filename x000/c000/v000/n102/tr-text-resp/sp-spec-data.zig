pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tr-text-resp"; pub const verb = "spea"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tr-text-resp <spea|stat> <text> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ResponsiveVoice site key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://texttospeech.responsivevoice.org/v1/text:synthesize?text=${1}&lang=en-US&engine=g1&format=mp3&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://texttospeech.responsivevoice.org/v1/text:synthesize?text=hi&lang=en-US&engine=g1&format=mp3&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
