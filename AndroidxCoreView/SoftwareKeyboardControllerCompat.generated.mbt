///|
/// Provide controls for showing and hiding the IME.
/// Docs: <https://developer.android.com/reference/androidx/core/view/SoftwareKeyboardControllerCompat>
/// java: androidx.core.view.SoftwareKeyboardControllerCompat
pub struct SoftwareKeyboardControllerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SoftwareKeyboardControllerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SoftwareKeyboardControllerCompat with fn from_jobject(
  obj,
) {
  SoftwareKeyboardControllerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SoftwareKeyboardControllerCompat with fn static_class_name() {
  Some(b"androidx/core/view/SoftwareKeyboardControllerCompat")
}

///|
pub impl Eq for SoftwareKeyboardControllerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SoftwareKeyboardControllerCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SoftwareKeyboardControllerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SoftwareKeyboardControllerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SoftwareKeyboardControllerCompat with Eq::{equal, not_equal}

///|
pub extend SoftwareKeyboardControllerCompat with Hash::{hash_combine, hash}

///|
pub extend SoftwareKeyboardControllerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for SoftwareKeyboardControllerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SoftwareKeyboardControllerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SoftwareKeyboardControllerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSoftwareKeyboardControllerCompat {
  fn as_software_keyboard_controller_compat(Self) -> SoftwareKeyboardControllerCompat
}

///|
pub impl IsSoftwareKeyboardControllerCompat for SoftwareKeyboardControllerCompat with fn as_software_keyboard_controller_compat(
  self,
) {
  self
}

///|
pub extend SoftwareKeyboardControllerCompat with IsSoftwareKeyboardControllerCompat::{
  as_software_keyboard_controller_compat,
}

///|
pub impl @JavaLang.IsObject for SoftwareKeyboardControllerCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SoftwareKeyboardControllerCompat with @JavaLang.IsObject::{as_object}

///|
let m_software_keyboard_controller_compat__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/SoftwareKeyboardControllerCompat", b"hide", b"()V", false,
)

///|
/// Hide the software keyboard.
/// Docs: <https://developer.android.com/reference/androidx/core/view/SoftwareKeyboardControllerCompat#hide()>
pub fn SoftwareKeyboardControllerCompat::hide(
  self : SoftwareKeyboardControllerCompat,
) -> Unit {
  m_software_keyboard_controller_compat__hide.invoke_void_0(self.0)
}

///|
let m_software_keyboard_controller_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/SoftwareKeyboardControllerCompat", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/SoftwareKeyboardControllerCompat#SoftwareKeyboardControllerCompat(android.view.View)>
pub fn[T : @AndroidView.IsView] SoftwareKeyboardControllerCompat::new(
  view : T,
) -> SoftwareKeyboardControllerCompat {
  let made = m_software_keyboard_controller_compat__new.invoke_new_obj(
    view.as_view().as_jobject(),
  )
  match made {
    Some(obj) => SoftwareKeyboardControllerCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SoftwareKeyboardControllerCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_software_keyboard_controller_compat__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/SoftwareKeyboardControllerCompat", b"show", b"()V", false,
)

///|
/// Request that the system show a software keyboard.
/// Docs: <https://developer.android.com/reference/androidx/core/view/SoftwareKeyboardControllerCompat#show()>
pub fn SoftwareKeyboardControllerCompat::show(
  self : SoftwareKeyboardControllerCompat,
) -> Unit {
  m_software_keyboard_controller_compat__show.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SoftwareKeyboardControllerCompat::cast(
  obj : T,
) -> SoftwareKeyboardControllerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
