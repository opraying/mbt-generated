///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/RepeatOnLifecycleKt>
/// java: androidx.lifecycle.RepeatOnLifecycleKt
pub struct RepeatOnLifecycleKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RepeatOnLifecycleKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RepeatOnLifecycleKt with fn from_jobject(
  obj,
) {
  RepeatOnLifecycleKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for RepeatOnLifecycleKt with fn static_class_name() {
  Some(b"androidx/lifecycle/RepeatOnLifecycleKt")
}

///|
pub impl Eq for RepeatOnLifecycleKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RepeatOnLifecycleKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RepeatOnLifecycleKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RepeatOnLifecycleKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RepeatOnLifecycleKt with Eq::{equal, not_equal}

///|
pub extend RepeatOnLifecycleKt with Hash::{hash_combine, hash}

///|
pub extend RepeatOnLifecycleKt with Show::{output, to_string}

///|
pub impl @debug.Debug for RepeatOnLifecycleKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RepeatOnLifecycleKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RepeatOnLifecycleKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsRepeatOnLifecycleKt {
  fn as_repeat_on_lifecycle_kt(Self) -> RepeatOnLifecycleKt
}

///|
pub impl IsRepeatOnLifecycleKt for RepeatOnLifecycleKt with fn as_repeat_on_lifecycle_kt(
  self,
) {
  self
}

///|
pub extend RepeatOnLifecycleKt with IsRepeatOnLifecycleKt::{
  as_repeat_on_lifecycle_kt,
}

///|
pub impl @JavaLang.IsObject for RepeatOnLifecycleKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RepeatOnLifecycleKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] RepeatOnLifecycleKt::cast(
  obj : T,
) -> RepeatOnLifecycleKt? {
  @JniRuntime.cast(obj.as_jobject())
}
