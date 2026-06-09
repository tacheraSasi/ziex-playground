pub fn Page(ctx: zx.PageContext) zx.Component {
    var _zx = @import("zx").x.allocInit(ctx.arena);
    return _zx.ele(
        .main,
        .{
            .allocator = ctx.arena,
            .children = &.{
                _zx.cmp(
                    LoginForm,
                    .{ .name = "LoginForm", .client = .{ .name = "LoginForm", .id = "cec9808" } },
                    .{ .name = "Ziex Client" },
                ),
                _zx.cmp(
                    LoginForm,
                    .{ .name = "LoginForm" },
                    .{ .name = "Ziex Server" },
                ),
            },
        },
    );
}

const LoginInput = struct { name: []const u8, id: i32 = 123 };
pub fn LoginForm(ctx: *zx.ComponentCtx(LoginInput)) zx.Component {
    var _zx = @import("zx").x.allocInit(ctx.allocator);
    return _zx.ele(
        .form,
        .{
            .allocator = ctx.allocator,
            .attributes = _zx.attrs(.{
                _zx.attr("action", handleLogin),
            }),
            .children = &.{
                _zx.ele(
                    .input,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("name", "name"),
                            _zx.attr("value", ctx.props.name),
                        }),
                    },
                ),
                _zx.ele(
                    .input,
                    .{
                        .attributes = _zx.attrs(.{
                            _zx.attr("name", "id"),
                            _zx.attr("value", ctx.props.id),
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

fn handleLogin(data: LoginInput) void {
    zx.log.info("\n\nName: {s}\nID: {d}\n", .{ data.name, data.id });
}

pub const options: zx.PageOptions = .{
    .methods = &.{.POST},
};

const zx = @import("zx");
