pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "to-text-ovhc"; pub const verb = "embd"; pub const argn: usize = 1; pub const send = false;
pub const usag = "to-text-ovhc <embd|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "modl", "bge-m3" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1/embeddings", .body = "{\"model\":\"${modl}\",\"input\":\"${1}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "data.0.embedding" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1/models", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
