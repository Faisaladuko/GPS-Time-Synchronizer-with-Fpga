# 2025-12-13T21:41:35.944681800
import vitis

client = vitis.create_client()
client.set_workspace(path="synchron")

comp = client.create_app_component(name="sync_main",platform = "$COMPONENT_LOCATION/../sync/export/sync/sync.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="sync")
status = platform.build()

comp = client.get_component(name="sync_main")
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

client.delete_component(name="sync_main")

client.delete_component(name="componentName")

client.delete_component(name="sync")

client.delete_component(name="sync")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synk",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="sync",platform = "$COMPONENT_LOCATION/../synk/export/synk/synk.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="synk")
status = platform.build()

comp = client.get_component(name="sync")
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

client.delete_component(name="sync")

client.delete_component(name="synk")

client.delete_component(name="componentName")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "sync",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="synk",platform = "$COMPONENT_LOCATION/../sync/export/sync/sync.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="sync")
status = platform.build()

comp = client.get_component(name="synk")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="synk")

client.delete_component(name="sync")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synk",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="synkk",platform = "$COMPONENT_LOCATION/../synk/export/synk/synk.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="synk")
status = platform.build()

comp = client.get_component(name="synkk")
comp.build()

status = platform.build()

comp.build()

client.delete_component(name="synkk")

client.delete_component(name="synk")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synn",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="main",platform = "$COMPONENT_LOCATION/../synn/export/synn/synn.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="synn")
status = platform.build()

comp = client.get_component(name="main")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="main")

client.delete_component(name="componentName")

client.delete_component(name="synn")

client.delete_component(name="componentName")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synn",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="main",platform = "$COMPONENT_LOCATION/../synn/export/synn/synn.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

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

vitis.dispose()

