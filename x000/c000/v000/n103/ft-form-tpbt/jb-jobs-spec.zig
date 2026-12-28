const reqs = @import("rq-reqs-make.zig"); pub const name = "ft-form-tpbt"; pub const hint = " - put a Typebot API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "wksp", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/api/v1/typebots?workspaceId={{c.wksp}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/api/v1/typebots?workspaceId={{c.wksp}}", .pick = "typebots[].name" }, .{ .name = "answ", .meth = .get, .help = "typebot-id", .argn = 1, .urlz = "https://{{c.hosn}}/api/v1/typebots/{{1}}/results", .pick = "results[]" } };
