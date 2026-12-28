const reqs = @import("rq-reqs-make.zig"); pub const name = "pz-paym-zalo"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "form", .meth = .emit, .help = "appi tran user cent time", .argn = 5, .body = "app_id={{1}}\napp_trans_id={{2}}\napp_user={{3}}\namount={{4}}\napp_time={{5}}\nembed_data={}\nitem=[]\n", .kind = .text }, .{ .name = "sign", .meth = .emit, .help = "appi tran user cent time", .argn = 5, .body = "printf \"%s\" \"{{1}}|{{2}}|{{3}}|{{4}}|{{5}}|{}|[]\" | openssl dgst -sha256 -hmac \"$ZALOPAY_KEY1\"\n", .kind = .text } };
