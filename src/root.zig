const std = @import("std");
pub const engine = @import("engine");

pub const Game = @import("game.zig").Game;
pub const GameState = @import("core/game_state.zig").GameState;

pub const assets = struct {
    pub const TextureAsset = @import("assets/texture_asset.zig").TextureAsset;
    pub const FontAsset = @import("assets/font_asset.zig").FontAsset;
    pub const PathAsset = @import("assets/path_asset.zig").PathAsset;
    pub const SoundAsset = @import("assets/sound_asset.zig").SoundAsset;
};

pub const Context = engine.Context(
    assets.TextureAsset,
    assets.FontAsset,
    assets.PathAsset,
    assets.SoundAsset,
);

pub const GameVTable = engine.GameVTable(Context);
