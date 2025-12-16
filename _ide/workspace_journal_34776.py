# 2025-12-15T01:28:34.443979800
import vitis

client = vitis.create_client()
client.set_workspace(path="synchron")

platform = client.get_component(name="synn")
status = platform.build()

comp = client.get_component(name="main")
comp.build()

vitis.dispose()

