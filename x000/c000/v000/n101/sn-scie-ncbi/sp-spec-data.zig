pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sn-scie-ncbi"; pub const verb = "find"; pub const argn: usize = 2; pub const send = false;
pub const usag = "sn-scie-ncbi <find|stat> <dbnm> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi?db=${1}&term=${2}&retmode=json&retmax=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "esearchresult.idlist" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/einfo.fcgi?retmode=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
