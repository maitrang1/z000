pub const name = "pp-pack-pnrd"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "trac", .help = "number", .argc = 1, .verb = "GET", .urlz = "https://api2.postnord.com/rest/shipment/v5/trackandtrace/findByIdentifier.json?apikey={k1}&id={1}&locale=en" } };
