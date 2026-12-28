pub const name = "no-nosq-orac";
pub const host = "oci";
pub const modl = "";
pub const usag = " ARG1 ARG2";
pub const need: usize = 2;
pub const argz: []const []const u8 = &.{ "nosql", "query", "execute", "--compartment-id", "{1}", "--statement", "{2}" };
pub const star: []const []const u8 = &.{ "--version" };
