//! Native Zig replacement for common/sig_ign.c.
//!
//! SIG_IGN is @ptrFromInt(1). Zig's handler pointer is `*align(1) const fn`,
//! so the special value is representable on aarch64 as well.

const std = @import("std");

export fn acwm_ignore_sigpipe() callconv(.c) void {
    var action = std.mem.zeroes(std.posix.Sigaction);
    action.handler = .{ .handler = std.posix.SIG.IGN };
    std.posix.sigaction(.PIPE, &action, null);
}
