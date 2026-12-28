const reqs = @import("rq-reqs-make.zig"); pub const name = "sc-ship-corr"; pub const hint = " - put a Correios API token (needs a contract) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.correios.com.br" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/srorastro/v1/objetos?codigosObjetos=AA123456785BR", .say = "up" }, .{ .name = "trac", .meth = .get, .help = "code", .argn = 1, .urlz = "https://{{c.host}}/srorastro/v1/objetos/{{1}}", .pick = "objetos" } };
