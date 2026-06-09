pub fn Layout(ctx: zx.LayoutContext, children: zx.Component) zx.Component {
    var _zx = @import("zx").x.allocInit(ctx.arena);
    return _zx.ele(
        .html,
        .{
            .allocator = ctx.arena,
            .attributes = _zx.attrs(.{
                _zx.attr("lang", "en-US"),
            }),
            .children = &.{
                _zx.ele(
                    .head,
                    .{
                        .children = &.{
                            _zx.ele(
                                .meta,
                                .{
                                    .attributes = _zx.attrs(.{
                                        _zx.attr("charset", "UTF-8"),
                                    }),
                                },
                            ),
                            _zx.ele(
                                .meta,
                                .{
                                    .attributes = _zx.attrs(.{
                                        _zx.attr("name", "viewport"),
                                        _zx.attr("content", "width=device-width, initial-scale=1.0"),
                                    }),
                                },
                            ),
                            _zx.ele(
                                .title,
                                .{
                                    .children = &.{
                                        _zx.txt("Ziex"),
                                    },
                                },
                            ),
                            _zx.ele(
                                .link,
                                .{
                                    .attributes = _zx.attrs(.{
                                        _zx.attr("rel", "stylesheet"),
                                        _zx.attr("href", "/assets/style.css"),
                                    }),
                                },
                            ),
                        },
                    },
                ),
                _zx.ele(
                    .body,
                    .{
                        .children = &.{
                            _zx.ele(
                                .h1,
                                .{
                                    .children = &.{
                                        _zx.txt("Ziex"),
                                    },
                                },
                            ),
                            _zx.expr(children),
                        },
                    },
                ),
            },
        },
    );
}

const zx = @import("zx");
