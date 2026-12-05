function godot_project()
  local paths_to_check = {'/', '/../'}
  local is_godot_project = false
  local godot_project_path = ''
  local cwd = vim.fn.getcwd()

  for key, value in pairs(paths_to_check) do
      if vim.uv.fs_stat(cwd .. value .. 'project.godot') then
          is_godot_project = true
          godot_project_path = cwd .. value
          break
      end
  end

  return {is_godot_project, godot_project_path}
end

local is_godot_project, godot_project_path = unpack(godot_project())
if is_godot_project then
  local is_server_running = vim.uv.fs_stat(godot_project_path .. '/server.pipe')
  if not is_server_running then
    vim.fn.serverstart(godot_project_path .. '/server.pipe')
  end
end
