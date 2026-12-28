const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-cont-drup"; pub const hint = " - put user:password of a Drupal account in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "type", "article" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/jsonapi", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/jsonapi/node/{{c.type}}?page[limit]=20", .pick = "data[].attributes.title" }, .{ .name = "getz", .meth = .get, .help = "uuid", .argn = 1, .urlz = "https://{{c.host}}/jsonapi/node/{{c.type}}/{{1}}" } };
