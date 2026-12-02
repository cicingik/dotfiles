-- bash-language-server stats every file on PATH before it answers `initialize`.
-- Under WSL the Windows dirs (/mnt/c/...) take ~16s to scan, so drop them.
local path = vim.tbl_filter(function(dir)
  return not dir:match("^/mnt/")
end, vim.split(vim.env.PATH or "", ":", { plain = true }))

return {
  cmd_env = { PATH = table.concat(path, ":") },
}
