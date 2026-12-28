pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mp-maps-plan"; pub const verb = "make"; pub const argn: usize = 1; pub const send = true;
pub const usag = "mp-maps-plan <make|stat> <area> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Java 21 and planetiler.jar in the run folder";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "java", "-jar", "planetiler.jar", "--area=${1}", "--download" };
pub const statv = [_][]const u8{ "java", "-jar", "planetiler.jar", "--help" };
