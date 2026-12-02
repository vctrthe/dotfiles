# qutebrowser: semua setting di file ini, bukan lewat GUI
config.load_autoconfig(False)

# Tampilan
c.fonts.default_family = "JetBrainsMono Nerd Font"
c.fonts.default_size = "11pt"
c.colors.webpage.preferred_color_scheme = "dark"
c.tabs.position = "top"
c.tabs.show = "multiple"
c.statusbar.show = "in-mode"

# Privasi & iklan
c.content.blocking.method = "both"
c.content.autoplay = False

# Pencarian & halaman awal
c.url.searchengines = {"DEFAULT": "https://www.google.co.id/search?q={}"}
c.url.start_pages = ["https://www.google.co.id"]
c.url.default_page = "https://www.google.co.id"

# Warna Catppuccin Mocha untuk UI qutebrowser
base, surface0, text, blue, mauve, red = "#1e1e2e", "#313244", "#cdd6f4", "#89b4fa", "#cba6f7", "#f38ba8"
c.colors.tabs.bar.bg = base
c.colors.tabs.even.bg = c.colors.tabs.odd.bg = base
c.colors.tabs.selected.even.bg = c.colors.tabs.selected.odd.bg = surface0
c.colors.tabs.selected.even.fg = c.colors.tabs.selected.odd.fg = blue
c.colors.statusbar.normal.bg = c.colors.statusbar.command.bg = base
c.colors.statusbar.normal.fg = c.colors.statusbar.command.fg = text
c.colors.statusbar.insert.bg = blue
c.colors.statusbar.insert.fg = base
c.colors.completion.even.bg = c.colors.completion.odd.bg = base
c.colors.completion.fg = text
c.colors.completion.item.selected.bg = surface0
c.colors.completion.item.selected.fg = mauve
c.colors.completion.item.selected.border.top = c.colors.completion.item.selected.border.bottom = surface0
c.colors.hints.bg = mauve
c.colors.hints.fg = base
c.colors.messages.error.bg = red
