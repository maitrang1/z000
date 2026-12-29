const std = @import("std");
pub const Erro = error{ ConfFile, BadzArgs, HomeNone, BaseNone, OsysNone };
pub fn code(errz: anyerror) u8 { return switch (errz) { error.BadzArgs => 2, error.OsysNone => 4, else => 1 }; }
pub fn hint(errz: anyerror) []const u8 { return switch (errz) { error.ConfFile => "ac-conf.json unreadable or bad; fix: valid json, known keys only", error.BadzArgs => "usage: mp-mach-purg <scan|purg> [--pace day|week|mont|once] [--list] [--conf FILE]", error.HomeNone => "user home not found; check /etc/passwd", error.BaseNone => "no z000 folder above the app; run the built exe inside the repo", error.OsysNone => "Linux only for now; nothing was touched", else => "run again; if it repeats, check folder rights" }; }
