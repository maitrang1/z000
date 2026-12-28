const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-form-form"; pub const hint = " - put :APIKEY (a colon, then the form read-only API key) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "formspree.io" }, .{ "form", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/0/forms/{{c.form}}/submissions?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/0/forms/{{c.form}}/submissions" } };
