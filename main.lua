-- name: [CS] Hugh morris
-- description: I feel a bit more like myself. :3

local TEXT_MOD_NAME = "[CS] Hugh Morris"

if not _G.charSelectExists then
    djui_popup_create("\\#ffffdc\\\n"..TEXT_MOD_NAME.."\nRequires the Character Select Mod\nto use as a Library!\n\nPlease turn on the Character Select Mod\nand Restart the Room!", 6)
    return 0
end

local E_MODEL_HUGH = smlua_model_util_get_id("hugh_geo")
local TEX_ICON_HUGH = get_texture_info("hugh_icon")
local HUGH_GRAFFITI = get_texture_info("hugh_graffiti")

local PALETTE_HUGH = {
    [PANTS]  = "FB2E30",
    [SHIRT]  = "9F26FC",
    [GLOVES] = "360099",
    [SHOES]  = "1900FF",
    [HAIR]   = "A048E5",
    [SKIN]   = "F6F0E4",
    [CAP]    = "FFFB00",
	[EMBLEM] = "000672"
}

_G.charSelect.character_add_palette_preset(E_MODEL_HUGH, PALETTE_HUGH)

CHAR_HUGH_MORRIS = _G.charSelect.character_add(
    "Hugh Morris", -- Character Name
    "IFABMLM", -- Description
    "Honi", -- Credits
    "9F26FC",           -- Menu Color
    E_MODEL_HUGH,       -- Character Model
    CT_LUIGI,           -- Override Character
    TEX_ICON_HUGH, -- Life Icon
    1,                  -- Camera Scale
    0                   -- Vertical Offset
)

charSelect.character_add_graffiti(CHAR_HUGH_MORRIS, HUGH_GRAFFITI)