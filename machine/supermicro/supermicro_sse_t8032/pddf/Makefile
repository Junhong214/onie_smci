PWD         := $(shell pwd)
KERNEL_DIR   = ../../kernel/linux/

obj-m += optoe.o

obj-m += i2c/modules/client/pddf_client_module.o \
         i2c/modules/cpld/driver/pddf_cpld_driver.o \
         i2c/modules/cpld/pddf_cpld_module.o \
         i2c/modules/cpldmux/driver/pddf_cpldmux_driver.o \
         i2c/modules/cpldmux/pddf_cpldmux_module.o \
         i2c/modules/fan/pddf_fan_module.o \
         i2c/modules/fpgai2c/driver/pddf_fpgai2c_driver.o \
         i2c/modules/fpgai2c/pddf_fpgai2c_module.o \
         i2c/modules/fpgapci/driver/pddf_fpgapci_driver.o \
         i2c/modules/fpgapci/algos/pddf_xilinx_device_7021_algo.o \
         i2c/modules/fpgapci/pddf_fpgapci_module.o \
         i2c/modules/gpio/pddf_gpio_module.o \
         i2c/modules/led/pddf_led_module.o \
         i2c/modules/mux/pddf_mux_module.o \
         i2c/modules/psu/pddf_psu_module.o \
         i2c/modules/sysstatus/pddf_sysstatus_module.o \
         i2c/modules/xcvr/pddf_xcvr_module.o

obj-m += pddf_fan_driver_module.o \
         pddf_psu_driver_module.o \
         pddf_xcvr_driver_module.o

pddf_fan_driver_module-objs := \
    i2c/modules/fan/driver/pddf_fan_driver.o \
    i2c/modules/fan/driver/pddf_fan_api.o

pddf_psu_driver_module-objs := \
    i2c/modules/psu/driver/pddf_psu_driver.o \
    i2c/modules/psu/driver/pddf_psu_api.o

pddf_xcvr_driver_module-objs := \
    i2c/modules/xcvr/driver/pddf_xcvr_driver.o \
    i2c/modules/xcvr/driver/pddf_xcvr_api.o

#customer driver
obj-m += customer/modules/pddf_custom_fpga_algo.o \
         customer/modules/pddf_custom_fpga_extend.o \
         customer/modules/pddf_custom_wdt.o \
         customer/modules/pddf_custom_lpc_basecpld.o \
         customer/modules/i2c-imc.o

obj-m += pddf_custom_led_module.o \
         pddf_custom_psu_driver_module.o \
         pddf_custom_xcvr_driver_module.o

pddf_custom_led_module-objs := \
    customer/modules/led_driver/pddf_custom_led_module.o

pddf_custom_psu_driver_module-objs := \
    customer/modules/psu_driver/pddf_psu_api.o \
    customer/modules/psu_driver/pddf_psu_driver.o

pddf_custom_xcvr_driver_module-objs := \
    customer/modules/xcvr_driver/pddf_xcvr_api.o \
    customer/modules/xcvr_driver/pddf_xcvr_driver.o

ccflags-y += -I$(M)/i2c/modules/include -DPDDF_ONIE_BUILD


#build modules
all:
	$(MAKE) -C $(KERNEL_DIR) M=$(PWD) modules

clean:
	$(MAKE) -C $(KERNEL_DIR) M=$(PWD) clean
