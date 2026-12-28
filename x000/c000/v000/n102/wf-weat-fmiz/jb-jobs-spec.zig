const reqs = @import("rq-reqs-make.zig"); pub const name = "wf-weat-fmiz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://opendata.fmi.fi/wfs?service=WFS&version=2.0.0&request=GetCapabilities", .say = "up" }, .{ .name = "fore", .meth = .get, .help = "city", .argn = 1, .urlz = "https://opendata.fmi.fi/wfs?service=WFS&version=2.0.0&request=getFeature&storedquery_id=fmi::forecast::harmonie::surface::point::simple&place={{1}}&parameters=temperature" } };
