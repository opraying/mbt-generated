///|
/// java: androidx.appcompat.view.menu.MenuBuilder$Callback
/// shell: name only
pub struct MenuBuilder_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuBuilder_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuBuilder_Callback with fn from_jobject(
  obj,
) {
  MenuBuilder_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuBuilder_Callback with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuBuilder$Callback")
}

///|
pub impl Eq for MenuBuilder_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuBuilder_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuBuilder_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuBuilder_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuBuilder_Callback with Eq::{equal, not_equal}

///|
pub extend MenuBuilder_Callback with Hash::{hash_combine, hash}

///|
pub extend MenuBuilder_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuBuilder_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuBuilder_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuBuilder_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuBuilder_Callback {
  fn as_menu_builder_callback(Self) -> MenuBuilder_Callback
}

///|
pub impl IsMenuBuilder_Callback for MenuBuilder_Callback with fn as_menu_builder_callback(
  self,
) {
  self
}

///|
pub extend MenuBuilder_Callback with IsMenuBuilder_Callback::{
  as_menu_builder_callback,
}
