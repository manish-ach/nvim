-- lua/config/build.lua
local function run_rs_file()
	local src = vim.fn.expand("%:p")
	if vim.fn.filereadable(src) == 0 or not src:match("%.rs$") then
		vim.notify("no saved Rust file", vim.log.levels.WARN)
		return
	end
	vim.cmd.write()

	local out_rs = "/tmp/" .. vim.fn.fnamemodify(src, ":t:r")
	local res = vim.system({ "rustc", src, "-o", out_rs }, { text = true }):wait()
	if res.code ~= 0 then
		vim.notify(res.stderr, vim.log.levels.ERROR)
		return
	end

	local buf = vim.api.nvim_create_buf(false, true)
	local w, h = math.floor(vim.o.columns * 0.8), math.floor(vim.o.lines * 0.8)
	vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = w,
		height = h,
		col = math.floor((vim.o.columns - w) / 2),
		row = math.floor((vim.o.lines - h) / 2),
		style = "minimal",
		border = "rounded",
	})
	vim.fn.jobstart({ out_rs }, { term = true })
	vim.cmd.startinsert()
	vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf })
end

vim.keymap.set("n", "<leader>cr", run_rs_file, { desc = "compile & run Rust file in float" })
