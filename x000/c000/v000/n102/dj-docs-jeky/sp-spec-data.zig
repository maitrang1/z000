pub const name = "dj-docs-jeky";
pub const host = "jekyll";
pub const modl = "";
pub const usag = " ARG1 ARG2";
pub const need: usize = 2;
pub const argz: []const []const u8 = &.{ "build", "-s", "{1}", "-d", "{2}" };
pub const star: []const []const u8 = &.{ "--version" };
