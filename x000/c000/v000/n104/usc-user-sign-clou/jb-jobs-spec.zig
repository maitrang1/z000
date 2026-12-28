const reqs = @import("rq-reqs-make.zig"); pub const name = "usc-user-sign-clou"; pub const hint = " - put the Keycloak admin client secret in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "relm", "" }, .{ "clid", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/auth/realms/{{c.relm}}/.well-known/openid-configuration", .pick = "issuer" }, .{ .name = "tokn", .meth = .post, .urlz = "https://{{c.host}}/auth/realms/{{c.relm}}/protocol/openid-connect/token", .body = "grant_type=client_credentials&client_id={{c.clid}}&client_secret={{k}}", .kind = .form, .pick = "access_token" } };
