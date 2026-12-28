const reqs = @import("rq-reqs-make.zig"); pub const name = "gv-geoc-vcep"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "viacep.com.br" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/ws/01001000/json/", .say = "up" }, .{ .name = "cepz", .meth = .get, .help = "cep", .argn = 1, .urlz = "https://{{c.host}}/ws/{{1}}/json/", .pick = "logradouro" }, .{ .name = "find", .meth = .get, .help = "state city street", .argn = 3, .urlz = "https://{{c.host}}/ws/{{1}}/{{2}}/{{3}}/json/", .pick = "[].cep" } };
