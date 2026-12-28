const reqs = @import("rq-reqs-make.zig"); pub const name = "hc-hlth-cliq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "eutils.ncbi.nlm.nih.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/entrez/eutils/einfo.fcgi?db=clinvar&retmode=json", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "term", .argn = 1, .urlz = "https://{{c.host}}/entrez/eutils/esearch.fcgi?db=clinvar&retmode=json&term={{1}}", .pick = "esearchresult.idlist" }, .{ .name = "info", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/entrez/eutils/esummary.fcgi?db=clinvar&retmode=json&id={{1}}", .pick = "result" } };
