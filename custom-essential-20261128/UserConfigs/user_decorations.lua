-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================
hl.config({
  general = {
    border_size = 2,
    gaps_in = 3,
    gaps_out = { top = 6, right = 8, bottom = 12, left = 8 },
    col = {
      active_border = {
        colors = { "rgba(95e6cbff)", "rgba(59c2ffff)", "rgba(d2a6ffff)" },
        angle = 45,
      },
      inactive_border = "rgba(45475aff)",
    },
  },
  decoration = {
    rounding = 12,
  },
})

-- Example general overrides:
-- hl.config({
--   general = {
--     border_size = 1,
--     gaps_in = 4,
--     gaps_out = 6,
--   },
-- })

-- Example decoration overrides:
-- hl.config({
--   decoration = {
--     rounding = 10,
--     active_opacity = 1.0,
--     inactive_opacity = 0.95,
--     fullscreen_opacity = 1.0,
--     dim_inactive = true,
--     dim_strength = 0.1,
--     dim_special = 0.8,
--     shadow = {
--       enabled = true,
--       range = 2,
--       render_power = 1,
--       color = "rgba(8db4ffff)",
--       color_inactive = "rgba(5f6578ff)",
--     },
--     blur = {
--       enabled = true,
--       size = 6,
--       passes = 3,
--       new_optimizations = true,
--       xray = true,
--       ignore_opacity = true,
--       special = true,
--       popups = true,
--     },
--   },
-- })

-- Example group styling:
-- hl.config({
--   group = {
--     col = {
--       border_active = "rgba(ffffffff)",
--     },
--     groupbar = {
--       col = {
--         active = "rgba(0f111aff)",
--       },
--     },
--   },
-- })
