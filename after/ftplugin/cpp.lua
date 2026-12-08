vim.bo.shiftwidth = 4
vim.bo.tabstop = 4
vim.bo.softtabstop = 4

local flags = { "-std=c++20", "-O2", "-Wall", "-Wextra", "-Wshadow", "-DLOCAL", "-D_GLIBCXX_DEBUG" }

local function platform_settings()
	if vim.fn.has("win32") == 1 then
		return { compiler = "g++", stack_flag = "-Wl,--stack,268435456", binary_suffix = ".exe" }
	end

	return { compiler = "g++-16", stack_flag = "-Wl,-stack_size,0x10000000", binary_suffix = "" }
end

local function build_command(platform, source, binary)
	local command = { platform.compiler }
	vim.list_extend(command, flags)
	vim.list_extend(command, { platform.stack_flag, source, "-o", binary })
	return command
end

local function fill_error_list(compiler_output)
	local lines = vim.split(compiler_output, "\n", { trimempty = true })
	vim.fn.setqflist({}, "r", { title = "g++", lines = lines })
end

local function run_in_terminal(binary)
	vim.cmd("botright 16new")
	vim.fn.jobstart({ binary }, { term = true })
	vim.cmd.startinsert()
end

local function compile_and_run()
	vim.cmd.update()

	local platform = platform_settings()
	local source = vim.fn.expand("%:p")
	local binary = vim.fn.expand("%:p:r") .. platform.binary_suffix

	local on_compiled = vim.schedule_wrap(function(result)
		fill_error_list(result.stderr)

		if result.code ~= 0 then
			vim.cmd("botright copen")
			return
		end

		vim.cmd("cclose")
		run_in_terminal(binary)
	end)

	vim.system(build_command(platform, source, binary), { text = true }, on_compiled)
end

vim.keymap.set("n", "<leader>r", compile_and_run, { buffer = true, desc = "Compile and run" })
