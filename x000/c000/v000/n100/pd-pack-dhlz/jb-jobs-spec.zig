const reqs = @import("rq-reqs-make.zig"); pub const name = "pd-pack-dhlz"; pub const hint = " - put a DHL developer API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api-eu.dhl.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "DHL-API-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "trac", .meth = .get, .help = "number", .argn = 1, .urlz = "https://{{c.host}}/track/shipments?trackingNumber={{1}}", .pick = "shipments[].status" } };
