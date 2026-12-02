# shellcheck shell=bash

get_soc_vendor() {
	if [[ -n "${VICHARAK_CONFIG_SOC_VENDOR_OVERRIDE:=}" ]] || [[ ! -f /proc/device-tree/compatible ]]; then
		echo "$VICHARAK_CONFIG_SOC_VENDOR_OVERRIDE"
	else
		tr $"\0" $"\n" </proc/device-tree/compatible | tail -n 1 | cut -d "," -f 1
	fi
}

get_product_id() {
	if [[ -n "${VICHARAK_CONFIG_PRODUCT_ID_OVERRIDE:=}" ]] || [[ ! -f /proc/device-tree/compatible ]]; then
		echo "$VICHARAK_CONFIG_PRODUCT_ID_OVERRIDE"
	else
		tr $"\0" $"\n" </proc/device-tree/compatible | head -n 1 | cut -d "," -f 2
	fi
}

__is_soc_vendor() {
	__parameter_count_check 1 "$@"
	[[ "$(get_soc_vendor)" == "$1" ]]
}

#helper for Rockchip-only features
__is_rockchip_board() {
	__is_soc_vendor "rockchip"
}
