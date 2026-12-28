pub const name = "rh-rout-here"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "rout", .help = "mode from-lat,lon to-lat,lon", .argc = 3, .verb = "GET", .urlz = "https://router.hereapi.com/v8/routes?transportMode={1}&origin={r2}&destination={r3}&return=summary&apiKey={k1}" } };
