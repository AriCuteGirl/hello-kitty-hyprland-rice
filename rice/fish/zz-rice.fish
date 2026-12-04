# Hello Kitty rice: fish colours (loaded after fish_frozen_theme.fish, so these win)
# Emptied again when you switch to a rice without it.

# what you type in the prompt
set --global fish_color_command FF8FB1   # a real command (ls, cd, test...) = light pink
set --global fish_color_error A8D8EA     # still typing / unknown command = blue, like inactive windows

# ls colours: folders #FF9EC7 (written as 38;2;R;G;B), no coloured background behind shared folders
# di = folder #FF9EC7, ow/tw = shared folders anyone can write to (like Elements) #FFE066, ln = link
set --global --export LS_COLORS 'di=1;38;2;255;158;199:ow=1;38;2;255;224;102:tw=1;38;2;255;224;102:ln=1;36'
