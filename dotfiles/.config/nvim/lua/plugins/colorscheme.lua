-- Monochrome UI with lightly colored syntax
return {
  {
    "bjarneo/vantablack.nvim",
    lazy = false,
    priority = 1000, -- load before other plugins so they pick up the highlights
    init = function()
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "vantablack",
        callback = function()
          local set = vim.api.nvim_set_hl

          -- Function tokens use the plain foreground in the theme, so color them here.
          set(0, "Function", { fg = "#82aaff", bold = true })

          -- Keep UI chrome grayscale even though some palette entries are colored.
          set(0, "TabLineSel", { fg = "#0d0d0d", bg = "#c8c8c8" })
          set(0, "IncSearch", { fg = "#e0e0e0", bg = "#4a4a4a", bold = true })
          set(0, "Todo", { fg = "#0d0d0d", bg = "#b0b0b0", bold = true })

          -- A few Neovim built-in groups keep their default colors.
          set(0, "DiagnosticOk", { fg = "#b0b0b0" })
          set(0, "OkMsg", { fg = "#c8c8c8" })
          set(0, "Added", { fg = "#c8c8c8" })
          set(0, "Removed", { fg = "#888888" })
          set(0, "Changed", { fg = "#b0b0b0" })
          set(0, "FloatShadow", { bg = "#000000" })
          set(0, "FloatShadowThrough", { bg = "#000000" })
          set(0, "RedrawDebugClear", { bg = "#505050" })
          set(0, "RedrawDebugComposed", { bg = "#505050" })
          set(0, "RedrawDebugRecompose", { bg = "#505050" })
          set(0, "NvimInternalError", { fg = "#e0e0e0", bg = "#000000" })
        end,
      })
    end,
    opts = {
      transparent = false,
      styles = {
        comments = { italic = true },
        keywords = { bold = true },
      },
      on_colors = function(c)
        -- Muted syntax hues: violet keywords, blue functions/statements,
        -- green strings, amber numbers, cyan types/parameters.
        c.purple = "#c792ea"
        c.blue = "#82aaff"
        c.green = "#a3be8c"
        c.orange = "#e5b567"
        c.yellow = "#7ec8e3"

        -- Everything else stays neutral greys.
        c.comment = "#7a7a7a"
        c.cyan = "#8a8a8a"
        c.teal = "#909090"
        c.red = "#a0a0a0"
        c.magenta = "#b0b0b0"
        c.magenta2 = "#b0b0b0"
        c.green1 = "#b0b0b0"
        c.blue1 = "#a0a0a0"
        c.blue5 = "#888888"
        c.blue6 = "#9a9a9a"
        c.special_char = "#b0b0b0"

        -- Diagnostics get subtle hues too.
        c.error = "#d08787"
        c.warning = "#e5b567"
        c.info = "#82aaff"
        c.hint = "#909090"
        c.red1 = c.error
        c.blue2 = c.info

        -- Git/diff UI remains grayscale.
        c.git = { add = "#c8c8c8", delete = "#888888", change = "#b0b0b0", ignore = "#505050" }
        c.diff = { add = "#1a1a1a", delete = "#1a1a1a", change = "#222222", text = "#2a2a2a" }
        c.border = "#000000"
        c.border_highlight = "#a0a0a0"
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "vantablack",
    },
  },
}
