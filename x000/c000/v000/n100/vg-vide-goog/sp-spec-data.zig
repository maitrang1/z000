pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vg-vide-goog"; pub const verb = "make"; pub const argn: usize = 0; pub const send = true;
pub const usag = "vg-vide-goog <make|stat> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google access token from gcloud auth print-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://meet.googleapis.com/v2/spaces", .body = "{}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "meetingUri" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://oauth2.googleapis.com/tokeninfo?access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
