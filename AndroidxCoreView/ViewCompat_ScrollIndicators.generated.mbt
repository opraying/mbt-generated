///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat.ScrollIndicators>
/// java: androidx.core.view.ViewCompat$ScrollIndicators
pub struct ViewCompat_ScrollIndicators(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewCompat_ScrollIndicators with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_ScrollIndicators with fn from_jobject(
  obj,
) {
  ViewCompat_ScrollIndicators(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_ScrollIndicators with fn static_class_name() {
  Some(b"androidx/core/view/ViewCompat$ScrollIndicators")
}

///|
pub impl Eq for ViewCompat_ScrollIndicators with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewCompat_ScrollIndicators with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewCompat_ScrollIndicators with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewCompat_ScrollIndicators with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewCompat_ScrollIndicators with Eq::{equal, not_equal}

///|
pub extend ViewCompat_ScrollIndicators with Hash::{hash_combine, hash}

///|
pub extend ViewCompat_ScrollIndicators with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewCompat_ScrollIndicators with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewCompat_ScrollIndicators",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewCompat_ScrollIndicators with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewCompat_ScrollIndicators {
  fn as_view_compat_scroll_indicators(Self) -> ViewCompat_ScrollIndicators
}

///|
pub impl IsViewCompat_ScrollIndicators for ViewCompat_ScrollIndicators with fn as_view_compat_scroll_indicators(
  self,
) {
  self
}

///|
pub extend ViewCompat_ScrollIndicators with IsViewCompat_ScrollIndicators::{
  as_view_compat_scroll_indicators,
}

///|
pub impl @JavaLang.IsObject for ViewCompat_ScrollIndicators with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewCompat_ScrollIndicators with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ViewCompat_ScrollIndicators with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ViewCompat_ScrollIndicators with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewCompat_ScrollIndicators::cast(
  obj : T,
) -> ViewCompat_ScrollIndicators? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewCompat$ScrollIndicators.annotationType`.
pub fn ViewCompat_ScrollIndicators::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ViewCompat_ScrollIndicators raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ViewCompat$ScrollIndicators"],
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
  ViewCompat_ScrollIndicators::from_jobject(__proxy)
}
