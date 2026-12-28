pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "as-anim-sauc"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "as-anim-sauc <find|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SauceNAO API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://saucenao.com/search.php?output_type=2&numres=5&api_key=${key}&url=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results|header.similarity,data.ext_urls.0" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://saucenao.com/search.php?output_type=2&numres=1&api_key=${key}&url=https%3A%2F%2Fsaucenao.com%2Fimages%2Fstatic%2Fbanner.gif", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
