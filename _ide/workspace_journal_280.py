# 2025-12-12T17:59:58.220592900
import vitis

client = vitis.create_client()
client.set_workspace(path="synchron")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.get_component(name="main_syc")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

