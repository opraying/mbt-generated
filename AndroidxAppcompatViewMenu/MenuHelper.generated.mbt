///|
/// java: androidx.appcompat.view.menu.MenuHelper
/// shell: name only
pub struct MenuHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuHelper with fn from_jobject(obj) {
  MenuHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuHelper with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuHelper")
}

///|
pub impl Eq for MenuHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuHelper with Eq::{equal, not_equal}

///|
pub extend MenuHelper with Hash::{hash_combine, hash}

///|
pub extend MenuHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuHelper with fn to_repr(self) {
  @debug.Repr::opaque_("MenuHelper", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuHelper {
  fn as_menu_helper(Self) -> MenuHelper
}

///|
pub impl IsMenuHelper for MenuHelper with fn as_menu_helper(self) {
  self
}

///|
pub extend MenuHelper with IsMenuHelper::{as_menu_helper}
