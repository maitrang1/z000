const reqs = @import("rq-reqs-make.zig"); pub const name = "ar-agen-rele"; pub const hint = " - put project_id:api_key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "agnt", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .post, .urlz = "https://{{c.hosn}}/latest/agents/list", .body = "{}", .kind = .json, .pick = "results[]" }, .{ .name = "askz", .meth = .post, .help = "message", .argn = 1, .urlz = "https://{{c.hosn}}/latest/agents/trigger", .body = "{\"agent_id\":\"{{c.agnt}}\",\"message\":{\"role\":\"user\",\"content\":\"{{1}}\"}}", .kind = .json, .live = true } };
