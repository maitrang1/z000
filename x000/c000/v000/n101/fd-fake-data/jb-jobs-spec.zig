const reqs = @import("rq-reqs-make.zig"); pub const name = "fd-fake-data"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "numb", .argn = 1, .body = "import net.datafaker.Faker;\npublic class Fake { public static void main(String[] args) { Faker f = new Faker(); for (int i = 0; i < {{1}}; i++) System.out.println(f.name().fullName() + \",\" + f.internet().emailAddress()); } }\n", .kind = .text }, .{ .name = "deps", .meth = .emit, .body = "<dependency><groupId>net.datafaker</groupId><artifactId>datafaker</artifactId><version>2.4.2</version></dependency>\n", .kind = .text } };
