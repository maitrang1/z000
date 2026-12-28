const reqs = @import("rq-reqs-make.zig"); pub const name = "he-hlth-emaz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.ema.europa.eu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/en/about-us/about-website/download-website-data-json-data-format", .say = "up" }, .{ .name = "meds", .meth = .get, .help = "out-file", .argn = 1, .urlz = "https://{{c.host}}/en/documents/report/medicines-output-medicines_json-report_en.json", .save = 1 } };
