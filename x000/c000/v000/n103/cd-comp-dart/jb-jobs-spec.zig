const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-comp-dart"; pub const hint = " - put an OpenDART key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "opendart.fss.or.kr" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/list.json?crtfc_key={{k}}&page_count=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/list.json?crtfc_key={{k}}&page_count=20", .pick = "list[].report_nm" }, .{ .name = "comp", .meth = .get, .help = "corp-code", .argn = 1, .urlz = "https://{{c.host}}/api/company.json?crtfc_key={{k}}&corp_code={{1}}" } };
