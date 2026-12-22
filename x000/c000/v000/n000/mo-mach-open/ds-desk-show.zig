const Disp = opaque {}; const Wind = c_ulong; const Atom = c_ulong;
const Mess = extern struct { kind: c_int = 33, seri: c_ulong = 0, sent: c_int = 1, disp: *Disp, wind: Wind, type: Atom, form: c_int = 32, data: [5]c_long };
const Evnt = extern union { mess: Mess, padz: [24]c_long };
extern fn XOpenDisplay(name: ?[*:0]const u8) ?*Disp;
extern fn XDefaultRootWindow(disp: *Disp) Wind;
extern fn XInternAtom(disp: *Disp, name: [*:0]const u8, only: c_int) Atom;
extern fn XSendEvent(disp: *Disp, wind: Wind, prop: c_int, mask: c_long, evnt: *Evnt) c_int;
extern fn XCloseDisplay(disp: *Disp) c_int;
pub fn show(desk: u32) bool { const disp = XOpenDisplay(null) orelse return false; defer _ = XCloseDisplay(disp); const root = XDefaultRootWindow(disp); var evnt: Evnt = .{ .padz = @splat(0) }; evnt = .{ .mess = .{ .disp = disp, .wind = root, .type = XInternAtom(disp, "_NET_CURRENT_DESKTOP", 0), .data = .{ desk - 1, 0, 0, 0, 0 } } }; return XSendEvent(disp, root, 0, 0x180000, &evnt) != 0; }
