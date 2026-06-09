pub fn Page(ctx: zx.PageContext) zx.Component {
    var _zx = @import("zx").x.allocInit(ctx.arena);
    return _zx.ele(
        .main,
        .{
            .allocator = ctx.arena,
            .children = &.{
                _zx.cmp(
                    EventForm,
                    .{ .name = "EventForm", .client = .{ .name = "EventForm", .id = "c12a439" } },
                    .{},
                ),
            },
        },
    );
}

pub fn EventForm(ctx: *zx.ComponentContext) zx.Component {
    const count = ctx.state(i32, 1);
    var _zx = @import("zx").x.init();
    return _zx.ele(
        .button,
        .{
            .attributes = _zx.attrs(.{
                _zx.attr("onclick", ctx.bind(onclick)),
            }),
            .children = &.{
                _zx.txt(" Click Me "),
                _zx.expr(count),
            },
        },
    );
}

fn onclick(e: *zx.server.Event.Stateful) void {
    const c = e.state(i32);
    c.set(c.get() + 1);
    zx.log.info("Count> {d}. \n", .{c.get()});
}

pub const options: zx.PageOptions = .{
    .methods = &.{ .GET, .POST },
};

const zx = @import("zx");
