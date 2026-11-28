//! acwm-msg: one-shot IPC client for the acwm compositor.
//!
//! Native Zig port of acwm-msg/acwm-msg.c. It only needs a Unix socket; no
//! Wayland or wlroots dependency.

const std = @import("std");
const Io = std.Io;

const usage_text =
    \\Usage: acwm-msg <command> [args...]
    \\
    \\One-shot queries (get):
    \\  get version                              Show compositor version
    \\  get cursorpos                            Show pointer position + monitor
    \\  get keymode                              Show current keymode
    \\  get keyboardlayout                       Show current keyboard layout
    \\  get last_open_surface [monitor]          Show last open surface (default focused monitor)
    \\  get monitor <name>                       Show monitor details
    \\  get focusing-client                      Show focused client details
    \\  get client <id>                          Show client details by ID
    \\  get tag <monitor> <index>                Show tag details (1-based index)
    \\  get all-clients                          List all clients
    \\  get all-monitors                         List all monitors
    \\  get all-devices                          List physical input devices
    \\  get all-layers                           List all open layer surfaces
    \\  get all-tags                             List all tags (all monitors)
    \\  get layouts                              List all available layouts
    \\  get tags <monitor>                       List tags for a monitor
    \\  dispatch <func>[,arg...] [client,<id>]   Call a compositor function
    \\     <func> and arguments are separated by commas.
    \\     Add 'client,<id>' at the beginning or end to target a specific client.
    \\     Examples:
    \\       dispatch togglefloating
    \\       dispatch movewin,10,100
    \\       dispatch movewin,10,100 client,4
    \\Persistent streams (watch):
    \\  watch monitor <name>                     Stream monitor changes
    \\  watch focusing-client                    Stream focused client changes
    \\  watch client <id>                        Stream client changes
    \\  watch tags <monitor>                     Stream tag changes for a monitor
    \\  watch all-monitors                       Stream all monitors changes
    \\  watch all-tags                           Stream all tags changes
    \\  watch all-clients                        Stream all clients changes
    \\  watch all-devices                        Stream the last input device that triggered an event
    \\  watch keymode                            Stream keymode changes
    \\  watch keyboardlayout                     Stream keyboard layout changes
    \\  watch last_open_surface [monitor]        Stream last open surface changes
    \\
    \\Environment:
    \\  ACWM_INSTANCE_SIGNATURE  IPC socket path (set by the compositor)
    \\
    \\Run 'acwm-msg --help', '-h' or 'help' to see this message.
    \\
;

fn writeStdout(io: Io, bytes: []const u8) void {
    var buffer: [1024]u8 = undefined;
    var w = Io.File.stdout().writer(io, &buffer);
    w.interface.writeAll(bytes) catch return;
    w.interface.flush() catch return;
}

fn writeStderr(io: Io, bytes: []const u8) void {
    var buffer: [1024]u8 = undefined;
    var w = Io.File.stderr().writer(io, &buffer);
    w.interface.writeAll(bytes) catch return;
    w.interface.flush() catch return;
}

pub fn run(init: std.process.Init) u8 {
    const io = init.io;
    const args = init.minimal.args.vector;

    if (args.len >= 2) {
        const first = std.mem.span(args[1]);
        if (std.mem.eql(u8, first, "--help") or
            std.mem.eql(u8, first, "-h") or
            std.mem.eql(u8, first, "help"))
        {
            writeStdout(io, usage_text);
            return 0;
        }
    }

    if (args.len < 2) {
        writeStderr(io, "Usage: acwm-msg <command> [args...]\n" ++
            "  get <type> ...      one-shot request\n" ++
            "  watch <type> ...    persistent stream\n");
        return 1;
    }

    const socket_path = init.minimal.environ.getPosix("ACWM_INSTANCE_SIGNATURE") orelse {
        writeStderr(io, "ACWM_INSTANCE_SIGNATURE is not set. Did you run 'acwm-msg' in acwm?\n");
        return 1;
    };

    var command: [4096]u8 = undefined;
    var stream = std.Io.Writer.fixed(&command);
    for (args[1..], 1..) |arg, i| {
        if (i != 1) stream.writeByte(' ') catch {
            writeStderr(io, "command too long.\n");
            return 1;
        };
        stream.writeAll(std.mem.span(arg)) catch {
            writeStderr(io, "command too long.\n");
            return 1;
        };
    }
    stream.writeByte('\n') catch {
        writeStderr(io, "command too long to append newline.\n");
        return 1;
    };

    var address = std.Io.net.UnixAddress.init(socket_path) catch {
        writeStderr(io, "invalid ACWM_INSTANCE_SIGNATURE.\n");
        return 1;
    };
    const connection = address.connect(io) catch {
        writeStderr(io, "connect: failed to connect to the compositor socket.\n");
        return 1;
    };
    defer connection.close(io);

    var write_buffer: [4096]u8 = undefined;
    var writer = connection.writer(io, &write_buffer);
    writer.interface.writeAll(stream.buffered()) catch {
        writeStderr(io, "send: failed to send the command.\n");
        return 1;
    };
    writer.interface.flush() catch {
        writeStderr(io, "send: failed to send the command.\n");
        return 1;
    };

    var read_buffer: [8192]u8 = undefined;
    var reader = connection.reader(io, &read_buffer);
    var out_buffer: [8192]u8 = undefined;
    var out = Io.File.stdout().writer(io, &out_buffer);
    _ = reader.interface.stream(&out.interface, .unlimited) catch {
        writeStderr(io, "recv: failed to read the response.\n");
        return 1;
    };
    out.interface.flush() catch return 1;
    return 0;
}

pub fn main(init: std.process.Init) u8 {
    return run(init);
}
