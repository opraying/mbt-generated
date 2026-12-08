///|
/// java: androidx.appcompat.view.menu.SubMenuBuilder
/// shell: name only
pub struct SubMenuBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SubMenuBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SubMenuBuilder with fn from_jobject(obj) {
  SubMenuBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SubMenuBuilder with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/SubMenuBuilder")
}

///|
pub impl Eq for SubMenuBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SubMenuBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SubMenuBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SubMenuBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SubMenuBuilder with Eq::{equal, not_equal}

///|
pub extend SubMenuBuilder with Hash::{hash_combine, hash}

///|
pub extend SubMenuBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for SubMenuBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SubMenuBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SubMenuBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSubMenuBuilder {
  fn as_sub_menu_builder(Self) -> SubMenuBuilder
}

///|
pub impl IsSubMenuBuilder for SubMenuBuilder with fn as_sub_menu_builder(self) {
  self
}

///|
pub extend SubMenuBuilder with IsSubMenuBuilder::{as_sub_menu_builder}

///|
pub impl IsMenuBuilder for SubMenuBuilder with fn as_menu_builder(self) {
  MenuBuilder::from_jobject(self.0)
}

///|
pub extend SubMenuBuilder with IsMenuBuilder::{as_menu_builder}
