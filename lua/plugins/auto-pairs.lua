return {
	"windwp/nvim-autopairs",
	event = "InsertEnter",
	opts = {
		check_ts = true, -- use treesitter to check for pairs
		ts_config = {
			lua = { "string" }, -- don't add pairs inside lua string treesitter nodes
			javascript = { "template_string" },
			java = false,
		},
		disable_filetype = { "TelescopePrompt", "snacks_picker_input" },
		fast_wrap = {
			map = "<M-e>",
			chars = { "{", "[", "(", '"', "'" },
			pattern = [=[[%'%"%)%>%]%)%}%,]]=],
			end_key = "$",
			keys = "qwertyuiopzxcvbnmasdfghjkl",
			check_comma = true,
			highlight = "Search",
			highlight_grey = "Comment",
		},
	},
}
