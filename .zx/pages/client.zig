var count: *zx.State(i128) = undefined;

pub fn CounterComponent(ctx: *zx.ComponentCtx(struct { count: i128 })) zx.Component {
    count = ctx.state(i128, ctx.props.count);

    var _zx = @import("zx").x.allocInit(ctx.allocator);
    return _zx.ele(
        .div,
        .{
            .allocator = ctx.allocator,
            .children = &.{
                _zx.ele(
                    .button,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("onclick", reset),
                        }),
                        .children = &.{
                            _zx.txt("Reset"),
                        },
                    },
                ),
                _zx.ele(
                    .h5,
                    .{
                        .children = &.{
                            _zx.expr(&count),
                        },
                    },
                ),
                _zx.ele(
                    .button,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("onclick", decrement),
                        }),
                        .children = &.{
                            _zx.txt("Decrement"),
                        },
                    },
                ),
                _zx.ele(
                    .button,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("onclick", increment),
                        }),
                        .children = &.{
                            _zx.txt("Increment"),
                        },
                    },
                ),
            },
        },
    );
}

fn increment() void {
    count.set(count.get() + 1);
    fetch("?increment=true");
}

fn decrement() void {
    count.set(count.get() - 1);
    fetch("?decrement=true");
}

fn reset(_: zx.client.Event) void {
    count.set(0);
    fetch("?reset=true");
}

fn fetch(url: []const u8) void {
    _ = zx.fetch(.noop, zx.allocator, url, .{}) catch {};
}

const zx = @import("zx");
