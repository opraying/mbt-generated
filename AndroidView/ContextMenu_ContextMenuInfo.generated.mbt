///|
/// Additional information regarding the creation of the context menu.
/// Docs: <https://developer.android.com/reference/android/view/ContextMenu.ContextMenuInfo>
/// java: android.view.ContextMenu$ContextMenuInfo
pub struct ContextMenu_ContextMenuInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContextMenu_ContextMenuInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContextMenu_ContextMenuInfo with fn from_jobject(
  obj,
) {
  ContextMenu_ContextMenuInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContextMenu_ContextMenuInfo with fn static_class_name() {
  Some(b"android/view/ContextMenu$ContextMenuInfo")
}

///|
pub impl Eq for ContextMenu_ContextMenuInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContextMenu_ContextMenuInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContextMenu_ContextMenuInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContextMenu_ContextMenuInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContextMenu_ContextMenuInfo with Eq::{equal, not_equal}

///|
pub extend ContextMenu_ContextMenuInfo with Hash::{hash_combine, hash}

///|
pub extend ContextMenu_ContextMenuInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ContextMenu_ContextMenuInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContextMenu_ContextMenuInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContextMenu_ContextMenuInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsContextMenu_ContextMenuInfo {
  fn as_context_menu_context_menu_info(Self) -> ContextMenu_ContextMenuInfo
}

///|
pub impl IsContextMenu_ContextMenuInfo for ContextMenu_ContextMenuInfo with fn as_context_menu_context_menu_info(
  self,
) {
  self
}

///|
pub extend ContextMenu_ContextMenuInfo with IsContextMenu_ContextMenuInfo::{
  as_context_menu_context_menu_info,
}

///|
pub impl @JavaLang.IsObject for ContextMenu_ContextMenuInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContextMenu_ContextMenuInfo with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ContextMenu_ContextMenuInfo::cast(
  obj : T,
) -> ContextMenu_ContextMenuInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
