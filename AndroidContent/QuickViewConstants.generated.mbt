///|
/// Constants for `Intent#ACTION_QUICK_VIEW`.
/// Docs: <https://developer.android.com/reference/android/content/QuickViewConstants>
/// java: android.content.QuickViewConstants
pub struct QuickViewConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for QuickViewConstants with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for QuickViewConstants with fn from_jobject(obj) {
  QuickViewConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for QuickViewConstants with fn static_class_name() {
  Some(b"android/content/QuickViewConstants")
}

///|
pub impl Eq for QuickViewConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for QuickViewConstants with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for QuickViewConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend QuickViewConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend QuickViewConstants with Eq::{equal, not_equal}

///|
pub extend QuickViewConstants with Hash::{hash_combine, hash}

///|
pub extend QuickViewConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for QuickViewConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "QuickViewConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend QuickViewConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsQuickViewConstants {
  fn as_quick_view_constants(Self) -> QuickViewConstants
}

///|
pub impl IsQuickViewConstants for QuickViewConstants with fn as_quick_view_constants(
  self,
) {
  self
}

///|
pub extend QuickViewConstants with IsQuickViewConstants::{
  as_quick_view_constants,
}

///|
pub impl @JavaLang.IsObject for QuickViewConstants with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend QuickViewConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/QuickViewConstants#FEATURE_DELETE>
pub const QuickViewConstants_FEATURE_DELETE : String = "android:delete"

///|
/// Docs: <https://developer.android.com/reference/android/content/QuickViewConstants#FEATURE_DOWNLOAD>
pub const QuickViewConstants_FEATURE_DOWNLOAD : String = "android:download"

///|
/// Docs: <https://developer.android.com/reference/android/content/QuickViewConstants#FEATURE_EDIT>
pub const QuickViewConstants_FEATURE_EDIT : String = "android:edit"

///|
/// Docs: <https://developer.android.com/reference/android/content/QuickViewConstants#FEATURE_PRINT>
pub const QuickViewConstants_FEATURE_PRINT : String = "android:print"

///|
/// Docs: <https://developer.android.com/reference/android/content/QuickViewConstants#FEATURE_SEND>
pub const QuickViewConstants_FEATURE_SEND : String = "android:send"

///|
/// Docs: <https://developer.android.com/reference/android/content/QuickViewConstants#FEATURE_VIEW>
pub const QuickViewConstants_FEATURE_VIEW : String = "android:view"

///|
pub fn[T : @JniRuntime.JavaObject] QuickViewConstants::cast(
  obj : T,
) -> QuickViewConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
