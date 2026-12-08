///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanVerticalAlignment>
/// java: androidx.wear.protolayout.LayoutElementBuilders$SpanVerticalAlignment
pub struct LayoutElementBuilders_SpanVerticalAlignment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignment with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_SpanVerticalAlignment(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignment with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignment")
}

///|
pub impl Eq for LayoutElementBuilders_SpanVerticalAlignment with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_SpanVerticalAlignment with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_SpanVerticalAlignment with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignment with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignment with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignment with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_SpanVerticalAlignment with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_SpanVerticalAlignment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignment with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_SpanVerticalAlignment {
  fn as_layout_element_builders_span_vertical_alignment(Self) -> LayoutElementBuilders_SpanVerticalAlignment
}

///|
pub impl IsLayoutElementBuilders_SpanVerticalAlignment for LayoutElementBuilders_SpanVerticalAlignment with fn as_layout_element_builders_span_vertical_alignment(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignment with IsLayoutElementBuilders_SpanVerticalAlignment::{
  as_layout_element_builders_span_vertical_alignment,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_SpanVerticalAlignment with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignment with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_SpanVerticalAlignment with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignment with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_SpanVerticalAlignment::cast(
  obj : T,
) -> LayoutElementBuilders_SpanVerticalAlignment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$SpanVerticalAlignment.annotationType`.
pub fn LayoutElementBuilders_SpanVerticalAlignment::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_SpanVerticalAlignment raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignment"],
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
  LayoutElementBuilders_SpanVerticalAlignment::from_jobject(__proxy)
}
