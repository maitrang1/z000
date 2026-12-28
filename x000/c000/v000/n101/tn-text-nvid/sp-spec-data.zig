pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tn-text-nvid"; pub const verb = "embd"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tn-text-nvid <embd|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "NVIDIA API key from build.nvidia.com";
pub const defs = [_][2][]const u8{ .{ "modl", "nvidia/nv-embedqa-e5-v5" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://integrate.api.nvidia.com/v1/embeddings", .body = "{\"model\":\"${modl}\",\"input\":[\"${1}\"],\"input_type\":\"query\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data.0.embedding" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://integrate.api.nvidia.com/v1/models", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
