const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ho-holi-open";
pub const host = "openholidaysapi.org";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "publ", .argn = 3, .helpz = "ctry from till", .meth = "GET", .path = "/PublicHolidays?countryIsoCode={1}&validFrom={2}&validTo={3}&languageIsoCode=EN", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "schl", .argn = 3, .helpz = "ctry from till", .meth = "GET", .path = "/SchoolHolidays?countryIsoCode={1}&validFrom={2}&validTo={3}&languageIsoCode=EN", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };
