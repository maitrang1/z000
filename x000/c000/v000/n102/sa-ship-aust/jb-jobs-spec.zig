const reqs = @import("rq-reqs-make.zig"); pub const name = "sa-ship-aust"; pub const hint = " - put the Australia Post API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "AUTH-KEY", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://digitalapi.auspost.com.au/postage/country.json", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "from dest kilo", .argn = 3, .urlz = "https://digitalapi.auspost.com.au/postage/parcel/domestic/calculate.json?from_postcode={{1}}&to_postcode={{2}}&length=22&width=16&height=8&weight={{3}}&service_code=AUS_PARCEL_REGULAR" } };
