pub const name = "ei-econ-imfz"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "indi", .help = "", .argc = 0, .verb = "GET", .urlz = "https://www.imf.org/external/datamapper/api/v1/indicators" }, .{ .name = "getz", .help = "indicator country", .argc = 2, .verb = "GET", .urlz = "https://www.imf.org/external/datamapper/api/v1/{1}/{2}" } };
