///|
/// java: androidx.appcompat.view.menu.MenuPresenter
/// shell: name only
pub struct MenuPresenter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuPresenter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuPresenter with fn from_jobject(obj) {
  MenuPresenter(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuPresenter with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuPresenter")
}

///|
pub impl Eq for MenuPresenter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuPresenter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuPresenter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuPresenter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuPresenter with Eq::{equal, not_equal}

///|
pub extend MenuPresenter with Hash::{hash_combine, hash}

///|
pub extend MenuPresenter with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuPresenter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuPresenter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuPresenter with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuPresenter {
  fn as_menu_presenter(Self) -> MenuPresenter
}

///|
pub impl IsMenuPresenter for MenuPresenter with fn as_menu_presenter(self) {
  self
}

///|
pub extend MenuPresenter with IsMenuPresenter::{as_menu_presenter}
