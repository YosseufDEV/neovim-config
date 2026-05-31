return {
  'echasnovski/mini.icons',
  version = false,
  config = function()
    require('mini.icons').setup({})
    -- Hook it up so plugins looking for nvim-web-devicons use mini.icons instead
    require('mini.icons').mock_nvim_web_devicons()
  end
}
