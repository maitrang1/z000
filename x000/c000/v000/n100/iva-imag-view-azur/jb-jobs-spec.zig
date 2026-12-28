const reqs = @import("rq-reqs-make.zig"); pub const name = "iva-imag-view-azur"; pub const hint = " - put the Azure Face resource key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "Ocp-Apim-Subscription-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/face/v1.0/largefacelists?top=1", .say = "up" }, .{ .name = "find", .meth = .post, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/face/v1.0/detect?returnFaceId=false&detectionModel=detection_03", .body = "1", .kind = .file } };
