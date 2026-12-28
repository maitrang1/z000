pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dg-data-goog"; pub const verb = "push"; pub const argn: usize = 2; pub const send = true;
pub const usag = "dg-data-goog <push|stat> <name> <file> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token from gcloud auth print-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "buck", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://storage.googleapis.com/upload/storage/v1/b/${buck}/o?uploadType=media&name=${1}&ifGenerationMatch=0", .body = "@2", .ctyp = "application/octet-stream", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://storage.googleapis.com/storage/v1/b/${buck}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
