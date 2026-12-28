const reqs = @import("rq-reqs-make.zig"); pub const name = "gd-govt-dbrz"; pub const hint = " - put a dados.gov.br API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "dados.gov.br" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "chave-api-dados-abertos", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/dados/api/publico/conjuntos-dados?pagina=1&nomeConjuntoDados={{1}}" }, .{ .name = "getz", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/dados/api/publico/conjuntos-dados/{{1}}" } };
