/// A class for defining layout directions.
/// Docs: <https://developer.android.com/reference/android/util/LayoutDirection>
/// java: android.util.LayoutDirection
pub struct LayoutDirection(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LayoutDirection with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LayoutDirection with from_jobject(obj) {
  LayoutDirection(obj)
}

pub impl @JniRuntime.JavaObject for LayoutDirection with static_class_name() {
  Some(b"android/util/LayoutDirection")
}

pub impl Eq for LayoutDirection with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LayoutDirection with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LayoutDirection with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LayoutDirection with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LayoutDirection with Eq::{equal, not_equal}

pub extend LayoutDirection with Hash::{hash_combine, hash}

pub extend LayoutDirection with Show::{output, to_string}

pub impl @debug.Debug for LayoutDirection with to_repr(self) {
  @debug.Repr::opaque_("LayoutDirection", @debug.Repr::literal(self.0.to_string()))
}

pub extend LayoutDirection with @debug.Debug::{to_repr}

pub(open) trait IsLayoutDirection {
  as_layout_direction(Self) -> LayoutDirection
}

pub impl IsLayoutDirection for LayoutDirection with as_layout_direction(self) {
  self
}

pub extend LayoutDirection with IsLayoutDirection::{as_layout_direction}

pub impl @JavaLang.IsObject for LayoutDirection with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LayoutDirection with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/util/LayoutDirection#INHERIT>
pub const LayoutDirection_INHERIT : Int = 2

/// Docs: <https://developer.android.com/reference/android/util/LayoutDirection#LOCALE>
pub const LayoutDirection_LOCALE : Int = 3

/// Docs: <https://developer.android.com/reference/android/util/LayoutDirection#LTR>
pub const LayoutDirection_LTR : Int = 0

/// Docs: <https://developer.android.com/reference/android/util/LayoutDirection#RTL>
pub const LayoutDirection_RTL : Int = 1

pub fn[T : @JniRuntime.JavaObject] LayoutDirection::cast(obj : T) -> LayoutDirection? {
  @JniRuntime.cast(obj.as_jobject())
}

