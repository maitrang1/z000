pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "te-text-elev"; pub const verb = "spea"; pub const argn: usize = 2; pub const send = false;
pub const usag = "te-text-elev <spea|stat> <text> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ElevenLabs API key";
pub const defs = [_][2][]const u8{ .{ "voic", "21m00Tcm4TlvDq8ikWAM" }, .{ "modl", "eleven_flash_v2_5" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.elevenlabs.io/v1/text-to-speech/${voic}", .body = "{\"text\":\"${1}\",\"model_id\":\"${modl}\"}", .ctyp = "application/json", .heds = &.{ .{ "xi-api-key", "${key}" } }, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.elevenlabs.io/v1/user", .body = "", .ctyp = "application/json", .heds = &.{ .{ "xi-api-key", "${key}" } }, .pick = "" };
