# WinMergeRustPluginTemplate

Template project for building WinMerge FILE_PACK_UNPACK plugins in Rust.

This template is configured for x64 Windows and includes:

- COM exports required by WinMerge plugin loader
- WinMerge plugin interface IDL
- Build script that generates type library resource with MIDL
- GitHub Actions workflow for x64 build and release assets

## Quick start

1. Build:

```powershell
cargo build --release --target x86_64-pc-windows-msvc
```

2. Output DLL:

- target/x86_64-pc-windows-msvc/release/winmerge_rust_plugin_template.dll

3. Copy DLL to WinMerge MergePlugins folder and run manually from plugin menu.

## Customize for your plugin

1. Replace GUIDs in WinMergePlugin.idl:
   - Interface UUID
   - Type library UUID
   - Coclass UUID

2. Keep GUID constants in src/lib.rs in sync:
   - IID_IWINMERGESCRIPT
   - CLSID_WINMERGESCRIPT

3. Update plugin metadata methods in src/lib.rs:
   - wm_get_plugin_event
   - wm_get_plugin_description
   - wm_get_plugin_file_filters
   - wm_get_plugin_is_automatic
   - wm_get_plugin_extended_properties

4. Implement your logic in:
   - wm_unpack_file
   - wm_pack_file (optional)

## Release automation

Push a tag starting with v, for example:

```powershell
git tag v0.1.0
git push origin v0.1.0
```

Workflow will publish DLL and zip as GitHub release assets.
