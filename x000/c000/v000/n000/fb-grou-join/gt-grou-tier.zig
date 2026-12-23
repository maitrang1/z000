const std = @import("std");
fn isWord(byte: u8) bool { return byte >= 128 or std.ascii.isAlphanumeric(byte); }
fn hasName(text: []const u8, list: []const []const u8) bool { for (list) |word| { var from: usize = 0; while (std.mem.findPos(u8, text, from, word)) |spot| : (from = spot + 1) { const ends = spot + word.len; if ((spot == 0 or !isWord(text[spot - 1])) and (ends == text.len or !isWord(text[ends]))) return true; } } return false; }
pub fn tierOfzz(aren: std.mem.Allocator, name: []const u8, brnd: []const []const u8, modl: []const []const u8) !i64 { const low = try std.ascii.allocLowerString(aren, name); if (hasName(low, modl)) return 2; return if (hasName(low, brnd)) 1 else 0; }
