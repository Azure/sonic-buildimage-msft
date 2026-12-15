#!/bin/bash
# Installed on all PDDF based Nexthop platforms.
# Runs before PDDF.

# TODO: Move PDDF device JSON file programmatically to
#       /usr/share/sonic/device/${PLATFORM}/pddf/pddf-device.json
#       based on hardware API version.

log() {
  logger -t "pre_pddf_init" "$@"
}

# Run nh_gen after asic_init.sh because some template lookup commands
# require the ASIC to be out of reset.
nh_gen pddf_device_json
nh_gen pcie_yaml
nh_gen pd_plugin_json

exit 0
