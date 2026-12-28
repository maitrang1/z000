pub const name = "rn-remo-noma"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "open", .help = "session.nxs", .argc = 1, .exec = &.{ "nxplayer", "--session", "{1}" } }, .{ .name = "stat", .help = "", .argc = 0, .exec = &.{ "nxserver", "--status" } }, .{ .name = "list", .help = "", .argc = 0, .exec = &.{ "nxserver", "--list" } } };
