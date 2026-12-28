pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pb-phot-biod"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pb-phot-biod <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "BHL API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.biodiversitylibrary.org/api3?op=PublicationSearch&searchterm=${1}&searchtype=C&format=json&apikey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "Result|Title,ItemUrl" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.biodiversitylibrary.org/api3?op=GetLanguages&format=json&apikey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
