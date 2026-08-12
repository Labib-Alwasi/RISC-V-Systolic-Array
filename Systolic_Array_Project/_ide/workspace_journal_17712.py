# 2026-08-01T13:20:24.893740400
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

platform = client.get_component(name="platform")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../MM_Project_AXI/EMIO_enabled.xsa")

status = platform.build()

comp = client.get_component(name="app_component")
status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

domain = platform.get_domain(name="standalone_microblaze_riscv_0")

status = domain.regenerate()

status = platform.build()

status = comp.clean()

status = platform.build()

comp.build()

status = domain.set_config(option = "os", param = "standalone_stdin", value = "axi_uartlite_0")

status = domain.set_config(option = "os", param = "standalone_stdout", value = "axi_uartlite_0")

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="app_component")

client.delete_component(name="componentName")

comp = client.create_app_component(name="app_component",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0")

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = domain.set_config(option = "os", param = "standalone_stdin", value = "mdm_riscv_0")

status = domain.set_config(option = "os", param = "standalone_stdout", value = "mdm_riscv_0")

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

status = domain.regenerate()

status = domain.regenerate()

status = platform.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

