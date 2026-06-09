pub const routes = [_]zx.server.ServerMeta.Route{
    .{
        .path = "/",
        .page = zx.server.ServerMeta.page(@import("pages/page.zig")),
        .layout = zx.server.ServerMeta.layout(@import("pages/layout.zig")),
        .page_opts = getOptions(@import("pages/page.zig"), zx.PageOptions),
        .layout_opts = getOptions(@import("pages/layout.zig"), zx.LayoutOptions),
    },
    .{
        .path = "/form",
        .page = zx.server.ServerMeta.page(@import("pages/form/page.zig")),
        .page_opts = getOptions(@import("pages/form/page.zig"), zx.PageOptions),
    },
    .{
        .path = "/actions",
        .page = zx.server.ServerMeta.page(@import("pages/actions/page.zig")),
        .page_opts = getOptions(@import("pages/actions/page.zig"), zx.PageOptions),
    },
    .{
        .path = "/actions/server",
        .page = zx.server.ServerMeta.page(@import("pages/actions/server/page.zig")),
        .page_opts = getOptions(@import("pages/actions/server/page.zig"), zx.PageOptions),
    },
    .{
        .path = "/actions/client",
        .page = zx.server.ServerMeta.page(@import("pages/actions/client/page.zig")),
        .page_opts = getOptions(@import("pages/actions/client/page.zig"), zx.PageOptions),
    },
    .{
        .path = "/api",
        .route = zx.server.ServerMeta.route(@import("routes/api/route.zig"), null),
        .route_opts = getOptions(@import("routes/api/route.zig"), zx.RouteOptions),
    },
};

pub const RoutePaths = enum {
    @"/",
    @"/form",
    @"/actions",
    @"/actions/server",
    @"/actions/client",
    @"/api",
};

pub const meta = zx.server.ServerMeta{
    .routes = &routes,
    .rootdir = ".zx",
};

const zx = @import("zx");
pub const components = @import("components.zig");

fn getOptions(comptime T: type, comptime R: type) ?R {
    return if (@hasDecl(T, "options")) T.options else null;
}
