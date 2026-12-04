local function workspace_dir()
	local root = vim.fs.root(0, { "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle", "settings.gradle.kts", ".git" })
		or vim.fn.getcwd()
	local name = vim.fn.fnamemodify(root, ":t") .. "-" .. vim.fn.sha256(root):sub(1, 8)
	return vim.fn.stdpath("cache") .. "/jdtls/workspace/" .. name
end

return {
	cmd = {
		"/usr/bin/jdtls",
		"--jvm-arg=-Xms256m",
		"--jvm-arg=-Xmx1G",
		"--jvm-arg=-XX:+UseParallelGC",
		"--jvm-arg=-XX:GCTimeRatio=4",
		"--jvm-arg=-XX:AdaptiveSizePolicyWeight=90",
		"--jvm-arg=-Dsun.zip.disableMemoryMapping=true",
		"-data",
		workspace_dir(),
	},
	filetypes = { "java" },
	root_markers = {
		"pom.xml",
		"build.gradle",
		"build.gradle.kts",
		"settings.gradle",
		"settings.gradle.kts",
		".git",
	},
	settings = {
		java = {
			autobuild = { enabled = false },
			signatureHelp = { enabled = true },
			contentProvider = { preferred = "fernflower" },
			completion = {
				maxResults = 50,
				guessMethodArguments = true,
			},
			maven = { downloadSources = false },
			eclipse = { downloadSources = false },
		},
	},
}
