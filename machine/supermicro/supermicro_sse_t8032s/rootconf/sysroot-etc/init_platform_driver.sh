# PDDF driver
modprobe pddf_client_module
modprobe pddf_cpld_module
modprobe pddf_cpld_driver
modprobe pddf_mux_module
modprobe pddf_fpgai2c_module
modprobe pddf_fpgai2c_driver
modprobe pddf_fpgapci_module
modprobe pddf_fpgapci_driver
modprobe pddf_xcvr_module
modprobe pddf_custom_fpga_algo
modprobe pddf_custom_xcvr_driver_module
modprobe pddf_custom_wdt
modprobe optoe
 
# Init Xilinx FPGA
echo "0x18d4" > /sys/kernel/pddf/devices/fpgapci/vendor_id
echo "0x100a" > /sys/kernel/pddf/devices/fpgapci/device_id
echo "0x01" > /sys/kernel/pddf/devices/fpgapci/virt_bus
echo "0x00" > /sys/kernel/pddf/devices/fpgapci/data_base_offset
echo "0x25000" > /sys/kernel/pddf/devices/fpgapci/data_size
echo "0x00010000" > /sys/kernel/pddf/devices/fpgapci/i2c_ch_base_offset
echo "0x1000" > /sys/kernel/pddf/devices/fpgapci/i2c_ch_size
echo "0x0e" > /sys/kernel/pddf/devices/fpgapci/virt_i2c_ch
echo "fpgapci_init" > /sys/kernel/pddf/devices/fpgapci/dev_ops

