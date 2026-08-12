# 2026-07-31T21:30:04.680407700
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../../MM_Project_AXI/aaaaaa.xsa",os = "standalone",cpu = "microblaze_riscv_0",domain_name = "standalone_microblaze_riscv_0",compiler = "gcc")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.create_app_component(name="app_component",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0")

status = platform.build()

comp = client.get_component(name="app_component")
comp.build()

domain = platform.get_domain(name="standalone_microblaze_riscv_0")

status = domain.set_config(option = "os", param = "standalone_stdin", value = "mdm_riscv_0")

status = domain.set_config(option = "os", param = "standalone_stdout", value = "mdm_riscv_0")

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

