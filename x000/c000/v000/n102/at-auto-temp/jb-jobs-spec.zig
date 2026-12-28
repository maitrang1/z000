const reqs = @import("rq-reqs-make.zig"); pub const name = "at-auto-temp"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "temporal\noperator\ncluster\nhealth", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "temporal\nworkflow\nlist", .kind = .text }, .{ .name = "runz", .meth = .exec, .help = "task type iden", .argn = 3, .body = "temporal\nworkflow\nstart\n--task-queue\n{{1}}\n--type\n{{2}}\n--workflow-id\n{{3}}", .kind = .text, .live = true } };
