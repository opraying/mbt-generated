///|
/// java: androidx.appcompat.view.menu.MenuPresenter$Callback
/// shell: name only
pub struct MenuPresenter_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuPresenter_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuPresenter_Callback with fn from_jobject(
  obj,
) {
  MenuPresenter_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuPresenter_Callback with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuPresenter$Callback")
}

///|
pub impl Eq for MenuPresenter_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuPresenter_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuPresenter_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuPresenter_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuPresenter_Callback with Eq::{equal, not_equal}

///|
pub extend MenuPresenter_Callback with Hash::{hash_combine, hash}

///|
pub extend MenuPresenter_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuPresenter_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuPresenter_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuPresenter_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuPresenter_Callback {
  fn as_menu_presenter_callback(Self) -> MenuPresenter_Callback
}

///|
pub impl IsMenuPresenter_Callback for MenuPresenter_Callback with fn as_menu_presenter_callback(
  self,
) {
  self
}

///|
pub extend MenuPresenter_Callback with IsMenuPresenter_Callback::{
  as_menu_presenter_callback,
}
