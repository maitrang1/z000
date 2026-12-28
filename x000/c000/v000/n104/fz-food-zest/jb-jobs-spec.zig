const reqs = @import("rq-reqs-make.zig"); pub const name = "fz-food-zest"; pub const hint = " - put a RapidAPI key subscribed to Zestful in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "zestful.p.rapidapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-rapidapi-key", "{{k}}" }, .{ "x-rapidapi-host", "zestful.p.rapidapi.com" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/parseIngredients", .body = "{\"ingredients\":[\"1 cup rice\"]}", .kind = .json, .say = "up" }, .{ .name = "pars", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/parseIngredients", .body = "{\"ingredients\":[\"{{1}}\"]}", .kind = .json, .pick = "results" } };
