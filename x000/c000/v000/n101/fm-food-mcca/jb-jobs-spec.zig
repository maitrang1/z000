const reqs = @import("rq-reqs-make.zig"); pub const name = "fm-food-mcca"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.gov.uk" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/content/government/publications/composition-of-foods-integrated-dataset-cofid", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/content/government/publications/composition-of-foods-integrated-dataset-cofid", .pick = "details.attachments[].url" } };
