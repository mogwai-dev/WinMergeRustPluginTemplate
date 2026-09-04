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

1. Generate a unique COM identity immediately after creating a repository from
   this template:

```powershell
.\tools\New-PluginIdentity.ps1
```

This replaces the interface IID, type-library LIBID, and coclass CLSID in
`WinMergePlugin.idl`. Commit the result: these identifiers must remain stable
for the lifetime of that plugin. Rust GUID constants are generated from the IDL
at build time, so there is no second copy to update manually.

The CLSID and LIBID must be unique for every derived plugin. An IID may be
shared only when multiple plugins intentionally implement one separately owned,
versioned interface contract. This template owns its interface in the plugin
IDL, so the identity script generates a new IID by default.

2. Update plugin metadata methods in src/lib.rs:
   - wm_get_plugin_event
   - wm_get_plugin_description
   - wm_get_plugin_file_filters
   - wm_get_plugin_is_automatic
   - wm_get_plugin_extended_properties

3. Implement testable transformation logic in `src/plugin.rs`. Keep
   `wm_unpack_file` and `wm_pack_file` as thin COM/file-I/O adapters.

4. Update the package name, description, DLL names, and release artifact names
   in `Cargo.toml` and `.github/workflows/build-x64.yml`.

## Release automation

Push a tag starting with v, for example:

```powershell
git tag v0.1.0
git push origin v0.1.0
```

Workflow will publish DLL and zip as GitHub release assets.
