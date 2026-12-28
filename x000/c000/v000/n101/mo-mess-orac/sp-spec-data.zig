pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mo-mess-orac"; pub const verb = "push"; pub const argn: usize = 1; pub const send = true;
pub const usag = "mo-mess-orac <push|stat> <file> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install oci CLI; set quid to the queue OCID";
pub const defs = [_][2][]const u8{ .{ "quid", "" } };
pub const argv = [_][]const u8{ "oci", "queue", "messages", "put-messages", "--queue-id", "${quid}", "--messages", "file://${1}" };
pub const statv = [_][]const u8{ "oci", "--version" };
