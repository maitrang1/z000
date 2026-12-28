pub const name = "sc-spac-cele"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "satz", .help = "catnr", .argc = 1, .verb = "GET", .urlz = "https://celestrak.org/NORAD/elements/gp.php?CATNR={1}&FORMAT=json" }, .{ .name = "grou", .help = "group", .argc = 1, .verb = "GET", .urlz = "https://celestrak.org/NORAD/elements/gp.php?GROUP={1}&FORMAT=json" } };
