const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sm-sync-mong";
pub const host = "";
pub const auth = "envz|MURI";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "dbnm", "" }, .{ "coll", "" } };
pub const need: []const []const u8 = &.{ "dbnm", "coll" };
pub const cmds = [_]Cmdz{ .{ .name = "watc", .argn = 1, .helpz = "secs", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "mongosh", "--nodb", "--quiet", "--eval", "const c=connect(process.env.MURI).getSiblingDB(\"{dbnm}\").getCollection(\"{coll}\").watch([],{maxAwaitTimeMS:1000}); const end=Date.now()+1000*Number(\"{1}\"); while(Date.now()<end){const d=c.tryNext(); if(d) printjson(d);}" }, .need = &.{ "dbnm", "coll" }, .anon = false } };
