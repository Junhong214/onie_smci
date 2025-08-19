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

echo 2 > /sys/kernel/pddf/devices/platform/num_psus
echo 7 > /sys/kernel/pddf/devices/platform/num_fantrays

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

# I2C Device Install
#####################################################################################
# MUX1

## MUX1 - Create ##
echo "0x01" > /sys/kernel/pddf/devices/mux/parent_bus
echo "0x71" > /sys/kernel/pddf/devices/mux/dev_addr
echo "pca9548" > /sys/kernel/pddf/devices/mux/dev_type
echo "MUX1" > /sys/kernel/pddf/devices/mux/i2c_name
echo "0x0F" > /sys/kernel/pddf/devices/mux/virt_bus
echo "add" > /sys/kernel/pddf/devices/mux/dev_ops
echo "-2" > /sys/bus/i2c/devices/1-0071/idle_state

#===================================================================================#
### MUX1 - PORT1 ###

#### PORT1-EEPROM ####
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-15/new_device
echo port1 > /sys/bus/i2c/devices/15-0050/port_name

### PORT1-CTRL ####
echo "0xF" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT1-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "1"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX1 - PORT2 ###

### PORT2-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-16/new_device
echo port2 > /sys/bus/i2c/devices/16-0050/port_name

### PORT2-CTRL ###
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT2-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "2"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX1 - PORT3 ###

### PORT3-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-17/new_device
echo port3 > /sys/bus/i2c/devices/17-0050/port_name

### PORT3-CTRL ###
echo "0x11" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT3-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "3"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX1 - PORT4 ###

### PORT4-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-18/new_device
echo port4 > /sys/bus/i2c/devices/18-0050/port_name

### PORT4-CTRL ###
echo "0x12" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT4-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "4"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX1 - PORT5 ###

### PORT5-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-19/new_device
echo port5 > /sys/bus/i2c/devices/19-0050/port_name

### PORT5-CTRL ###
echo "0x13" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT5-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "5"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX1 - PORT6 ###

### PORT6-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-20/new_device
echo port6 > /sys/bus/i2c/devices/20-0050/port_name

### PORT6-CTRL ###
echo "0x14" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT6-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "6"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX1 - PORT7 ###

### PORT7-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-21/new_device
echo port7 > /sys/bus/i2c/devices/21-0050/port_name

### PORT7-CTRL ###
echo "0x15" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT7-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "7"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX1 - PORT8 ###

### PORT8-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-22/new_device
echo port8 > /sys/bus/i2c/devices/22-0050/port_name

### PORT8-CTRL ###
echo "0x16" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT8-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "8"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C2" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#####################################################################################
# MUX2

## MUX2 - Create ##
echo "0x01" > /sys/kernel/pddf/devices/mux/parent_bus
echo "0x73" > /sys/kernel/pddf/devices/mux/dev_addr
echo "pca9548" > /sys/kernel/pddf/devices/mux/dev_type
echo "MUX2" > /sys/kernel/pddf/devices/mux/i2c_name
echo "0x17" > /sys/kernel/pddf/devices/mux/virt_bus
echo "add" > /sys/kernel/pddf/devices/mux/dev_ops
echo "-2" > /sys/bus/i2c/devices/1-0073/idle_state

#===================================================================================#
### MUX2 - PORT9 ###

### PORT9-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-23/new_device
echo port9 > /sys/bus/i2c/devices/23-0050/port_name

### PORT9-CTRL ###
echo "0x17" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT9-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "9"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX2 - PORT10 ###

### PORT10-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-24/new_device
echo port10 > /sys/bus/i2c/devices/24-0050/port_name

### PORT10-CTRL ###
echo "0x18" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT10-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "10"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX2 - PORT11 ###

### PORT11-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-25/new_device
echo port11 > /sys/bus/i2c/devices/25-0050/port_name

### PORT11-CTRL ###
echo "0x19" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT11-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "11"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX2 - PORT12 ###

### PORT12-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-26/new_device
echo port12 > /sys/bus/i2c/devices/26-0050/port_name

### PORT12-CTRL ###
echo "0x1A" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT12-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "12"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx
echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C3" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops
#===================================================================================#
### MUX2 - PORT13 ###

### PORT13-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-27/new_device
echo port13 > /sys/bus/i2c/devices/27-0050/port_name

### PORT13-CTRL ###
echo "0x1B" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT13-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "13"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX2 - PORT14 ###

### PORT14-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-28/new_device
echo port6 > /sys/bus/i2c/devices/28-0050/port_name

### PORT14-CTRL ###
echo "0x1C" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT14-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "14"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX2 - PORT15 ###

### PORT15-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-29/new_device
echo port15 > /sys/bus/i2c/devices/29-0050/port_name

### PORT15-CTRL ###
echo "0x1D" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT15-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "15"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops
#===================================================================================#
### MUX2 - PORT16 ###

### PORT16-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-30/new_device
echo port16 > /sys/bus/i2c/devices/30-0050/port_name

### PORT16-CTRL ###
echo "0x1E" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT16-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "16"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C4" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#####################################################################################
# MUX3

## MUX3 - Create ##
echo "0x01" > /sys/kernel/pddf/devices/mux/parent_bus
echo "0x70" > /sys/kernel/pddf/devices/mux/dev_addr
echo "pca9548" > /sys/kernel/pddf/devices/mux/dev_type
echo "MUX3" > /sys/kernel/pddf/devices/mux/i2c_name
echo "0x1F" > /sys/kernel/pddf/devices/mux/virt_bus
echo "add" > /sys/kernel/pddf/devices/mux/dev_ops
echo "-2" > /sys/bus/i2c/devices/1-0070/idle_state

#===================================================================================#
### MUX3 - PORT17 ###

### PORT17-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-31/new_device
echo port17 > /sys/bus/i2c/devices/31-0050/port_name

### PORT17-CTRL ###
echo "0x1F" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT17-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "17"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX3 - PORT18 ###

### PORT18-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-32/new_device
echo port18 > /sys/bus/i2c/devices/32-0050/port_name

### PORT18-CTRL ###
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT18-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "18"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX3 - PORT19 ###

### PORT19-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-33/new_device
echo port19 > /sys/bus/i2c/devices/33-0050/port_name

### PORT19-CTRL ###
echo "0x21" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT19-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "19"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX3 - PORT20 ###

### PORT20-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-34/new_device
echo port20 > /sys/bus/i2c/devices/34-0050/port_name

### PORT20-CTRL ###
echo "0x22" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT20-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "20"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C5" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX3 - PORT21 ###

### PORT21-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-35/new_device
echo port21 > /sys/bus/i2c/devices/35-0050/port_name

### PORT21-CTRL ###
echo "0x23" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT21-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "21"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX3 - PORT22 ###

### PORT22-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-36/new_device
echo port22 > /sys/bus/i2c/devices/36-0050/port_name

### PORT22-CTRL ###
echo "0x24" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT22-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "22"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX3 - PORT23 ###

### PORT23-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-37/new_device
echo port23 > /sys/bus/i2c/devices/37-0050/port_name

### PORT23-CTRL ###
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT23-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "23"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX3 - PORT24 ###

### PORT24-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-38/new_device
echo port24 > /sys/bus/i2c/devices/38-0050/port_name

### PORT24-CTRL ###
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT24-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "24"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x25" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C6" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#####################################################################################
# MUX4

## MUX4 - Create ##
echo "0x01" > /sys/kernel/pddf/devices/mux/parent_bus
echo "0x72" > /sys/kernel/pddf/devices/mux/dev_addr
echo "pca9548" > /sys/kernel/pddf/devices/mux/dev_type
echo "MUX4" > /sys/kernel/pddf/devices/mux/i2c_name
echo "0x27" > /sys/kernel/pddf/devices/mux/virt_bus
echo "add" > /sys/kernel/pddf/devices/mux/dev_ops
echo "-2" > /sys/bus/i2c/devices/1-0072/idle_state

#===================================================================================#
### MUX4 - PORT25 ###

### PORT25-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-39/new_device
echo port25 > /sys/bus/i2c/devices/39-0050/port_name

### PORT25-CTRL ###
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT25-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "25"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX4 - PORT26 ###

### PORT26-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-40/new_device
echo port26 > /sys/bus/i2c/devices/40-0050/port_name

### PORT26-CTRL ###
echo "0x28" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT26-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "26"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX4 - PORT27 ###

### PORT27-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-41/new_device
echo port27 > /sys/bus/i2c/devices/41-0050/port_name

### PORT27-CTRL ###
echo "0x29" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT27-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "27"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX4 - PORT28 ###

### PORT28-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-42/new_device
echo port28 > /sys/bus/i2c/devices/42-0050/port_name

### PORT28-CTRL ###
echo "0x2A" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT28-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "28"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx
echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name

echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x26" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C7" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX4 - PORT29 ###

### PORT29-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-43/new_device
echo port29 > /sys/bus/i2c/devices/43-0050/port_name

### PORT29-CTRL ###
echo "0x2B" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT21-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "29"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x10" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX4 - PORT30 ###

### PORT30-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-44/new_device
echo port30 > /sys/bus/i2c/devices/44-0050/port_name

### PORT30-CTRL ###
echo "0x2C" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT30-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "30"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x20" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX4 - PORT31 ###

### PORT31-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-45/new_device
echo port31 > /sys/bus/i2c/devices/45-0050/port_name

### PORT31-CTRL ###
echo "0x2D" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT31-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "31"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x06" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x40" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#===================================================================================#
### MUX4 - PORT32 ###

### PORT32-EEPROM ###
echo optoe3 0x50 > /sys/bus/i2c/devices/i2c-46/new_device
echo port32 > /sys/bus/i2c/devices/46-0050/port_name

### PORT32-CTRL ###
echo "0x2E" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT32-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "32"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_reset" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_lpmode" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x07" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x80" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_intr_status" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x27" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgai2c" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAI2C8" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#####################################################################################
# PORT33

# PORT33-EEPROM ##
echo optoe2 0x50 > /sys/bus/i2c/devices/i2c-2/new_device
echo port33 > /sys/bus/i2c/devices/2-0050/port_name

## PORT33-CTRL ##
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT33-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "33"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx

echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x1000" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgapci" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAPCIE0" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_txfault" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x1000" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgapci" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAPCIE0" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_txdisable" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x1000" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgapci" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAPCIE0" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x05" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_rxlos" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x1000" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgapci" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAPCIE0" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#####################################################################################
# PORT34

## PORT34-EEPROM ##
echo optoe2 0x50 > /sys/bus/i2c/devices/i2c-3/new_device
echo port34 > /sys/bus/i2c/devices/3-0050/port_name

## PORT34-CTRL ##
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/parent_bus
echo "0x66" > /sys/kernel/pddf/devices/xcvr/i2c/dev_addr
echo "pddf_xcvr" > /sys/kernel/pddf/devices/xcvr/i2c/dev_type
echo "PORT34-CTRL" > /sys/kernel/pddf/devices/xcvr/i2c/i2c_name
echo "34"  > /sys/kernel/pddf/devices/xcvr/i2c/dev_idx
echo "xcvr_present" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x1000" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgapci" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAPCIE0" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_txfault" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x1000" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgapci" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAPCIE0" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x02" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x04" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_txdisable" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x1000" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgapci" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAPCIE0" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x03" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops

echo "xcvr_rxlos" > /sys/kernel/pddf/devices/xcvr/i2c/attr_name
echo "0x1000" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devaddr
echo "fpgapci" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devtype
echo "FPGAPCIE0" > /sys/kernel/pddf/devices/xcvr/i2c/attr_devname
echo "0x08" > /sys/kernel/pddf/devices/xcvr/i2c/attr_offset
echo "0x00" > /sys/kernel/pddf/devices/xcvr/i2c/attr_mask
echo "0x01" > /sys/kernel/pddf/devices/xcvr/i2c/attr_cmpval
echo "1" > /sys/kernel/pddf/devices/xcvr/i2c/attr_len
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/attr_ops
echo "add" > /sys/kernel/pddf/devices/xcvr/i2c/dev_ops

#####################################################################################
## FPGAI2C1 - Create ##
echo "0x0D" > /sys/kernel/pddf/devices/fpgai2c/parent_bus
echo "0x20" > /sys/kernel/pddf/devices/fpgai2c/dev_addr
echo "i2c_fpga" > /sys/kernel/pddf/devices/fpgai2c/dev_type
echo "FPGAI2C1" > /sys/kernel/pddf/devices/fpgai2c/i2c_name
echo "add" > /sys/kernel/pddf/devices/fpgai2c/dev_ops

## FPGAI2C2 - Create ##
echo "0x0D" > /sys/kernel/pddf/devices/fpgai2c/parent_bus
echo "0x21" > /sys/kernel/pddf/devices/fpgai2c/dev_addr
echo "i2c_fpga" > /sys/kernel/pddf/devices/fpgai2c/dev_type
echo "FPGAI2C2" > /sys/kernel/pddf/devices/fpgai2c/i2c_name
echo "add" > /sys/kernel/pddf/devices/fpgai2c/dev_ops

## FPGAI2C3 - Create ##
echo "0x0D" > /sys/kernel/pddf/devices/fpgai2c/parent_bus
echo "0x22" > /sys/kernel/pddf/devices/fpgai2c/dev_addr
echo "i2c_fpga" > /sys/kernel/pddf/devices/fpgai2c/dev_type
echo "FPGAI2C3" > /sys/kernel/pddf/devices/fpgai2c/i2c_name
echo "add" > /sys/kernel/pddf/devices/fpgai2c/dev_ops

## FPGAI2C4 - Create ##
echo "0x0D" > /sys/kernel/pddf/devices/fpgai2c/parent_bus
echo "0x23" > /sys/kernel/pddf/devices/fpgai2c/dev_addr
echo "i2c_fpga" > /sys/kernel/pddf/devices/fpgai2c/dev_type
echo "FPGAI2C4" > /sys/kernel/pddf/devices/fpgai2c/i2c_name
echo "add" > /sys/kernel/pddf/devices/fpgai2c/dev_ops

## FPGAI2C5 - Create ##
echo "0x0E" > /sys/kernel/pddf/devices/fpgai2c/parent_bus
echo "0x24" > /sys/kernel/pddf/devices/fpgai2c/dev_addr
echo "i2c_fpga" > /sys/kernel/pddf/devices/fpgai2c/dev_type
echo "FPGAI2C5" > /sys/kernel/pddf/devices/fpgai2c/i2c_name
echo "add" > /sys/kernel/pddf/devices/fpgai2c/dev_ops

## FPGAI2C6 - Create ##
echo "0x0E" > /sys/kernel/pddf/devices/fpgai2c/parent_bus
echo "0x25" > /sys/kernel/pddf/devices/fpgai2c/dev_addr
echo "i2c_fpga" > /sys/kernel/pddf/devices/fpgai2c/dev_type
echo "FPGAI2C6" > /sys/kernel/pddf/devices/fpgai2c/i2c_name
echo "add" > /sys/kernel/pddf/devices/fpgai2c/dev_ops

## FPGAI2C7 - Create ##
echo "0x0E" > /sys/kernel/pddf/devices/fpgai2c/parent_bus
echo "0x26" > /sys/kernel/pddf/devices/fpgai2c/dev_addr
echo "i2c_fpga" > /sys/kernel/pddf/devices/fpgai2c/dev_type
echo "FPGAI2C7" > /sys/kernel/pddf/devices/fpgai2c/i2c_name
echo "add" > /sys/kernel/pddf/devices/fpgai2c/dev_ops

## FPGAI2C8 - Create ##
echo "0x0E" > /sys/kernel/pddf/devices/fpgai2c/parent_bus
echo "0x27" > /sys/kernel/pddf/devices/fpgai2c/dev_addr
echo "i2c_fpga" > /sys/kernel/pddf/devices/fpgai2c/dev_type
echo "FPGAI2C8" > /sys/kernel/pddf/devices/fpgai2c/i2c_name
echo "add" > /sys/kernel/pddf/devices/fpgai2c/dev_ops
