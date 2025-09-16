return {
  ['profile-include'] = function()
    local profile = os.getenv('QUARTO_PROFILE')
    if not profile or profile == '' then return pandoc.Null() end
    local path = 'colleges/' .. profile .. '.qmd'
    local f = io.open(path, 'r')
    if not f then
      quarto.log.warning('profile-include: not found: ' .. path)
      return pandoc.Null()
    end
    local txt = f:read('*a'); f:close()
    return pandoc.read(txt, 'markdown').blocks
  end
}
