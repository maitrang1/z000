pub const name = "sa-spor-ahkt"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "sumz", .help = "export.xml", .argc = 1, .exec = &.{ "python3", "-c", "import sys,collections,xml.etree.ElementTree as E;c=collections.Counter(e.get('type')for _,e in E.iterparse(sys.argv[1])if e.tag=='Record');print(*c.most_common(20),sep=chr(10))", "{1}" } } };
