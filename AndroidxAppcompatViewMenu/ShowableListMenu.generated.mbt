///|
/// java: androidx.appcompat.view.menu.ShowableListMenu
/// shell: name only
pub struct ShowableListMenu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShowableListMenu with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShowableListMenu with fn from_jobject(obj) {
  ShowableListMenu(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShowableListMenu with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/ShowableListMenu")
}

///|
pub impl Eq for ShowableListMenu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShowableListMenu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShowableListMenu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShowableListMenu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShowableListMenu with Eq::{equal, not_equal}

///|
pub extend ShowableListMenu with Hash::{hash_combine, hash}

///|
pub extend ShowableListMenu with Show::{output, to_string}

///|
pub impl @debug.Debug for ShowableListMenu with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShowableListMenu",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShowableListMenu with @debug.Debug::{to_repr}

///|
pub(open) trait IsShowableListMenu {
  fn as_showable_list_menu(Self) -> ShowableListMenu
}

///|
pub impl IsShowableListMenu for ShowableListMenu with fn as_showable_list_menu(
  self,
) {
  self
}

///|
pub extend ShowableListMenu with IsShowableListMenu::{as_showable_list_menu}
