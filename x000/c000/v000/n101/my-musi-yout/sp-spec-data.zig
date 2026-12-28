pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "my-musi-yout"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "my-musi-yout <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google Cloud API key (YouTube Data API on)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.googleapis.com/youtube/v3/search?part=snippet&type=video&videoCategoryId=10&maxResults=10&q=${1}&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "items|id.videoId,snippet.title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.googleapis.com/youtube/v3/videoCategories?part=snippet&regionCode=US&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
