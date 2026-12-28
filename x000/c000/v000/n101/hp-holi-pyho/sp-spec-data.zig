pub const name = "hp-holi-pyho"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "list", .help = "country year", .argc = 2, .exec = &.{ "python3", "-I", "-c", "import holidays,sys;[print(d,n) for d,n in sorted(holidays.country_holidays(sys.argv[1],years=int(sys.argv[2])).items())]", "{1}", "{2}" } } };
