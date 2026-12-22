const std = @import("std");
pub const Code = enum(u8) { okay = 0, fail = 1, usag = 2, drif = 3, bloc = 4 };
pub const Fact = struct { name: []const u8, code: Code, note: []const u8 };
fn rank(code: Code) u8 { return switch (code) { .fail, .usag => 3, .drif => 2, .bloc => 1, .okay => 0 }; }
pub const Rept = struct { allo: std.mem.Allocator, list: std.ArrayList(Fact) = .empty, code: Code = .okay,
pub fn addz(self: *Rept, name: []const u8, code: Code, note: []const u8) void { self.list.append(self.allo, .{ .name = name, .code = code, .note = note }) catch {}; if (rank(code) > rank(self.code)) self.code = code; }
pub fn fmtz(self: *Rept, name: []const u8, code: Code, comptime patt: []const u8, args: anytype) void { self.addz(name, code, std.fmt.allocPrint(self.allo, patt, args) catch patt); } };
