pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hy-holi-yasu"; pub const verb = "list"; pub const argn: usize = 2; pub const send = false;
pub const usag = "hy-holi-yasu <list|stat> <ctry> <year> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install PHP and composer require azuyalabs/yasumi";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "php", "-r", "require \"vendor/autoload.php\"; foreach(Yasumi\\Yasumi::create($argv[1],(int)$argv[2]) as $h) echo $h->format(\"Y-m-d\"),\" \",$h->getName(),PHP_EOL;", "--", "${1}", "${2}" };
pub const statv = [_][]const u8{ "php", "--version" };
