# 2025-12-15T11:09:25.725414300
import vitis

client = vitis.create_client()
client.set_workspace(path="synchron")

platform = client.get_component(name="synn")
status = platform.build()

comp = client.get_component(name="main")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="synn")

client.delete_component(name="synn")

client.delete_component(name="main")

client.delete_component(name="componentName")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synk",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="synnk",platform = "$COMPONENT_LOCATION/../synk/export/synk/synk.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="synk")
status = platform.build()

comp = client.get_component(name="synnk")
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

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

