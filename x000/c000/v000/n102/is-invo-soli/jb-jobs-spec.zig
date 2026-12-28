const reqs = @import("rq-reqs-make.zig"); pub const name = "is-invo-soli"; pub const hint = " - put a SolidInvoice API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/clients", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/invoices" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/invoices/{{1}}" } };
