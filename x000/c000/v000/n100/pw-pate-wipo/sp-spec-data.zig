pub const name = "pw-pate-wipo"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "srch", .help = "words", .argc = 1, .exec = &.{ "{v.opnr}", "https://patentscope.wipo.int/search/en/result.jsf?query=FP:{u1}" } }, .{ .name = "show", .help = "docid", .argc = 1, .exec = &.{ "{v.opnr}", "https://patentscope.wipo.int/search/en/detail.jsf?docId={u1}" } } };
