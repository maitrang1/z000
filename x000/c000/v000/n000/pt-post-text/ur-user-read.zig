const std = @import("std"); const cfgz = @import("cl-conf-load.zig");
pub const User = struct { iden: []const u8, abbr: []const u8, stat: []const u8 };
const Wrap = struct { user: User };
pub fn read(ctxz: cfgz.Ctxz, iden: []const u8) !User { const resp = std.process.run(ctxz.allo, ctxz.iozz, .{ .argv = &.{ ctxz.user, "getz", iden, "--json" } }) catch return error.UserExec; if (resp.term != .exited or resp.term.exited != 0) return error.UserNone; const wrap = std.json.parseFromSliceLeaky(Wrap, ctxz.allo, resp.stdout, .{ .ignore_unknown_fields = true, .allocate = .alloc_always }) catch return error.UserNone; return wrap.user; }
