const reqs = @import("rq-reqs-make.zig"); pub const name = "dr-data-revi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "dump", .meth = .emit, .help = "outf", .argn = 1, .body = "pg_dump \"$DATABASE_URL\" --format=custom --no-owner --file=\"{{1}}\"\n", .kind = .text }, .{ .name = "rest", .meth = .emit, .help = "file", .argn = 1, .body = "pg_restore --clean --if-exists --no-owner --dbname=\"$DATABASE_URL\" \"{{1}}\"\n", .kind = .text } };
