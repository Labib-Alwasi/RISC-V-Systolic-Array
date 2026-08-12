# 2026-08-05T02:49:39.516470300
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

client.delete_component(name="platform")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../../MM_Project_AXI/Systolic_Array_final.xsa",os = "standalone",cpu = "microblaze_riscv_0",domain_name = "standalone_microblaze_riscv_0",compiler = "gcc")

client.delete_component(name="app_component")

client.delete_component(name="componentName")

comp = client.create_app_component(name="Application_Systolic_Array",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0")

platform = client.get_component(name="platform")
status = platform.build()

status = platform.build()

comp = client.get_component(name="Application_Systolic_Array")
comp.build()

status = platform.build()

domain = platform.get_domain(name="standalone_microblaze_riscv_0")

status = domain.set_config(option = "os", param = "standalone_stdin", value = "mdm_riscv_0")

status = domain.set_config(option = "os", param = "standalone_stdout", value = "mdm_riscv_0")

status = domain.regenerate()

status = platform.build()

status = platform.build()

comp.build()

status = comp.clean()

status = comp.clean()

status = platform.build()

comp.build()

