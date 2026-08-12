# 2026-08-06T21:53:53.313021800
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

comp = client.create_app_component(name="app_component",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0")

client.delete_component(name="app_component")

client.delete_component(name="componentName")

comp = client.create_app_component(name="hello_world",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0",template = "hello_world")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.get_component(name="hello_world")
comp.build()

client.delete_component(name="hello_world")

status = platform.build()

comp = client.get_component(name="Pure_Software_Baseline")
comp.build()

status = comp.clean()

status = platform.build()

comp.build()

