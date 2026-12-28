pub const name = "do-dnsz-open"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "look", .help = "name", .argc = 1, .exec = &.{ "nslookup", "{1}", "208.67.222.222" } }, .{ .name = "chek", .help = "", .argc = 0, .exec = &.{ "nslookup", "-type=txt", "debug.opendns.com", "208.67.222.222" } } };
