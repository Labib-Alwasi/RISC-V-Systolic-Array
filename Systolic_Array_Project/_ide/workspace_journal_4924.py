# 2026-08-02T00:06:52.799151900
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

comp = client.get_component(name="app_component")
status = comp.clean()

platform = client.get_component(name="platform")
status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

