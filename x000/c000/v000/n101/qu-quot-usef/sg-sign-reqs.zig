const std = @import("std"); const fillz = @import("tp-temp-fill.zig");
pub fn apply(ctxz: fillz.Ctxz, verb: std.http.Method, urlz: []const u8, heds: *std.ArrayList(std.http.Header), body: []const u8) !void { _ = ctxz; _ = verb; _ = urlz; _ = heds; _ = body; }
