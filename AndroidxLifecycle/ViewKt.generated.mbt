///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewKt>
/// java: androidx.lifecycle.ViewKt
pub struct ViewKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn from_jobject(obj) {
  ViewKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewKt")
}

///|
pub impl Eq for ViewKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewKt with Eq::{equal, not_equal}

///|
pub extend ViewKt with Hash::{hash_combine, hash}

///|
pub extend ViewKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewKt with fn to_repr(self) {
  @debug.Repr::opaque_("ViewKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewKt {
  fn as_view_kt(Self) -> ViewKt
}

///|
pub impl IsViewKt for ViewKt with fn as_view_kt(self) {
  self
}

///|
pub extend ViewKt with IsViewKt::{as_view_kt}

///|
pub impl @JavaLang.IsObject for ViewKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ViewKt::cast(obj : T) -> ViewKt? {
  @JniRuntime.cast(obj.as_jobject())
}
