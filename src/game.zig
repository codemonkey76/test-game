const std = @import("std");
const g = @import("root.zig");
const GameState = g.GameState;

pub const Game = struct {
    allocator: std.mem.Allocator,
    state: GameState,

    const Self = @This();

    pub fn init(allocator: std.mem.Allocator) !Self {
        return .{
            .allocator = allocator,
            .state = undefined,
        };
    }

    pub fn run(self: *Self) !void {
        try g.engine.run(
            g.assets.TextureAsset,
            g.assets.FontAsset,
            g.assets.PathAsset,
            g.assets.SoundAsset,
            self.allocator,
            self,
            g.GameVTable{
                .init = Self.onInit,
                .draw = Self.onDraw,
                .update = Self.onUpdate,
                .shutdown = Self.onShutdown,
            },
        );
    }

    fn onInit(ptr: *anyopaque, ctx: *g.Context) !void {
        const self: *Self = @ptrCast(@alignCast(ptr));
        try self.state.init(self.allocator, ctx);
    }

    fn onUpdate(ptr: *anyopaque, ctx: *g.Context, dt: f32) !void {
        const self: *Self = @ptrCast(@alignCast(ptr));
        try self.state.update(ctx, dt);
    }

    fn onDraw(ptr: *anyopaque, ctx: *g.Context) !void {
        const self: *Self = @ptrCast(@alignCast(ptr));
        try self.state.draw(ctx);
    }

    fn onShutdown(ptr: *anyopaque, ctx: *g.Context) void {
        const self: *Self = @ptrCast(@alignCast(ptr));
        self.state.shutdown(ctx);
    }
};
