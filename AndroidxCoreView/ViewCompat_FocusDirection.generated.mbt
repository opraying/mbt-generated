///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat.FocusDirection>
/// java: androidx.core.view.ViewCompat$FocusDirection
pub struct ViewCompat_FocusDirection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusDirection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusDirection with fn from_jobject(
  obj,
) {
  ViewCompat_FocusDirection(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusDirection with fn static_class_name() {
  Some(b"androidx/core/view/ViewCompat$FocusDirection")
}

///|
pub impl Eq for ViewCompat_FocusDirection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewCompat_FocusDirection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewCompat_FocusDirection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewCompat_FocusDirection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewCompat_FocusDirection with Eq::{equal, not_equal}

///|
pub extend ViewCompat_FocusDirection with Hash::{hash_combine, hash}

///|
pub extend ViewCompat_FocusDirection with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewCompat_FocusDirection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewCompat_FocusDirection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewCompat_FocusDirection with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewCompat_FocusDirection {
  fn as_view_compat_focus_direction(Self) -> ViewCompat_FocusDirection
}

///|
pub impl IsViewCompat_FocusDirection for ViewCompat_FocusDirection with fn as_view_compat_focus_direction(
  self,
) {
  self
}

///|
pub extend ViewCompat_FocusDirection with IsViewCompat_FocusDirection::{
  as_view_compat_focus_direction,
}

///|
pub impl @JavaLang.IsObject for ViewCompat_FocusDirection with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewCompat_FocusDirection with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewCompat_FocusDirection with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewCompat_FocusDirection with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewCompat_FocusDirection::cast(
  obj : T,
) -> ViewCompat_FocusDirection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewCompat$FocusDirection.annotationType`.
pub fn ViewCompat_FocusDirection::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewCompat_FocusDirection raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ViewCompat$FocusDirection"],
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
  ViewCompat_FocusDirection::from_jobject(__proxy)
}
