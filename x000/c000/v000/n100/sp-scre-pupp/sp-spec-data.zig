pub const name = "sp-scre-pupp"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "shot", .help = "url out.png", .argc = 2, .exec = &.{ "node", "-e", "import('puppeteer').then(m=>m.default.launch().then(b=>b.newPage().then(p=>p.goto(process.argv[1]).then(()=>p.screenshot({path:process.argv[2],fullPage:true})).then(()=>b.close()))))", "{1}", "{2}" } } };
