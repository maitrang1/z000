pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tr-text-requ"; pub const verb = "mine"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tr-text-requ <mine|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Requesty API key";
pub const defs = [_][2][]const u8{ .{ "modl", "google/gemini-2.5-flash" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://router.requesty.ai/v1/chat/completions", .body = "{\"model\":\"${modl}\",\"messages\":[{\"role\":\"user\",\"content\":\"List the entities, topics and sentiment of this text: ${1}\"}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "choices.0.message.content" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://router.requesty.ai/v1/models", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
