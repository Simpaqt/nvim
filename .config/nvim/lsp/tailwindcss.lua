return {
  cmd = { 'tailwindcss-language-server', '--stdio' },
  filetypes = { 'html', 'css', 'svelte', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'elixir', 'eelixir', 'heex' },
  root_markers = { 'tailwind.config.js', 'tailwind.config.ts', 'tailwind.config.cjs', 'tailwind.config.mjs' },
}
