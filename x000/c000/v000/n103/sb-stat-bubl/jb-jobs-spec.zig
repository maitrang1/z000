const reqs = @import("rq-reqs-make.zig"); pub const name = "sb-stat-bubl"; pub const hint = " - put a Bubble API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .help = "type", .argn = 1, .urlz = "https://{{c.hosn}}/api/1.1/obj/{{1}}", .pick = "response.results[]" }, .{ .name = "runz", .meth = .post, .help = "name data-json", .argn = 2, .urlz = "https://{{c.hosn}}/api/1.1/wf/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
