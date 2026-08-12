# 2026-08-02T21:14:30.955878800
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.get_component(name="app_component")
comp.build()

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

vitis.dispose()

