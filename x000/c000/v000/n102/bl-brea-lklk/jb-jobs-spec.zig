const reqs = @import("rq-reqs-make.zig"); pub const name = "bl-brea-lklk"; pub const hint = " - put the Leak-Lookup public API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "leak-lookup.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/api/search", .body = "key={{k}}&type=email_address&query=test@example.com", .kind = .form, .pick = "error", .say = "up" }, .{ .name = "chek", .meth = .post, .help = "mail", .argn = 1, .urlz = "https://{{c.host}}/api/search", .body = "key={{k}}&type=email_address&query={{1}}", .kind = .form, .pick = "message" } };
