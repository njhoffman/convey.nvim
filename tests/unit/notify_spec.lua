describe("convey.views.notify close", function()
  local notify_view, state

  before_each(function()
    for key in pairs(package.loaded) do
      if key:match("^convey") then
        package.loaded[key] = nil
      end
    end
    notify_view = require("convey.views.notify")
    state = require("convey.state")
  end)

  local function float()
    local buf = vim.api.nvim_create_buf(false, true)
    return vim.api.nvim_open_win(buf, false, { relative = "editor", row = 0, col = 0, width = 5, height = 1 })
  end

  it("closes the open popup", function()
    local wid = float()
    state.notify_wid = wid
    notify_view.close()
    assert.is_false(vim.api.nvim_win_is_valid(wid))
    assert.is_nil(state.notify_wid)
  end)

  it("forgets a popup that is already gone", function()
    local wid = float()
    vim.api.nvim_win_close(wid, true)
    state.notify_wid = wid
    assert.has_no.errors(notify_view.close)
    assert.is_nil(state.notify_wid)
  end)

  it("does nothing without a popup", function()
    state.notify_wid = nil
    assert.has_no.errors(notify_view.close)
  end)
end)
