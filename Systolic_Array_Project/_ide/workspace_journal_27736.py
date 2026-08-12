# 2026-08-06T21:44:59.434699100
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

comp = client.create_app_component(name="Application_Software_Implementation",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0")

client.delete_component(name="Application_Software_Implementation")

comp = client.create_app_component(name="Pure_Software_Baseline",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_riscv_0")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.get_component(name="Pure_Software_Baseline")
comp.build()

vitis.dispose()

