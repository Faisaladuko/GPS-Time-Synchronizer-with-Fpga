# 2025-12-13T18:33:18.888588200
import vitis

client = vitis.create_client()
client.set_workspace(path="synchron")

platform = client.get_component(name="syy")
status = platform.build()

comp = client.get_component(name="syyy")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="syyy")

client.delete_component(name="componentName")

client.delete_component(name="syy")

client.delete_component(name="componentName")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "sync",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

vitis.dispose()

