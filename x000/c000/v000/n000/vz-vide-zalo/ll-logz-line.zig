const std = @import("std");
pub fn logz(what: []const u8, whyz: []const u8, fixz: []const u8) void { std.debug.print("zalo | ERRO | {s} - {s}; fix: {s}\n", .{ what, whyz, fixz }); }
