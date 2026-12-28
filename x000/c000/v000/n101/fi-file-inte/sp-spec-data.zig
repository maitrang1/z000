pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fi-file-inte"; pub const verb = "push"; pub const argn: usize = 1; pub const send = true;
pub const usag = "fi-file-inte <push|stat> <file> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "npm install -g @internxt/cli and log in";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "internxt", "upload-file", "--file=${1}" };
pub const statv = [_][]const u8{ "internxt", "--version" };
