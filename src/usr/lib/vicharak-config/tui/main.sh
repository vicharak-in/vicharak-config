# shellcheck shell=bash

# shellcheck source=src/usr/lib/vicharak-config/mod/tui.sh
source "/usr/lib/vicharak-config/mod/tui.sh"

# shellcheck source=src/usr/lib/vicharak-config/tui/overlay/overlay.sh
source "/usr/lib/vicharak-config/tui/overlay/overlay.sh"
# shellcheck source=src/usr/lib/vicharak-config/tui/comm/comm.sh
source "/usr/lib/vicharak-config/tui/comm/comm.sh"
# shellcheck source=src/usr/lib/vicharak-config/tui/hardware/hardware.sh
source "/usr/lib/vicharak-config/tui/hardware/hardware.sh"
# shellcheck source=src/usr/lib/vicharak-config/tui/local/local.sh
source "/usr/lib/vicharak-config/tui/local/local.sh"
# shellcheck source=src/usr/lib/vicharak-config/tui/system/system.sh
source "/usr/lib/vicharak-config/tui/system/system.sh"
# shellcheck source=src/usr/lib/vicharak-config/tui/advanced/advanced.sh
source "/usr/lib/vicharak-config/tui/advanced/advanced.sh"
# shellcheck source=src/usr/lib/vicharak-config/tui/user/user.sh
source "/usr/lib/vicharak-config/tui/user/user.sh"
# shellcheck source=src/usr/lib/vicharak-config/tui/kernel/kernel.sh
source "/usr/lib/vicharak-config/tui/kernel/kernel.sh"

if $DEBUG; then
	# shellcheck source=src/usr/lib/vicharak-config/tui/test/test.sh
	source "/usr/lib/vicharak-config/tui/test/test.sh"
fi

__tui_about() {
	local version
	version="$(dpkg -s vicharak-config | grep -w "^Version:" | awk '{print $2}')"
	if [ -z "$version" ]; then
		msgbox "vicharak-config - Vicharak system setup utility
Copyright $(date +%Y) Vicharak Computers Pvt Ltd"
	else
		msgbox "vicharak-config ($version) - Vicharak system setup utility
Copyright $(date +%Y) Vicharak Computers Pvt Ltd"
	fi
}

__tui_main() {
	menu_init
	menu_add __system "System Maintenance"
	menu_add __hardware "Hardware"
	menu_add __overlay "Overlays"
	menu_add __kernel "Linux Kernel"
	menu_add __comm "Connectivity"
	menu_add __advanced "Advanced Options"
	menu_add __user "User Settings"
	menu_add __local "Localization"
	if $DEBUG; then
		menu_add __advanced "Common advanced Options"
		menu_add __test "TUI Test"
	fi
	menu_add __tui_about "About"
	menu_show "Please select an option below:"
}
