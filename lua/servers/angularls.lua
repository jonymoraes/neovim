local util = require("lspconfig.util")

local function get_probe_dir(root_dir)
  local found = vim.fs.find("node_modules", { path = root_dir, upward = true })[1]
  return found and vim.fs.dirname(found) .. "/node_modules" or ""
end

local function get_angular_core_version(root_dir)
  local pkg = vim.fs.find("package.json", { path = root_dir, upward = true })[1]
  if not pkg then
    return ""
  end

  local lines = vim.fn.readfile(pkg)
  if type(lines) ~= "table" then
    return ""
  end

  local contents = table.concat(lines, "\n")
  local ok, data = pcall(vim.json.decode, contents)
  if not ok or type(data) ~= "table" or type(data.dependencies) ~= "table" then
    return ""
  end

  local v = data.dependencies["@angular/core"]
  return v and v:match("%d+%.%d+%.%d+") or ""
end

local function angular_root_dir(fname)
  local root = util.search_ancestors(fname, function(path)
    if util.path.is_file(util.path.join(path, "angular.json")) then
      return path
    end
  end)
  if root then
    return root
  end
  return util.find_git_ancestor(fname) or vim.fn.getcwd()
end

return {
  cmd = nil, -- assigned dynamically below
  filetypes = { "typescript", "html", "typescriptreact", "typescript.tsx", "htmlangular" },
  root_dir = angular_root_dir,

  on_new_config = function(new_config, new_root_dir)
    local probe = get_probe_dir(new_root_dir)
    local vcore = get_angular_core_version(new_root_dir)
    new_config.cmd = {
      vim.fn.exepath("ngserver"),
      "--stdio",
      "--tsProbeLocations",
      probe,
      "--ngProbeLocations",
      probe,
      "--angularCoreVersion",
      vcore,
    }
    return new_config
  end,
}
