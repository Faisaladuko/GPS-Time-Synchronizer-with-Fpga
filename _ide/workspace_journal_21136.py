# 2025-12-11T18:34:23.680031800
import vitis

client = vitis.create_client()
client.set_workspace(path="synchron")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../board_wrapper_1.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0",generate_dtb = False,advanced_options = advanced_options,compiler = "gcc")

vitis.dispose()

