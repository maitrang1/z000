const reqs = @import("rq-reqs-make.zig"); pub const name = "fg-fake-gofa"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "numb", .argn = 1, .body = "package main\nimport (\"fmt\"; \"github.com/brianvoe/gofakeit/v7\")\nfunc main() { for i := 0; i < {{1}}; i++ { fmt.Println(gofakeit.Name(), gofakeit.Email()) } }\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .body = "go mod init fake && go get github.com/brianvoe/gofakeit/v7 && go run .\n", .kind = .text } };
