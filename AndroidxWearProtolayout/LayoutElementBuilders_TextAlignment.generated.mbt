///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextAlignment>
/// java: androidx.wear.protolayout.LayoutElementBuilders$TextAlignment
pub struct LayoutElementBuilders_TextAlignment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextAlignment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextAlignment with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_TextAlignment(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextAlignment with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$TextAlignment")
}

///|
pub impl Eq for LayoutElementBuilders_TextAlignment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_TextAlignment with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_TextAlignment with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_TextAlignment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_TextAlignment with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_TextAlignment with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_TextAlignment with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_TextAlignment with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_TextAlignment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_TextAlignment with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_TextAlignment {
  fn as_layout_element_builders_text_alignment(Self) -> LayoutElementBuilders_TextAlignment
}

///|
pub impl IsLayoutElementBuilders_TextAlignment for LayoutElementBuilders_TextAlignment with fn as_layout_element_builders_text_alignment(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_TextAlignment with IsLayoutElementBuilders_TextAlignment::{
  as_layout_element_builders_text_alignment,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_TextAlignment with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_TextAlignment with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_TextAlignment with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_TextAlignment with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_TextAlignment::cast(
  obj : T,
) -> LayoutElementBuilders_TextAlignment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$TextAlignment.annotationType`.
pub fn LayoutElementBuilders_TextAlignment::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_TextAlignment raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$TextAlignment"],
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
  LayoutElementBuilders_TextAlignment::from_jobject(__proxy)
}
