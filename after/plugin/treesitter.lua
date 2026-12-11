-- nvim-treesitter `main` branch (Neovim 0.12+): it only installs parsers/queries;
-- highlighting, folds and selection are built into Neovim.
require 'nvim-treesitter'.install {
    "astro", "bash", "c", "css", "csv", "devicetree", "diff", "dockerfile", "git_config", "git_rebase",
    "gitcommit", "gitignore", "go", "gomod", "gosum", "hcl", "helm", "html", "ini", "javascript", "json",
    "lua", "markdown", "markdown_inline", "nix", "nu", "pem", "python", "requirements", "rust", "solidity", "sql",
    "ssh_config", "terraform", "toml", "tsx", "typescript", "vim", "vimdoc", "xml", "yaml",
}

vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
        if not pcall(vim.treesitter.start, args.buf) then return end
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})

-- Incremental selection: Neovim 0.12's built-in `an` (grow) / `in` (shrink)
vim.keymap.set('x', '<c-k>', 'an', { remap = true })
vim.keymap.set('x', '<c-j>', 'in', { remap = true })

require 'treesitter-context'.setup {
    enable = true,
    max_lines = 4,
}
