///|
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporterKt>
/// java: androidx.activity.FullyDrawnReporterKt
pub struct FullyDrawnReporterKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporterKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporterKt with fn from_jobject(
  obj,
) {
  FullyDrawnReporterKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporterKt with fn static_class_name() {
  Some(b"androidx/activity/FullyDrawnReporterKt")
}

///|
pub impl Eq for FullyDrawnReporterKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FullyDrawnReporterKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FullyDrawnReporterKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FullyDrawnReporterKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FullyDrawnReporterKt with Eq::{equal, not_equal}

///|
pub extend FullyDrawnReporterKt with Hash::{hash_combine, hash}

///|
pub extend FullyDrawnReporterKt with Show::{output, to_string}

///|
pub impl @debug.Debug for FullyDrawnReporterKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FullyDrawnReporterKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FullyDrawnReporterKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsFullyDrawnReporterKt {
  fn as_fully_drawn_reporter_kt(Self) -> FullyDrawnReporterKt
}

///|
pub impl IsFullyDrawnReporterKt for FullyDrawnReporterKt with fn as_fully_drawn_reporter_kt(
  self,
) {
  self
}

///|
pub extend FullyDrawnReporterKt with IsFullyDrawnReporterKt::{
  as_fully_drawn_reporter_kt,
}

///|
pub impl @JavaLang.IsObject for FullyDrawnReporterKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FullyDrawnReporterKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] FullyDrawnReporterKt::cast(
  obj : T,
) -> FullyDrawnReporterKt? {
  @JniRuntime.cast(obj.as_jobject())
}
