pub const name = "dm-data-melt";
pub const host = "meltano";
pub const modl = "";
pub const usag = " ARG1 ARG2";
pub const need: usize = 2;
pub const argz: []const []const u8 = &.{ "run", "{1}", "{2}" };
pub const star: []const []const u8 = &.{ "--version" };
