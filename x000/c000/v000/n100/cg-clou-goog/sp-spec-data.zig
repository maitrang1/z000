pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-clou-goog"; pub const verb = "stts"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cg-clou-goog <stts|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token from gcloud auth print-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://cloudshell.googleapis.com/v1/users/me/environments/default", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "state" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://oauth2.googleapis.com/tokeninfo?access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
