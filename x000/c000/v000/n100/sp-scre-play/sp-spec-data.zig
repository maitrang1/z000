pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sp-scre-play"; pub const verb = "shot"; pub const argn: usize = 2; pub const send = false;
pub const usag = "sp-scre-play <shot|stat> <link> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Playwright and its browsers";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "playwright", "screenshot", "${1}", "${2}" };
pub const statv = [_][]const u8{ "playwright", "--version" };
