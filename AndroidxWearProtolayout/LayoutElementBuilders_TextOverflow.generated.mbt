///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextOverflow>
/// java: androidx.wear.protolayout.LayoutElementBuilders$TextOverflow
pub struct LayoutElementBuilders_TextOverflow(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextOverflow with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextOverflow with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_TextOverflow(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextOverflow with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$TextOverflow")
}

///|
pub impl Eq for LayoutElementBuilders_TextOverflow with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_TextOverflow with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_TextOverflow with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_TextOverflow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_TextOverflow with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_TextOverflow with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_TextOverflow with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_TextOverflow with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_TextOverflow",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_TextOverflow with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_TextOverflow {
  fn as_layout_element_builders_text_overflow(Self) -> LayoutElementBuilders_TextOverflow
}

///|
pub impl IsLayoutElementBuilders_TextOverflow for LayoutElementBuilders_TextOverflow with fn as_layout_element_builders_text_overflow(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_TextOverflow with IsLayoutElementBuilders_TextOverflow::{
  as_layout_element_builders_text_overflow,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_TextOverflow with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_TextOverflow with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_TextOverflow with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_TextOverflow with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_TextOverflow::cast(
  obj : T,
) -> LayoutElementBuilders_TextOverflow? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$TextOverflow.annotationType`.
pub fn LayoutElementBuilders_TextOverflow::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_TextOverflow raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$TextOverflow"],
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
  LayoutElementBuilders_TextOverflow::from_jobject(__proxy)
}
