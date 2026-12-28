const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-curr-bcra"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.bcra.gob.ar/estadisticascambiarias/v1.0/Maestros/Divisas", .say = "up" }, .{ .name = "rate", .meth = .get, .urlz = "https://api.bcra.gob.ar/estadisticascambiarias/v1.0/Cotizaciones" }, .{ .name = "hist", .meth = .get, .help = "code", .argn = 1, .urlz = "https://api.bcra.gob.ar/estadisticascambiarias/v1.0/Cotizaciones/{{1}}" } };
