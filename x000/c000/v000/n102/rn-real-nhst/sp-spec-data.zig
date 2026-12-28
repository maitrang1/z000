pub const name = "rn-real-nhst"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "x-hasura-admin-secret", "{k1}" } };
pub const cmds = [_]Cmdz{ .{ .name = "quer", .help = "graphql", .argc = 1, .verb = "POST", .urlz = "https://{v.subd}.hasura.{v.regn}.nhost.run/v1/graphql", .ctyp = "application/json", .body = "{\"query\":\"{1}\"}" } };
