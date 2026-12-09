-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

-- Keep XIM available for legacy XWayland applications.
hl.env("XMODIFIERS", "@im=fcitx")

-- Render on the discrete Radeon first. Stable symlinks avoid PCI-path colons
-- being interpreted as separators in AQ_DRM_DEVICES.
local gpu_path = os.getenv("HOME") .. "/.config/hypr/"
hl.env("AQ_DRM_DEVICES", gpu_path .. "radeon-drm:" .. gpu_path .. "integrated-drm")
