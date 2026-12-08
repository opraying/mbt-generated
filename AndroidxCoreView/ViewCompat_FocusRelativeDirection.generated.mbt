///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat.FocusRelativeDirection>
/// java: androidx.core.view.ViewCompat$FocusRelativeDirection
pub struct ViewCompat_FocusRelativeDirection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusRelativeDirection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusRelativeDirection with fn from_jobject(
  obj,
) {
  ViewCompat_FocusRelativeDirection(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusRelativeDirection with fn static_class_name() {
  Some(b"androidx/core/view/ViewCompat$FocusRelativeDirection")
}

///|
pub impl Eq for ViewCompat_FocusRelativeDirection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewCompat_FocusRelativeDirection with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewCompat_FocusRelativeDirection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewCompat_FocusRelativeDirection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewCompat_FocusRelativeDirection with Eq::{equal, not_equal}

///|
pub extend ViewCompat_FocusRelativeDirection with Hash::{hash_combine, hash}

///|
pub extend ViewCompat_FocusRelativeDirection with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewCompat_FocusRelativeDirection with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewCompat_FocusRelativeDirection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewCompat_FocusRelativeDirection with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewCompat_FocusRelativeDirection {
  fn as_view_compat_focus_relative_direction(Self) -> ViewCompat_FocusRelativeDirection
}

///|
pub impl IsViewCompat_FocusRelativeDirection for ViewCompat_FocusRelativeDirection with fn as_view_compat_focus_relative_direction(
  self,
) {
  self
}

///|
pub extend ViewCompat_FocusRelativeDirection with IsViewCompat_FocusRelativeDirection::{
  as_view_compat_focus_relative_direction,
}

///|
pub impl @JavaLang.IsObject for ViewCompat_FocusRelativeDirection with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewCompat_FocusRelativeDirection with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewCompat_FocusRelativeDirection with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewCompat_FocusRelativeDirection with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewCompat_FocusRelativeDirection::cast(
  obj : T,
) -> ViewCompat_FocusRelativeDirection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewCompat$FocusRelativeDirection.annotationType`.
pub fn ViewCompat_FocusRelativeDirection::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewCompat_FocusRelativeDirection raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ViewCompat$FocusRelativeDirection"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  ViewCompat_FocusRelativeDirection::from_jobject(__proxy)
}
