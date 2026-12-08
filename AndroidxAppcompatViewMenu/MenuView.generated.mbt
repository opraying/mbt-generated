///|
/// java: androidx.appcompat.view.menu.MenuView
/// shell: name only
pub struct MenuView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuView with fn from_jobject(obj) {
  MenuView(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuView with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuView")
}

///|
pub impl Eq for MenuView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuView with Eq::{equal, not_equal}

///|
pub extend MenuView with Hash::{hash_combine, hash}

///|
pub extend MenuView with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuView with fn to_repr(self) {
  @debug.Repr::opaque_("MenuView", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuView with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuView {
  fn as_menu_view(Self) -> MenuView
}

///|
pub impl IsMenuView for MenuView with fn as_menu_view(self) {
  self
}

///|
pub extend MenuView with IsMenuView::{as_menu_view}
