const std = @import("std");
const CONS = .{ .fail = 1, .usag = 2, .drft = 3, .bloc = 4 };
pub const Mesg = struct { what: []const u8, whyz: []const u8, fixz: []const u8 };
pub fn exitCode(erro: anyerror) u8 { return switch (erro) { error.UsagFail, error.ConfFail, error.PostFail, error.ImgsFail => CONS.usag, error.PageDrft => CONS.drft, error.Halt, error.NeedLogi, error.NeedLive, error.CapsFull, error.ChatNone, error.ListNone, error.UserNone, error.SentOnce, error.SentPend, error.DrafHave, error.ProfBusy => CONS.bloc, else => CONS.fail }; }
pub fn mesgAnyz(erro: anyerror) Mesg { return switch (erro) {
error.UsagFail => .{ .what = "bad usage", .whyz = "unknown command, flag or word", .fixz = "run: za-zalo-post help" },
error.ConfFail => .{ .what = "bad config", .whyz = "ac-conf.json has an unknown key or a bad value", .fixz = "fix the key or remove the file for defaults" },
error.PostFail => .{ .what = "bad post file", .whyz = "need only chat, text, imgs", .fixz = "{\"chat\":\"name\",\"text\":\"..\",\"imgs\":[\"/full/a.jpg\"]}" },
error.ImgsFail => .{ .what = "bad image", .whyz = "missing, not a full path, wrong type or too big", .fixz = "post file: fix imgs; saved car: add --next" },
error.NeedLive => .{ .what = "needs --live", .whyz = "this command opens Zalo", .fixz = "add --live" },
error.NeedLogi => .{ .what = "login needed", .whyz = "Zalo Web shows the QR page", .fixz = "run: za-zalo-post logi --live" },
error.Halt => .{ .what = "halted", .whyz = "lock, captcha or login-elsewhere seen", .fixz = "open Zalo by hand, clear it, retry" },
error.ProfBusy => .{ .what = "profile busy", .whyz = "another browser uses the Zalo profile", .fixz = "still busy after 4 min; close that window, the next run retries" },
error.ChatNone => .{ .what = "chat not found", .whyz = "no chat name contains this", .fixz = "check the name in Zalo" },
error.ListNone => .{ .what = "chat list empty", .whyz = "no chat names saved", .fixz = "run: za-zalo-post chat add \"name\"" },
error.UserNone => .{ .what = "user not found", .whyz = "au-user has no live user with that code", .fixz = "check: au-user list" },
error.HelpFail => .{ .what = "helper app failed", .whyz = "au-user or pt-post-text did not answer", .fixz = "build them and read the message above" },
error.DrafHave => .{ .what = "unsent draft in that chat", .whyz = "sending would mix it with your post", .fixz = "send or clear the draft in Zalo, then retry" },
error.SentOnce => .{ .what = "already sent", .whyz = "same chat, text and images", .fixz = "add --anew to send again" },
error.SentPend => .{ .what = "earlier send unconfirmed", .whyz = "it may or may not have arrived", .fixz = "look at the chat, then add --anew if it is missing" },
error.SendFail => .{ .what = "send not confirmed", .whyz = "the message did not show as sent in time", .fixz = "look at the chat before any retry" },
error.CapsFull => .{ .what = "daily cap reached", .whyz = "send_caps_dayz posts in 24h", .fixz = "retry tomorrow or raise the cap" },
error.PageDrft => .{ .what = "Zalo page changed", .whyz = "a needed button or box is missing", .fixz = "run: za-zalo-post prob --live" },
error.PageSlow => .{ .what = "Zalo did not load", .whyz = "no search box in time: slow network or a changed page", .fixz = "if it repeats: za-zalo-post prob --live" },
error.BrowNone => .{ .what = "no browser", .whyz = "Chrome or Edge not found", .fixz = "install Chrome or set brow_exec_path" },
error.LaunTime => .{ .what = "browser start timeout", .whyz = "no debug port appeared", .fixz = "close Chrome windows that use this profile" },
else => .{ .what = "failed", .whyz = @errorName(erro), .fixz = "re-run, check the 2-line log" } }; }
