///|
/// java: androidx.appcompat.view.menu.MenuItemImpl
/// shell: name only
pub struct MenuItemImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuItemImpl with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuItemImpl with fn from_jobject(obj) {
  MenuItemImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuItemImpl with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuItemImpl")
}

///|
pub impl Eq for MenuItemImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuItemImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuItemImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuItemImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuItemImpl with Eq::{equal, not_equal}

///|
pub extend MenuItemImpl with Hash::{hash_combine, hash}

///|
pub extend MenuItemImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuItemImpl with fn to_repr(self) {
  @debug.Repr::opaque_("MenuItemImpl", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuItemImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuItemImpl {
  fn as_menu_item_impl(Self) -> MenuItemImpl
}

///|
pub impl IsMenuItemImpl for MenuItemImpl with fn as_menu_item_impl(self) {
  self
}

///|
pub extend MenuItemImpl with IsMenuItemImpl::{as_menu_item_impl}
