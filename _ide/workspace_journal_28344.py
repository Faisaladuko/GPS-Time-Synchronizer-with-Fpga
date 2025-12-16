# 2025-12-12T21:27:11.162555700
import vitis

client = vitis.create_client()
client.set_workspace(path="synchron")

comp = client.create_app_component(name="synchron_2",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_microblaze_0")

client.delete_component(name="synchron_2")

client.delete_component(name="componentName")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synchron_2",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="main",platform = "$COMPONENT_LOCATION/../synchron_2/export/synchron_2/synchron_2.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="synchron_2")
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

client.delete_component(name="synchron_2")

client.delete_component(name="main")

client.delete_component(name="componentName")

client.delete_component(name="main_syc")

client.delete_component(name="platform")

client.delete_component(name="componentName")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synk",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="synkk",platform = "$COMPONENT_LOCATION/../synk/export/synk/synk.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="synk")
status = platform.build()

comp = client.get_component(name="synkk")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="synkk")

client.delete_component(name="componentName")

client.delete_component(name="synk")

client.delete_component(name="componentName")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synkk",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="synk",platform = "$COMPONENT_LOCATION/../synkk/export/synkk/synkk.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="synkk")
status = platform.build()

comp = client.get_component(name="synk")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="synkk")

client.delete_component(name="synk")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "synk",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="synkk",platform = "$COMPONENT_LOCATION/../synk/export/synk/synk.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

platform = client.get_component(name="synk")
status = platform.build()

comp = client.get_component(name="synkk")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="synkk")

client.delete_component(name="synk")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "syy",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="syyy",platform = "$COMPONENT_LOCATION/../syy/export/syy/syy.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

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

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

client.delete_component(name="syyy")

client.delete_component(name="componentName")

client.delete_component(name="syy")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "syy",hw_design = "$COMPONENT_LOCATION/../board_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

comp = client.create_app_component(name="syyy",platform = "$COMPONENT_LOCATION/../syy/export/syy/syy.xpfm",domain = "standalone_microblaze_0",template = "hello_world")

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

vitis.dispose()

platform = client.get_component(name="syy")
status = platform.build()

status = platform.build()

comp = client.get_component(name="syyy")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

