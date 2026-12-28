pub const name = "hh-holi-hebc"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "year", .help = "year", .argc = 1, .verb = "GET", .urlz = "https://www.hebcal.com/hebcal?v=1&cfg=json&year={1}&maj=on&min=on&mod=on" }, .{ .name = "conv", .help = "yyyy-mm-dd", .argc = 1, .verb = "GET", .urlz = "https://www.hebcal.com/converter?cfg=json&date={1}&g2h=1" } };
