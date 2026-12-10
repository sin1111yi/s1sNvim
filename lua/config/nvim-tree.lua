-- Directory names excluded from file watching, at any depth.
-- Entries are literal names, not paths or patterns. The tree still shows them.
return {
  watcher_ignore_dirs = {
    -- Build output and dependency directories.
    'build',
    'target',
    'node_modules',
    -- Tool caches and Python environments.
    '.cache',
    '.ccls-cache',
    '.zig-cache',
    '__pycache__',
    '.pytest_cache',
    '.mypy_cache',
    '.venv',
    'venv',
    -- Vivado scratch files and generated IP output.
    '.Xil',
    'ip_user_files',
  },
}
