pub const name = "pb-pack-brin"; pub const keyn: usize = 2; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "x-mybring-api-uid", "{k1}" }, .{ "x-mybring-api-key", "{k2}" }, .{ "x-bring-client-url", "{v.clnt}" }, .{ "accept", "application/json" } };
pub const cmds = [_]Cmdz{ .{ .name = "trac", .help = "number", .argc = 1, .verb = "GET", .urlz = "https://api.bring.com/tracking/api/v2/tracking.json?q={1}" } };
