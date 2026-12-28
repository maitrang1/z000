pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ms-musi-song"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ms-musi-song <find|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.song.link/v1-alpha.1/links?url=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "pageUrl" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.song.link/v1-alpha.1/links?url=spotify%3Atrack%3A4uLU6hMCjMI75M1A2tKUQC", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
