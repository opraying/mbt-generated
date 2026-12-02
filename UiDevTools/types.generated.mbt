// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiDevTools. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiDevTools`.
#external
pub type Change

///|
/// Read the `kind` field of `Change`.
///
/// - **Upstream**: `@effect/ui-devtools/Inspector.Change.kind`
/// - **TS Signature**: `kind: "added" | "changed" | "removed" | "unknown"`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/devtools/src/Inspector.ts#Change
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/devtools/src/Inspector.ts#L133
pub fn Change::kind(self : Change) -> String {
  ffi_get_change_kind(self)
}

///|
/// Read the `before` field of `Change`.
///
/// - **Upstream**: `@effect/ui-devtools/Inspector.Change.before`
/// - **TS Signature**: `before?: Json | undefined`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/devtools/src/Inspector.ts#Change
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/devtools/src/Inspector.ts#L291
pub fn Change::before(self : Change) -> UiDevToolsJson? {
  let _jo0 = ffi_get_change_before(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `after` field of `Change`.
///
/// - **Upstream**: `@effect/ui-devtools/Inspector.Change.after`
/// - **TS Signature**: `after?: Json | undefined`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/devtools/src/Inspector.ts#Change
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/devtools/src/Inspector.ts#L292
pub fn Change::after(self : Change) -> UiDevToolsJson? {
  let _jo0 = ffi_get_change_after(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiDevTools`.
#external
pub type Inspector

///|
/// - **Extension**: Generated opaque handle for `UiDevTools`.
#external
pub type UiDevToolsJson
