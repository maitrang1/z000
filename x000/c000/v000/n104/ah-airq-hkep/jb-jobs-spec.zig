const reqs = @import("rq-reqs-make.zig"); pub const name = "ah-airq-hkep"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.aqhi.gov.hk" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "curr", .meth = .get, .urlz = "https://{{c.host}}/epd/ddata/html/out/aqhi_ind_rss_Eng.xml" }, .{ .name = "fore", .meth = .get, .urlz = "https://{{c.host}}/epd/ddata/html/out/aqhirss_Eng.xml" } };
