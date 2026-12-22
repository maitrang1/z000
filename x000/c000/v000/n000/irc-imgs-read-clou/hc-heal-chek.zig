const std = @import("std"); const Io = std.Io; const conf = @import("cl-conf-load.zig"); const chat = @import("ak-askz-chat.zig");
const Tiny = struct { model: []const u8, messages: []const struct { role: []const u8, content: []const u8 }, max_tokens: u32 };
pub fn statz(iozz: Io, gpa: std.mem.Allocator, aren: std.mem.Allocator, cfgz: conf.Conf, keyv: []const u8) !void { const payl = try std.json.Stringify.valueAlloc(aren, Tiny{ .model = cfgz.modl, .messages = &.{.{ .role = "user", .content = "hi" }}, .max_tokens = 256 }, .{}); _ = try chat.post(iozz, gpa, aren, cfgz, keyv, payl); }
