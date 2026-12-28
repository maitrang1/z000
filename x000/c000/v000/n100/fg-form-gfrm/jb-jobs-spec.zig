const reqs = @import("rq-reqs-make.zig"); pub const name = "fg-form-gfrm"; pub const hint = " - put a Google OAuth access token (gcloud auth print-access-token; expires in 1h) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "forms.googleapis.com" }, .{ "form", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/forms/{{c.form}}", .say = "up" }, .{ .name = "getz", .meth = .get, .urlz = "https://{{c.host}}/v1/forms/{{c.form}}", .pick = "items[].title" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/forms/{{c.form}}/responses", .pick = "responses[]" } };
