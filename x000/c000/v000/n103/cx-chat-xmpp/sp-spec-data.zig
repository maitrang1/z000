pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cx-chat-xmpp"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "cx-chat-xmpp <send|stat> <addr> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install go-sendxmpp and write its config";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "go-sendxmpp", "${1}", "-m", "${2}" };
pub const statv = [_][]const u8{ "go-sendxmpp", "--version" };
