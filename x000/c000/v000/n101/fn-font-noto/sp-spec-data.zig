pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fn-font-noto"; pub const verb = "pull"; pub const argn: usize = 2; pub const send = false;
pub const usag = "fn-font-noto <pull|stat> <fmly> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://raw.githubusercontent.com/notofonts/notofonts.github.io/main/fonts/${r1}/hinted/ttf/${r1}-Regular.ttf", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://raw.githubusercontent.com/notofonts/notofonts.github.io/main/README.md", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
