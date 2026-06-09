pub fn Page(ctx: zx.PageContext) !zx.Component {
    const query = ctx.request.queries;

    if (query.get("reset")) |_|
        count = 0
    else if (query.get("increment")) |_|
        count += 1
    else if (query.get("decrement")) |_|
        count -= 1
    else
        count += 1;

    var _zx = @import("zx").x.allocInit(ctx.arena);
    return _zx.ele(
        .main,
        .{
            .allocator = ctx.arena,
            .children = &.{
                _zx.ele(
                    .p,
                    .{
                        .children = &.{
                            _zx.txt("Ziex is a framework for building web applications with Zig."),
                        },
                    },
                ),
                _zx.ele(
                    .a,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("href", zx.info.homepage),
                            _zx.attr("target", "_blank"),
                        }),
                        .children = &.{
                            _zx.txt("See Ziex Docs →"),
                        },
                    },
                ),
                _zx.ele(
                    .br,
                    .{},
                ),
                _zx.cmp(
                    CounterComponent,
                    .{ .name = "CounterComponent", .client = .{ .name = "CounterComponent", .id = "c886435" } },
                    .{ .count = count },
                ),
                _zx.ele(
                    .br,
                    .{},
                ),
                _zx.ele(
                    .hr,
                    .{},
                ),
                _zx.ele(
                    .div,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("class", "link-row"),
                        }),
                        .children = &.{
                            _zx.ele(
                                .a,
                                .{
                                    .attributes = _zx.attrs(.{
                                        _zx.attr("href", "/form"),
                                    }),
                                    .children = &.{
                                        _zx.txt("Server State"),
                                    },
                                },
                            ),
                            _zx.ele(
                                .a,
                                .{
                                    .attributes = _zx.attrs(.{
                                        _zx.attr("href", "/actions"),
                                    }),
                                    .children = &.{
                                        _zx.txt("Server Action"),
                                    },
                                },
                            ),
                            _zx.ele(
                                .a,
                                .{
                                    .attributes = _zx.attrs(.{
                                        _zx.attr("href", "/actions/client"),
                                    }),
                                    .children = &.{
                                        _zx.txt("Client Action"),
                                    },
                                },
                            ),
                            _zx.ele(
                                .a,
                                .{
                                    .attributes = _zx.attrs(.{
                                        _zx.attr("href", "/actions/server"),
                                    }),
                                    .children = &.{
                                        _zx.txt("Server Event"),
                                    },
                                },
                            ),
                        },
                    },
                ),
            },
        },
    );
}
var count: i128 = 0;

const zx = @import("zx");
pub const CounterComponent = @import("./client.zig").CounterComponent;
