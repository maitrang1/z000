pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cj-code-juni"; pub const verb = "runz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "cj-code-juni <runz|stat> <path> <clas> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Java; set jarz to junit-platform-console-standalone.jar";
pub const defs = [_][2][]const u8{ .{ "jarz", "" } };
pub const argv = [_][]const u8{ "java", "-jar", "${jarz}", "execute", "--class-path", "${1}", "--select-class", "${2}" };
pub const statv = [_][]const u8{ "java", "-jar", "${jarz}", "--version" };
