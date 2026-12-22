const std = @import("std"); const Io = std.Io; const conf = @import("cl-conf-load.zig"); const chat = @import("ak-askz-chat.zig");
pub fn statz(iozz: Io, gpa: std.mem.Allocator, aren: std.mem.Allocator, cfgz: conf.Conf, keyv: []const u8) !void { const parts = [_]chat.Part{.{ .type = "text", .text = "hi" }}; _ = try chat.postz(iozz, gpa, aren, cfgz, keyv, &parts, 1); }
