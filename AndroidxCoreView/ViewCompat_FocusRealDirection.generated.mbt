///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat.FocusRealDirection>
/// java: androidx.core.view.ViewCompat$FocusRealDirection
pub struct ViewCompat_FocusRealDirection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusRealDirection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusRealDirection with fn from_jobject(
  obj,
) {
  ViewCompat_FocusRealDirection(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_FocusRealDirection with fn static_class_name() {
  Some(b"androidx/core/view/ViewCompat$FocusRealDirection")
}

///|
pub impl Eq for ViewCompat_FocusRealDirection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewCompat_FocusRealDirection with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewCompat_FocusRealDirection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewCompat_FocusRealDirection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewCompat_FocusRealDirection with Eq::{equal, not_equal}

///|
pub extend ViewCompat_FocusRealDirection with Hash::{hash_combine, hash}

///|
pub extend ViewCompat_FocusRealDirection with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewCompat_FocusRealDirection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewCompat_FocusRealDirection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewCompat_FocusRealDirection with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewCompat_FocusRealDirection {
  fn as_view_compat_focus_real_direction(Self) -> ViewCompat_FocusRealDirection
}

///|
pub impl IsViewCompat_FocusRealDirection for ViewCompat_FocusRealDirection with fn as_view_compat_focus_real_direction(
  self,
) {
  self
}

///|
pub extend ViewCompat_FocusRealDirection with IsViewCompat_FocusRealDirection::{
  as_view_compat_focus_real_direction,
}

///|
pub impl @JavaLang.IsObject for ViewCompat_FocusRealDirection with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewCompat_FocusRealDirection with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewCompat_FocusRealDirection with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewCompat_FocusRealDirection with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewCompat_FocusRealDirection::cast(
  obj : T,
) -> ViewCompat_FocusRealDirection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewCompat$FocusRealDirection.annotationType`.
pub fn ViewCompat_FocusRealDirection::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewCompat_FocusRealDirection raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ViewCompat$FocusRealDirection"],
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
  ViewCompat_FocusRealDirection::from_jobject(__proxy)
}
