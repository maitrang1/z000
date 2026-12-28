const reqs = @import("rq-reqs-make.zig"); pub const name = "cf-cale-full"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "page", .meth = .emit, .help = "link", .argn = 1, .body = "<!doctype html><meta charset=\"utf-8\"><div id=\"cale\"></div>\n<script src=\"https://cdn.jsdelivr.net/npm/fullcalendar@6.1.15/index.global.min.js\"></script>\n<script>new FullCalendar.Calendar(document.getElementById(\"cale\"),{initialView:\"dayGridMonth\",events:\"{{1}}\"}).render();</script>\n", .kind = .text } };
