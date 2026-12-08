///|
/// Docs: <https://developer.android.com/reference/android/R.menu>
/// java: android.R$menu
pub struct R_menu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_menu with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_menu with fn from_jobject(obj) {
  R_menu(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_menu with fn static_class_name() {
  Some(b"android/R$menu")
}

///|
pub impl Eq for R_menu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_menu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_menu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_menu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_menu with Eq::{equal, not_equal}

///|
pub extend R_menu with Hash::{hash_combine, hash}

///|
pub extend R_menu with Show::{output, to_string}

///|
pub impl @debug.Debug for R_menu with fn to_repr(self) {
  @debug.Repr::opaque_("R_menu", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_menu with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_menu {
  fn as_r_menu(Self) -> R_menu
}

///|
pub impl IsR_menu for R_menu with fn as_r_menu(self) {
  self
}

///|
pub extend R_menu with IsR_menu::{as_r_menu}

///|
pub impl @JavaLang.IsObject for R_menu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_menu with @JavaLang.IsObject::{as_object}

///|
let m_r_menu__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$menu", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.menu#menu()>
pub fn R_menu::new() -> R_menu {
  let made = m_r_menu__new.invoke_new_0()
  match made {
    Some(obj) => R_menu::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_menu::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_menu::cast(obj : T) -> R_menu? {
  @JniRuntime.cast(obj.as_jobject())
}
