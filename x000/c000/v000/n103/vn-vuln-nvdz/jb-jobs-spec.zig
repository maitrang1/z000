const reqs = @import("rq-reqs-make.zig"); pub const name = "vn-vuln-nvdz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "services.nvd.nist.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/rest/json/cves/2.0?resultsPerPage=1", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "cve", .argn = 1, .urlz = "https://{{c.host}}/rest/json/cves/2.0?cveId={{1}}", .pick = "vulnerabilities[].cve.descriptions" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/rest/json/cves/2.0?keywordSearch={{1}}&resultsPerPage=20", .pick = "vulnerabilities[].cve.id" } };
