///|
/// java: androidx.appcompat.view.menu.MenuBuilder
/// shell: name only
pub struct MenuBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuBuilder with fn from_jobject(obj) {
  MenuBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuBuilder with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuBuilder")
}

///|
pub impl Eq for MenuBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuBuilder with Eq::{equal, not_equal}

///|
pub extend MenuBuilder with Hash::{hash_combine, hash}

///|
pub extend MenuBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuBuilder with fn to_repr(self) {
  @debug.Repr::opaque_("MenuBuilder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuBuilder {
  fn as_menu_builder(Self) -> MenuBuilder
}

///|
pub impl IsMenuBuilder for MenuBuilder with fn as_menu_builder(self) {
  self
}

///|
pub extend MenuBuilder with IsMenuBuilder::{as_menu_builder}
