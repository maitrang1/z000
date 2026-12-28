const reqs = @import("rq-reqs-make.zig"); pub const name = "db-data-bacq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "dump", .meth = .emit, .help = "outf", .argn = 1, .body = "pg_dump \"$DATABASE_URL\" --format=custom --no-owner --file=\"{{1}}\"\n", .kind = .text }, .{ .name = "dril", .meth = .emit, .help = "file", .argn = 1, .body = "createdb dril && pg_restore --no-owner --dbname=dril \"{{1}}\" && psql dril -c \"\\dt public.*\"\n", .kind = .text } };
