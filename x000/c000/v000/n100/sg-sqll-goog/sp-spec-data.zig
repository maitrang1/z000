pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sg-sqll-goog"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "sg-sqll-goog <runz|stat> <sqlz> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token from gcloud auth print-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://bigquery.googleapis.com/bigquery/v2/projects/${prjc}/queries", .body = "{\"query\":\"${1}\",\"useLegacySql\":false,\"maximumBytesBilled\":\"1000000000\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "rows" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://bigquery.googleapis.com/bigquery/v2/projects/${prjc}/datasets?maxResults=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
