pub fn Page(ctx: zx.PageContext) zx.Component {
    var _zx = @import("zx").x.allocInit(ctx.arena);
    return _zx.ele(
        .main,
        .{
            .allocator = ctx.arena,
            .children = &.{
                _zx.cmp(
                    AuthForm,
                    .{ .name = "AuthForm", .client = .{ .name = "AuthForm", .id = "ce02df4" } },
                    .{},
                ),
            },
        },
    );
}

const AuthState = struct { msg: []const u8, id: i32 = 0, name: ?[]const u8 = null };
const AuthInput = struct { name: []const u8, id: i32 };

pub fn AuthForm(ctx: *zx.ComponentContext) zx.Component {
    const auth = ctx.state(AuthState, .{ .msg = "Please log in." }).get();

    var _zx = @import("zx").x.allocInit(ctx.allocator);
    return _zx.ele(
        .form,
        .{
            .allocator = ctx.allocator,
            .attributes = _zx.attrs(.{
                _zx.attr("action", ctx.bind(handleSubmit)),
            }),
            .children = &.{
                if (auth.id != 0) _zx.ele(
                    .p,
                    .{
                        .children = &.{
                            _zx.txt("Welcome back, "),
                            _zx.expr(auth.name),
                            _zx.txt("!"),
                        },
                    },
                ) else _zx.ele(.fragment, .{}),
                _zx.ele(
                    .p,
                    .{
                        .children = &.{
                            _zx.expr(auth.msg),
                        },
                    },
                ),
                _zx.ele(
                    .input,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("placeholder", "Enter name"),
                            _zx.attr("name", "name"),
                            _zx.attr("required", ""),
                        }),
                    },
                ),
                _zx.ele(
                    .input,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("placeholder", "Enter ID (10-100)"),
                            _zx.attr("name", "id"),
                            _zx.attr("required", ""),
                        }),
                    },
                ),
                _zx.ele(
                    .button,
                    .{
                        .children = &.{
                            _zx.txt("Submit"),
                        },
                    },
                ),
            },
        },
    );
}

fn handleSubmit(ctx: *zx.server.Action.Stateful) void {
    const auth = ctx.state(AuthState);
    const input = ctx.data(AuthInput);

    if (input.id < 10 or input.id > 100)
        return auth.set(.{ .msg = "ID must be between 10 and 100." });

    auth.set(.{
        .id = input.id,
        .name = input.name,
        .msg = ctx.fmt("Hi {s}! You can register again!", .{input.name}) catch "Err",
    });
}

pub const options: zx.PageOptions = .{
    .methods = &.{.POST},
};

const zx = @import("zx");
