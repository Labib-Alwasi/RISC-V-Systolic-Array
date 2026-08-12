# 2026-08-04T20:55:07.444412500
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

platform = client.get_component(name="platform")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../MM_Project_AXI/Output_Fixed_array.xsa")

client.delete_component(name="platform")

client.delete_component(name="componentName")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../../MM_Project_AXI/Output_Fixed_array.xsa",os = "standalone",cpu = "microblaze_riscv_0",domain_name = "standalone_microblaze_riscv_0",compiler = "gcc")

status = platform.build()

client.delete_component(name="app_component")

client.delete_component(name="componentName")

comp = client.create_app_component(name="app_component",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0")

status = platform.build()

comp = client.get_component(name="app_component")
comp.build()

vitis.dispose()

