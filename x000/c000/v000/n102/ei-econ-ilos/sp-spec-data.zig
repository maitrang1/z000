pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ei-econ-ilos"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ei-econ-ilos <read|stat> <indc> <area> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://rplumber.ilo.org/data/indicator/?id=${1}&ref_area=${2}&timefrom=2023&format=.csv", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://rplumber.ilo.org/data/indicator/?id=UNE_DEAP_SEX_AGE_RT_A&ref_area=VNM&timefrom=2023&format=.csv", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
