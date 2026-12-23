const std = @import("std"); const Io = std.Io; const conf = @import("cl-conf-load.zig"); const chat = @import("ak-askz-chat.zig");
pub fn stat(iozz: Io, gpa: std.mem.Allocator, aren: std.mem.Allocator, cfgz: conf.Conf, keyv: []const u8) !void { _ = try chat.send(iozz, gpa, aren, cfgz, keyv, "hi", 16); }
