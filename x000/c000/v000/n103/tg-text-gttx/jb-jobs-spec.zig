const reqs = @import("rq-reqs-make.zig"); pub const name = "tg-text-gttx"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "msgid msgstr", .argn = 2, .body = "msgid \"\"\nmsgstr \"Content-Type: text/plain; charset=UTF-8\\n\"\nmsgid \"{{1}}\"\nmsgstr \"{{2}}\"\n", .kind = .text } };
