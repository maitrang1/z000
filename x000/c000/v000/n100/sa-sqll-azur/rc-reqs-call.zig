const std = @import("std"); const Io = std.Io; const et = @import("et-erro-type.zig"); const xp = @import("xp-expd-text.zig"); const spec = @import("sp-spec-data.zig"); const exec = @import("rx-runz-exec.zig"); pub const Ctxz = xp.Ctxz;
pub fn runz(ctxz: Ctxz, cmdz: spec.Cmdz) !void { try exec.exec(ctxz, cmdz); }
