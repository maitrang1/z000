const std = @import("std"); const reqs = @import("rq-reqs-make.zig");
pub fn heads(ctxz: reqs.Ctxz, list: *std.ArrayList(std.http.Header), jobz: reqs.Jobz, plan: reqs.Plan) !void { _ = jobz; if (std.mem.indexOf(u8, plan.body, "specversion") != null) try list.append(ctxz.aren, .{ .name = "content-type", .value = "application/cloudevents+json; charset=utf-8" }); }
