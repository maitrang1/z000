const reqs = @import("rq-reqs-make.zig"); pub const name = "sd-ship-deut"; pub const hint = " - put the DHL Parcel DE login as user:password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "apik", "" }, .{ "host", "api-sandbox.dhl.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" }, .{ "dhl-api-key", "{{c.apik}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/parcel/de/shipping/v2/", .say = "up" }, .{ .name = "make", .meth = .post, .help = "json", .argn = 1, .urlz = "https://{{c.host}}/parcel/de/shipping/v2/orders", .body = "{{j1}}", .kind = .json, .live = true } };
