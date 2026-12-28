pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ja-jobs-adzu"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ja-jobs-adzu <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Adzuna APP_ID:APP_KEY";
pub const defs = [_][2][]const u8{ .{ "cntr", "gb" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.adzuna.com/v1/api/jobs/${cntr}/search/1?app_id=${usr}&app_key=${pwd}&what=${1}&results_per_page=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results|title,redirect_url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.adzuna.com/v1/api/jobs/${cntr}/search/1?app_id=${usr}&app_key=${pwd}&results_per_page=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
