///|
/// Docs: <https://developer.android.com/reference/android/R.dimen>
/// java: android.R$dimen
pub struct R_dimen(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_dimen with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_dimen with fn from_jobject(obj) {
  R_dimen(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_dimen with fn static_class_name() {
  Some(b"android/R$dimen")
}

///|
pub impl Eq for R_dimen with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_dimen with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_dimen with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_dimen with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_dimen with Eq::{equal, not_equal}

///|
pub extend R_dimen with Hash::{hash_combine, hash}

///|
pub extend R_dimen with Show::{output, to_string}

///|
pub impl @debug.Debug for R_dimen with fn to_repr(self) {
  @debug.Repr::opaque_("R_dimen", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_dimen with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_dimen {
  fn as_r_dimen(Self) -> R_dimen
}

///|
pub impl IsR_dimen for R_dimen with fn as_r_dimen(self) {
  self
}

///|
pub extend R_dimen with IsR_dimen::{as_r_dimen}

///|
pub impl @JavaLang.IsObject for R_dimen with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_dimen with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#app_icon_size>
pub const R_dimen_app_icon_size : Int32 = 17104896

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#dialog_min_width_major>
pub const R_dimen_dialog_min_width_major : Int32 = 17104899

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#dialog_min_width_minor>
pub const R_dimen_dialog_min_width_minor : Int32 = 17104900

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#notification_large_icon_height>
pub const R_dimen_notification_large_icon_height : Int32 = 17104902

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#notification_large_icon_width>
pub const R_dimen_notification_large_icon_width : Int32 = 17104901

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#system_app_widget_background_radius>
pub const R_dimen_system_app_widget_background_radius : Int32 = 17104904

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#system_app_widget_inner_radius>
pub const R_dimen_system_app_widget_inner_radius : Int32 = 17104905

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#thumbnail_height>
pub const R_dimen_thumbnail_height : Int32 = 17104897

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#thumbnail_width>
pub const R_dimen_thumbnail_width : Int32 = 17104898

///|
let m_r_dimen__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$dimen", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.dimen#dimen()>
pub fn R_dimen::new() -> R_dimen {
  let made = m_r_dimen__new.invoke_new_0()
  match made {
    Some(obj) => R_dimen::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_dimen::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_dimen::cast(obj : T) -> R_dimen? {
  @JniRuntime.cast(obj.as_jobject())
}
