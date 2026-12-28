const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-cont-stor"; pub const hint = " - put a Storyblok access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.storyblok.com/v2/cdn/spaces/me?token={{k}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.storyblok.com/v2/cdn/stories?token={{k}}", .pick = "stories[].full_slug" }, .{ .name = "getz", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://api.storyblok.com/v2/cdn/stories/{{p1}}?token={{k}}" } };
