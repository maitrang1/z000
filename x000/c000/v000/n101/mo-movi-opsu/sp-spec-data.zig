pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mo-movi-opsu"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mo-movi-opsu <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "OpenSubtitles API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.opensubtitles.com/api/v1/subtitles?query=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Api-Key", "${key}" }, .{ "user-agent", "asms-movi-show-opsu v1" } }, .pick = "data|attributes.language,attributes.release" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.opensubtitles.com/api/v1/infos/formats", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Api-Key", "${key}" }, .{ "user-agent", "asms-movi-show-opsu v1" } }, .pick = "" };
