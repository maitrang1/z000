pub const name = "so-secr-orac";
pub const host = "oci";
pub const modl = "";
pub const usag = " ARG1";
pub const need: usize = 1;
pub const argz: []const []const u8 = &.{ "secrets", "secret-bundle", "get", "--secret-id", "{1}" };
pub const star: []const []const u8 = &.{ "--version" };
