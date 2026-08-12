# 2026-08-05T16:02:13.702970800
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

platform = client.get_component(name="platform")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../MM_Project_AXI/Systolic_Array_Final_Design.xsa")

domain = platform.get_domain(name="standalone_microblaze_riscv_0")

status = domain.regenerate()

status = platform.build()

client.delete_component(name="Application_Systolic_Array")

client.delete_component(name="componentName")

comp = client.create_app_component(name="Application_Systolic_Array",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0")

status = platform.build()

comp = client.get_component(name="Application_Systolic_Array")
comp.build()

