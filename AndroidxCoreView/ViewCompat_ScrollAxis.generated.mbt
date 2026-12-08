///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat.ScrollAxis>
/// java: androidx.core.view.ViewCompat$ScrollAxis
pub struct ViewCompat_ScrollAxis(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewCompat_ScrollAxis with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_ScrollAxis with fn from_jobject(
  obj,
) {
  ViewCompat_ScrollAxis(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_ScrollAxis with fn static_class_name() {
  Some(b"androidx/core/view/ViewCompat$ScrollAxis")
}

///|
pub impl Eq for ViewCompat_ScrollAxis with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewCompat_ScrollAxis with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewCompat_ScrollAxis with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewCompat_ScrollAxis with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewCompat_ScrollAxis with Eq::{equal, not_equal}

///|
pub extend ViewCompat_ScrollAxis with Hash::{hash_combine, hash}

///|
pub extend ViewCompat_ScrollAxis with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewCompat_ScrollAxis with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewCompat_ScrollAxis",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewCompat_ScrollAxis with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewCompat_ScrollAxis {
  fn as_view_compat_scroll_axis(Self) -> ViewCompat_ScrollAxis
}

///|
pub impl IsViewCompat_ScrollAxis for ViewCompat_ScrollAxis with fn as_view_compat_scroll_axis(
  self,
) {
  self
}

///|
pub extend ViewCompat_ScrollAxis with IsViewCompat_ScrollAxis::{
  as_view_compat_scroll_axis,
}

///|
pub impl @JavaLang.IsObject for ViewCompat_ScrollAxis with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewCompat_ScrollAxis with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewCompat_ScrollAxis with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewCompat_ScrollAxis with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewCompat_ScrollAxis::cast(
  obj : T,
) -> ViewCompat_ScrollAxis? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewCompat$ScrollAxis.annotationType`.
pub fn ViewCompat_ScrollAxis::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewCompat_ScrollAxis raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ViewCompat$ScrollAxis"],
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
  ViewCompat_ScrollAxis::from_jobject(__proxy)
}
