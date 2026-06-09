pub const components = [_]zx.Client.ComponentMeta{

    .{
        .type = .client,
        .id = "ce02df4",
        .name = "AuthForm",
        .path = "pages/form/page.zig",
        .import = zx.Client.ComponentMeta.init(@import("pages/form/page.zig").AuthForm),
        .route = "/form",
    },
    .{
        .type = .client,
        .id = "c886435",
        .name = "CounterComponent",
        .path = "pages/page.zig",
        .import = zx.Client.ComponentMeta.init(@import("pages/page.zig").CounterComponent),
        .route = "/",
    },
    .{
        .type = .client,
        .id = "c12a439",
        .name = "EventForm",
        .path = "pages/actions/server/page.zig",
        .import = zx.Client.ComponentMeta.init(@import("pages/actions/server/page.zig").EventForm),
        .route = "/actions/server",
    },
    .{
        .type = .client,
        .id = "cec9808",
        .name = "LoginForm",
        .path = "pages/actions/page.zig",
        .import = zx.Client.ComponentMeta.init(@import("pages/actions/page.zig").LoginForm),
        .route = "/actions",
    },
    .{
        .type = .client,
        .id = "c544f04",
        .name = "EventForm",
        .path = "pages/actions/client/page.zig",
        .import = zx.Client.ComponentMeta.init(@import("pages/actions/client/page.zig").EventForm),
        .route = "/actions/client",
    },
};

const zx = @import("zx");
