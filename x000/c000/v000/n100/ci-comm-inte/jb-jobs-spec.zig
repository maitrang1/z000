const reqs = @import("rq-reqs-make.zig"); pub const name = "ci-comm-inte"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "emit", .meth = .emit, .help = "acct page", .argn = 2, .body = "<script>var idcomments_acct='{{1}}';var idcomments_post_id='{{2}}';var idcomments_post_url;</script><span id=\"IDCommentsPostTitle\" style=\"display:none\"></span><script src=\"https://www.intensedebate.com/js/genericCommentWrapperV2.js\"></script>\n", .kind = .text } };
