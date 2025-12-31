-- create dirs
vim.api.nvim_create_autocmd("BufWritePre", {
	callback = function()
		local dir = vim.fn.expand("<afile>:p:h")
		if vim.fn.isdirectory(dir) == 0 then
			vim.fn.mkdir(dir, "p")
		end
	end,
})
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*",
	callback = function()
		local codecrafters_file = vim.fn.findfile("codecrafters.yml", ".;")
		if codecrafters_file ~= "" then
			vim.opt_local.makeprg = "codecrafters $* 2>&1"
		end
	end,
})
