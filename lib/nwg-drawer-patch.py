from pathlib import Path

tools = Path("tools.go")
text = tools.read_text()
old_flatpak = (
    'flatpakDirs := []string{filepath.Join(home, ".local/share/flatpak/exports/share/applications"),\n'
    '\t\t"/var/lib/flatpak/exports/share/applications"}'
)
new_flatpak = 'flatpakDirs := []string{}; _ = home; _ = []string{\n\t\t""}'
if old_flatpak not in text:
    raise SystemExit("nwg-drawer flatpak block not found")
text = text.replace(old_flatpak, new_flatpak, 1)

old_data_dir = 'func dataDir() string {\n\txdgDataDirs := os.Getenv("XDG_DATA_DIRS")'
new_data_dir = (
    "func dataDir() string {\n"
    '\tif dir := os.Getenv("OBUNNY_DRAWER_DATA_DIR"); dir != "" {\n'
    "\t\treturn dir\n"
    "\t}\n"
    '\txdgDataDirs := os.Getenv("XDG_DATA_DIRS")'
)
if old_data_dir not in text:
    raise SystemExit("nwg-drawer dataDir block not found")
tools.write_text(text.replace(old_data_dir, new_data_dir, 1))

ui = Path("uicomponents.go")
text = ui.read_text()
old_category = (
    "button = gtk.NewButtonFromIconName(cat.Icon, int(gtk.IconSizeMenu))\n"
    '\t\t\tbutton.SetObjectProperty("name", "category-button")'
)
new_category = (
    "button = gtk.NewButtonFromIconName(cat.Icon, int(gtk.IconSizeMenu))\n"
    '\t\t\tbutton.SetObjectProperty("name", "category-"+cat.Name)'
)
if old_category not in text:
    raise SystemExit("nwg-drawer category button block not found")
ui.write_text(text.replace(old_category, new_category, 1))

main = Path("main.go")
text = main.read_text()
old_window = (
    "win = gtk.NewWindow(gtk.WindowToplevel)\n"
    "\tif win != nil {\n"
    '\t\tlog.Debugf("win addr: %p native: %x", win, win.Native())\n'
    "\t} else {\n"
    '\t\tlog.Panic("Failed creating window")\n'
    "\t}"
)
new_window = old_window + (
    "\n\n"
    "\tif screen := gdk.ScreenGetDefault(); screen != nil {\n"
    "\t\tif visual := screen.RGBAVisual(); visual != nil {\n"
    "\t\t\twin.SetVisual(visual)\n"
    "\t\t\twin.SetAppPaintable(true)\n"
    "\t\t}\n"
    "\t}"
)
if old_window not in text:
    raise SystemExit("nwg-drawer window block not found")
text = text.replace(old_window, new_window, 1)

old_box = (
    "\touterVBox := gtk.NewBox(gtk.OrientationVertical, 0)\n"
    "\twin.Add(outerVBox)"
)
new_box = (
    "\touterVBox := gtk.NewBox(gtk.OrientationVertical, 0)\n"
    '\touterVBox.SetObjectProperty("name", "drawer")\n'
    "\twin.Add(outerVBox)"
)
if old_box not in text:
    raise SystemExit("nwg-drawer outer box block not found")
text = text.replace(old_box, new_box, 1)

old_categories_box = "categoriesWrapper = gtk.NewBox(gtk.OrientationHorizontal, 0)"
new_categories_box = (
    "categoriesWrapper = gtk.NewBox(gtk.OrientationHorizontal, 0)\n"
    '\t\tcategoriesWrapper.SetObjectProperty("name", "categories")'
)
if old_categories_box not in text:
    raise SystemExit("nwg-drawer categories box block not found")
main.write_text(text.replace(old_categories_box, new_categories_box, 1))
