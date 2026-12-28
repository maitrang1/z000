pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "og-obje-goog"; pub const verb = "pull"; pub const argn: usize = 2; pub const send = false;
pub const usag = "og-obje-goog <pull|stat> <name> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token from gcloud auth print-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "buck", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://storage.googleapis.com/storage/v1/b/${buck}/o/${1}?alt=media", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://storage.googleapis.com/storage/v1/b/${buck}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
