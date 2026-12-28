const reqs = @import("rq-reqs-make.zig"); pub const name = "ph-pers-huma"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "awk\n--version", .kind = .text }, .{ .name = "life", .meth = .exec, .help = "date", .argn = 1, .body = "awk\n-vd={{1}}\nBEGIN{s=d;do{t=0;for(i=1;i<=length(s);i++)t+=substr(s,i,1);s=t}while(s>9&&s!=11&&s!=22&&s!=33);print s}", .kind = .text } };
