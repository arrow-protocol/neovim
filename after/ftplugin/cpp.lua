vim.bo.shiftwidth = 4
vim.bo.tabstop = 4
vim.bo.softtabstop = 4

local compiler = {
	"g++",
	"-std=c++20",
	"-O2",
	"-Wall",
	"-Wextra",
	"-Wshadow",
	"-DLOCAL",
	"-D_GLIBCXX_DEBUG",
	"-Wl,--stack,268435456",
}

local function compile_and_run()
	vim.cmd.update()
	local binary = vim.fn.expand("%:p:r") .. ".exe"
	local command = vim.list_extend(vim.deepcopy(compiler), { vim.fn.expand("%:p"), "-o", binary })

	vim.system(command, { text = true }, function(result)
		vim.schedule(function()
			local lines = vim.split(result.stderr, "\n", { trimempty = true })
			vim.fn.setqflist({}, "r", { title = "g++", lines = lines })

			if result.code ~= 0 then
				vim.cmd("botright copen")
				return
			end

			vim.cmd("cclose")
			vim.cmd("botright 12new")
			vim.fn.jobstart({ binary }, { term = true })
			vim.cmd.startinsert()
		end)
	end)
end

vim.keymap.set("n", "<leader>r", compile_and_run, { buffer = true, desc = "Compile and run" })
