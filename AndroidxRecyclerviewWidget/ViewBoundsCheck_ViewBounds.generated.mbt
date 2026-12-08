///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewBoundsCheck.ViewBounds>
/// java: androidx.recyclerview.widget.ViewBoundsCheck$ViewBounds
pub struct ViewBoundsCheck_ViewBounds(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewBoundsCheck_ViewBounds with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewBoundsCheck_ViewBounds with fn from_jobject(
  obj,
) {
  ViewBoundsCheck_ViewBounds(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewBoundsCheck_ViewBounds with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ViewBoundsCheck$ViewBounds")
}

///|
pub impl Eq for ViewBoundsCheck_ViewBounds with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewBoundsCheck_ViewBounds with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewBoundsCheck_ViewBounds with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewBoundsCheck_ViewBounds with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewBoundsCheck_ViewBounds with Eq::{equal, not_equal}

///|
pub extend ViewBoundsCheck_ViewBounds with Hash::{hash_combine, hash}

///|
pub extend ViewBoundsCheck_ViewBounds with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewBoundsCheck_ViewBounds with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewBoundsCheck_ViewBounds",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewBoundsCheck_ViewBounds with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewBoundsCheck_ViewBounds {
  fn as_view_bounds_check_view_bounds(Self) -> ViewBoundsCheck_ViewBounds
}

///|
pub impl IsViewBoundsCheck_ViewBounds for ViewBoundsCheck_ViewBounds with fn as_view_bounds_check_view_bounds(
  self,
) {
  self
}

///|
pub extend ViewBoundsCheck_ViewBounds with IsViewBoundsCheck_ViewBounds::{
  as_view_bounds_check_view_bounds,
}

///|
pub impl @JavaLang.IsObject for ViewBoundsCheck_ViewBounds with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewBoundsCheck_ViewBounds with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewBoundsCheck_ViewBounds with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewBoundsCheck_ViewBounds with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewBoundsCheck_ViewBounds::cast(
  obj : T,
) -> ViewBoundsCheck_ViewBounds? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.ViewBoundsCheck$ViewBounds.annotationType`.
pub fn ViewBoundsCheck_ViewBounds::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewBoundsCheck_ViewBounds raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/ViewBoundsCheck$ViewBounds"],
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
  ViewBoundsCheck_ViewBounds::from_jobject(__proxy)
}
