pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tmc-text-mine-cohe"; pub const verb = "clas"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tmc-text-mine-cohe <clas|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Cohere trial key (non-commercial)";
pub const defs = [_][2][]const u8{ .{ "modl", "command-r7b-12-2024" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.cohere.com/v2/chat", .body = "{\"model\":\"${modl}\",\"messages\":[{\"role\":\"user\",\"content\":\"Classify this text with one label: ${1}\"}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "message.content.0.text" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.cohere.com/v1/models?page_size=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
