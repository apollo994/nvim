-- Word count component: shows the count for the visual selection when there is one,
-- otherwise for the whole buffer. Only shown for prose filetypes.
local prose_filetypes = {
	markdown = true,
	text = true,
	tex = true,
	plaintex = true,
	rst = true,
	gitcommit = true,
}

local function word_count()
	local wc = vim.fn.wordcount()
	if wc.visual_words then
		return wc.visual_words .. " / " .. wc.words .. " words"
	end
	return wc.words .. " words"
end

require("lualine").setup({
	options = {
		theme = "catppuccin-nvim",
	},
	sections = {
		lualine_x = {
			{
				word_count,
				cond = function()
					return prose_filetypes[vim.bo.filetype] ~= nil
				end,
			},
			"encoding",
			"fileformat",
			"filetype",
		},
	},
})
