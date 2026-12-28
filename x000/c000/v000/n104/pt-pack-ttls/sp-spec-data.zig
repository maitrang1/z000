pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pt-pack-ttls"; pub const verb = "push"; pub const argn: usize = 1; pub const send = true;
pub const usag = "pt-pack-ttls <push|stat> <name> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Docker; tag the image as ttl.sh/<name>:1h first; it is public";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "docker", "push", "ttl.sh/${1}:1h" };
pub const statv = [_][]const u8{ "docker", "version" };
