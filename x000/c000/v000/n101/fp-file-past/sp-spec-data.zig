pub const name = "fp-file-past"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "send", .help = "file", .argc = 1, .verb = "POST", .urlz = "https://pastebin.com/api/api_post.php", .ctyp = "application/x-www-form-urlencoded", .body = "api_dev_key={k1}&api_option=paste&api_paste_private=1&api_paste_expire_date=1W&api_paste_code={t1}" } };
