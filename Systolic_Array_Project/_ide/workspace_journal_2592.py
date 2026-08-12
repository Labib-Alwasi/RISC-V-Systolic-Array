# 2026-08-09T18:03:16.796619400
import vitis

client = vitis.create_client()
client.set_workspace(path="Systolic_Array_Project")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.get_component(name="Application_Systolic_Array")
comp.build()

status = platform.build()

comp.build()

vitis.dispose()

