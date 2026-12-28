pub const name = "si-serv-inng"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "devz", .help = "", .argc = 0, .exec = &.{ "npx", "inngest-cli@latest", "dev" } }, .{ .name = "send", .help = "event text", .argc = 2, .verb = "POST", .urlz = "https://inn.gs/e/{k1}", .ctyp = "application/json", .body = "{\"name\":\"{1}\",\"data\":{\"text\":\"{2}\"}}" } };
