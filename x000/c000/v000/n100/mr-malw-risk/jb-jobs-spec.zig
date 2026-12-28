const reqs = @import("rq-reqs-make.zig"); pub const name = "mr-malw-risk"; pub const hint = " - put a Google Cloud API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "webrisk.googleapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-goog-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/uris:search?threatTypes=MALWARE&uri=http%3A%2F%2Fexample.com", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "url", .argn = 1, .urlz = "https://{{c.host}}/v1/uris:search?threatTypes=MALWARE&threatTypes=SOCIAL_ENGINEERING&threatTypes=UNWANTED_SOFTWARE&uri={{1}}" } };
