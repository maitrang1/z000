pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ln-lang-nebi"; pub const verb = "askz"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ln-lang-nebi <askz|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Nebius API key";
pub const defs = [_][2][]const u8{ .{ "modl", "meta-llama/Llama-3.3-70B-Instruct" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.tokenfactory.nebius.com/v1/chat/completions", .body = "{\"model\":\"${modl}\",\"messages\":[{\"role\":\"user\",\"content\":\"${1}\"}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "choices.0.message.content" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.tokenfactory.nebius.com/v1/models", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
