const reqs = @import("rq-reqs-make.zig"); pub const name = "io-imag-ocrs"; pub const hint = " - put a free OCR.space API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.ocr.space" }, .{ "lang", "auto" }, .{ "engn", "3" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/parse/imageurl?url=https%3A%2F%2Focr.space%2FContent%2FImages%2Freceipt-ocr-original.jpg", .say = "up" }, .{ .name = "read", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/parse/image", .body = "url={{1}}&language={{c.lang}}&OCREngine={{c.engn}}", .kind = .form, .pick = "ParsedResults[].ParsedText" } };
