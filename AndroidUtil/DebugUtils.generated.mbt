///|
/// Various utilities for debugging and logging.
/// Docs: <https://developer.android.com/reference/android/util/DebugUtils>
/// java: android.util.DebugUtils
pub struct DebugUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DebugUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DebugUtils with fn from_jobject(obj) {
  DebugUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for DebugUtils with fn static_class_name() {
  Some(b"android/util/DebugUtils")
}

///|
pub impl Eq for DebugUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DebugUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DebugUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DebugUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DebugUtils with Eq::{equal, not_equal}

///|
pub extend DebugUtils with Hash::{hash_combine, hash}

///|
pub extend DebugUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for DebugUtils with fn to_repr(self) {
  @debug.Repr::opaque_("DebugUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DebugUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsDebugUtils {
  fn as_debug_utils(Self) -> DebugUtils
}

///|
pub impl IsDebugUtils for DebugUtils with fn as_debug_utils(self) {
  self
}

///|
pub extend DebugUtils with IsDebugUtils::{as_debug_utils}

///|
pub impl @JavaLang.IsObject for DebugUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DebugUtils with @JavaLang.IsObject::{as_object}

///|
let m_debug_utils__is_object_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/DebugUtils", b"isObjectSelected", b"(Ljava/lang/Object;)Z", true,
)

///|
/// Filters objects against the ANDROID_OBJECT_FILTER environment variable.
/// Docs: <https://developer.android.com/reference/android/util/DebugUtils#isObjectSelected(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DebugUtils::is_object_selected(
  object : T,
) -> Bool {
  let value = m_debug_utils__is_object_selected.invoke_static_bool_obj(
    object.as_object().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DebugUtils::cast(obj : T) -> DebugUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
