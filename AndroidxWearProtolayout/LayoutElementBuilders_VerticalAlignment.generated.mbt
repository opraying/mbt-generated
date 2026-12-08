///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.VerticalAlignment>
/// java: androidx.wear.protolayout.LayoutElementBuilders$VerticalAlignment
pub struct LayoutElementBuilders_VerticalAlignment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignment with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_VerticalAlignment(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignment with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$VerticalAlignment")
}

///|
pub impl Eq for LayoutElementBuilders_VerticalAlignment with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_VerticalAlignment with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_VerticalAlignment with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_VerticalAlignment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_VerticalAlignment with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_VerticalAlignment with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_VerticalAlignment with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_VerticalAlignment with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_VerticalAlignment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_VerticalAlignment with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_VerticalAlignment {
  fn as_layout_element_builders_vertical_alignment(Self) -> LayoutElementBuilders_VerticalAlignment
}

///|
pub impl IsLayoutElementBuilders_VerticalAlignment for LayoutElementBuilders_VerticalAlignment with fn as_layout_element_builders_vertical_alignment(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_VerticalAlignment with IsLayoutElementBuilders_VerticalAlignment::{
  as_layout_element_builders_vertical_alignment,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_VerticalAlignment with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_VerticalAlignment with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_VerticalAlignment with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_VerticalAlignment with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_VerticalAlignment::cast(
  obj : T,
) -> LayoutElementBuilders_VerticalAlignment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$VerticalAlignment.annotationType`.
pub fn LayoutElementBuilders_VerticalAlignment::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_VerticalAlignment raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$VerticalAlignment"],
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
  LayoutElementBuilders_VerticalAlignment::from_jobject(__proxy)
}
