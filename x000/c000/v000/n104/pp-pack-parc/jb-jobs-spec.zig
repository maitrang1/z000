const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-pack-parc"; pub const hint = " - put a Parcel API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.parcel.app" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/external/deliveries/" }, .{ .name = "add", .meth = .post, .help = "numb carrier text", .argn = 3, .urlz = "https://{{c.host}}/external/add-delivery/", .body = "{\"tracking_number\":\"{{1}}\",\"carrier_code\":\"{{2}}\",\"description\":\"{{3}}\"}", .kind = .json, .live = true } };
