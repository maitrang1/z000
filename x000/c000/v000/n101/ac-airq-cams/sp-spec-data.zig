pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ac-airq-cams"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ac-airq-cams <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Copernicus ADS personal access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://ads.atmosphere.copernicus.eu/api/retrieve/v1/jobs", .body = "", .ctyp = "application/json", .heds = &.{ .{ "PRIVATE-TOKEN", "${key}" } }, .pick = "jobs|jobID,status" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://ads.atmosphere.copernicus.eu/api/retrieve/v1/jobs", .body = "", .ctyp = "application/json", .heds = &.{ .{ "PRIVATE-TOKEN", "${key}" } }, .pick = "" };
