const reqs = @import("rq-reqs-make.zig"); pub const name = "am-anml-move"; pub const hint = " - put the Movebank login as user:password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.movebank.org/movebank/service/direct-read?entity_type=tag_type", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://www.movebank.org/movebank/service/direct-read?entity_type=study&i_can_see_data=true" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://www.movebank.org/movebank/service/direct-read?entity_type=study&study_id={{1}}" } };
