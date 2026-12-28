const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-envi-epae"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://echodata.epa.gov/echo/echo_rest_services.metadata?output=JSON", .say = "up" }, .{ .name = "find", .meth = .get, .help = "stat", .argn = 1, .urlz = "https://echodata.epa.gov/echo/echo_rest_services.get_facilities?output=JSON&p_st={{1}}&responseset=20" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://echodata.epa.gov/echo/dfr_rest_services.get_dfr?output=JSON&p_id={{1}}" } };
