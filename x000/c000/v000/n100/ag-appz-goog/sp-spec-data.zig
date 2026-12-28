pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ag-appz-goog"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ag-appz-goog <find|stat> <fltr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token from gcloud auth print-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://logging.googleapis.com/v2/entries:list", .body = "{\"resourceNames\":[\"projects/${prjc}\"],\"filter\":\"${1}\",\"orderBy\":\"timestamp desc\",\"pageSize\":20}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "entries" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://oauth2.googleapis.com/tokeninfo?access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
