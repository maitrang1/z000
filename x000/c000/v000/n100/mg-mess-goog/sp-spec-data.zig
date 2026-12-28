pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mg-mess-goog"; pub const verb = "push"; pub const argn: usize = 2; pub const send = true;
pub const usag = "mg-mess-goog <push|stat> <tpcz> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token from gcloud auth print-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "prjc", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://pubsub.googleapis.com/v1/projects/${prjc}/topics/${1}:publish", .body = "{\"messages\":[{\"data\":\"${b2}\"}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "messageIds" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://pubsub.googleapis.com/v1/projects/${prjc}/topics?pageSize=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
