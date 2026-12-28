pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "my-movi-yout"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "my-movi-yout <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "YouTube Data API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.googleapis.com/youtube/v3/search?part=snippet&type=video&maxResults=5&q=${1}+trailer&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "items|id.videoId,snippet.title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.googleapis.com/youtube/v3/videos?part=id&id=dQw4w9WgXcQ&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
