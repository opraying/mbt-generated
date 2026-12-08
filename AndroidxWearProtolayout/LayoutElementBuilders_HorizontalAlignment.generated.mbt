///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.HorizontalAlignment>
/// java: androidx.wear.protolayout.LayoutElementBuilders$HorizontalAlignment
pub struct LayoutElementBuilders_HorizontalAlignment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignment with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_HorizontalAlignment(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignment with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignment")
}

///|
pub impl Eq for LayoutElementBuilders_HorizontalAlignment with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_HorizontalAlignment with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_HorizontalAlignment with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_HorizontalAlignment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_HorizontalAlignment with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_HorizontalAlignment with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_HorizontalAlignment with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_HorizontalAlignment with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_HorizontalAlignment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_HorizontalAlignment with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_HorizontalAlignment {
  fn as_layout_element_builders_horizontal_alignment(Self) -> LayoutElementBuilders_HorizontalAlignment
}

///|
pub impl IsLayoutElementBuilders_HorizontalAlignment for LayoutElementBuilders_HorizontalAlignment with fn as_layout_element_builders_horizontal_alignment(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_HorizontalAlignment with IsLayoutElementBuilders_HorizontalAlignment::{
  as_layout_element_builders_horizontal_alignment,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_HorizontalAlignment with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_HorizontalAlignment with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_HorizontalAlignment with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_HorizontalAlignment with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_HorizontalAlignment::cast(
  obj : T,
) -> LayoutElementBuilders_HorizontalAlignment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$HorizontalAlignment.annotationType`.
pub fn LayoutElementBuilders_HorizontalAlignment::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_HorizontalAlignment raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignment"],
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
  LayoutElementBuilders_HorizontalAlignment::from_jobject(__proxy)
}
