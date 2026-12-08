-- ============================================================
--  ascii_header.lua — random ASCII art for the alpha dashboard
--  Location: ~/.config/nvim/lua/ascii_header.lua
--
--  Art lives in:  ~/.config/nvim/ascii/*.txt
--  One file = one art. Add, delete, or edit files freely.
--  No code changes needed.
-- ============================================================

local M = {}

local art_dir = vim.fn.stdpath("config") .. "/ascii"
local uv = vim.uv or vim.loop

math.randomseed(uv.hrtime() % 2147483647)

-- Read one file, trim blank edges, pad every line to the same width
-- (alpha centers line by line, so ragged lines would skew the art).
local function read_art(path)
  local lines = vim.fn.readfile(path)
  while #lines > 0 and lines[1]:match("^%s*$") do table.remove(lines, 1) end
  while #lines > 0 and lines[#lines]:match("^%s*$") do table.remove(lines) end

  local width = 0
  for _, l in ipairs(lines) do
    width = math.max(width, vim.fn.strdisplaywidth(l))
  end
  for i, l in ipairs(lines) do
    lines[i] = l .. string.rep(" ", width - vim.fn.strdisplaywidth(l))
  end
  return lines
end

function M.pick(max_height)
  local files = vim.fn.glob(art_dir .. "/*.txt", false, true)
  local all, fitting = {}, {}

  for _, f in ipairs(files) do
    local art = read_art(f)
    if #art > 0 then
      table.insert(all, art)
      if not max_height or #art <= max_height then
        table.insert(fitting, art)
      end
    end
  end

  -- Prefer art that fits the window; fall back to any art if none fit.
  local pool = #fitting > 0 and fitting or all
  if #pool == 0 then return nil end
  return pool[math.random(#pool)]
end

function M.apply()
  local d_ok, dashboard = pcall(require, "alpha.themes.dashboard")
  if not d_ok then return end

  -- Leave room for the buttons below the header.
  local reserved = #dashboard.section.buttons.val * 2 + 6
  local art = M.pick()
  if not art then return end -- no art files: keep the existing header

  -- Only swap the header text. Do NOT call alpha.setup() again: that
  -- re-registers alpha's VimEnter hook after nvim-tree's, and alpha then
  -- skips itself (blank screen).
  dashboard.section.header.val = art
end

return M
