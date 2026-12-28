pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pp-push-push"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "pp-push-push <send|stat> <intr> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Beams secret key; set inst";
pub const defs = [_][2][]const u8{ .{ "inst", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${inst}.pushnotifications.pusher.com/publish_api/v1/instances/${inst}/publishes/interests", .body = "{\"interests\":[\"${1}\"],\"web\":{\"notification\":{\"title\":\"${2}\"}}}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${inst}.pushnotifications.pusher.com/publish_api/v1/instances/${inst}/publishes/interests", .body = "{}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
