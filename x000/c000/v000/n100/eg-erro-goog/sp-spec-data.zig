pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "eg-erro-goog"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "eg-erro-goog <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token from gcloud auth print-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://clouderrorreporting.googleapis.com/v1beta1/projects/${prjc}/groupStats?timeRange.period=PERIOD_1_DAY", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "errorGroupStats|count,representative.message" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://oauth2.googleapis.com/tokeninfo?access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
