///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewTreeViewModelKt>
/// java: androidx.lifecycle.ViewTreeViewModelKt
pub struct ViewTreeViewModelKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeViewModelKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeViewModelKt with fn from_jobject(
  obj,
) {
  ViewTreeViewModelKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeViewModelKt with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewTreeViewModelKt")
}

///|
pub impl Eq for ViewTreeViewModelKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeViewModelKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeViewModelKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeViewModelKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeViewModelKt with Eq::{equal, not_equal}

///|
pub extend ViewTreeViewModelKt with Hash::{hash_combine, hash}

///|
pub extend ViewTreeViewModelKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTreeViewModelKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewTreeViewModelKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeViewModelKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeViewModelKt {
  fn as_view_tree_view_model_kt(Self) -> ViewTreeViewModelKt
}

///|
pub impl IsViewTreeViewModelKt for ViewTreeViewModelKt with fn as_view_tree_view_model_kt(
  self,
) {
  self
}

///|
pub extend ViewTreeViewModelKt with IsViewTreeViewModelKt::{
  as_view_tree_view_model_kt,
}

///|
pub impl @JavaLang.IsObject for ViewTreeViewModelKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeViewModelKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeViewModelKt::cast(
  obj : T,
) -> ViewTreeViewModelKt? {
  @JniRuntime.cast(obj.as_jobject())
}
