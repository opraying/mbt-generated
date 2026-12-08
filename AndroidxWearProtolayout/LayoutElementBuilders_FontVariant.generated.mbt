///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontVariant>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontVariant
pub struct LayoutElementBuilders_FontVariant(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariant with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariant with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontVariant(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariant with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$FontVariant")
}

///|
pub impl Eq for LayoutElementBuilders_FontVariant with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontVariant with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontVariant with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontVariant with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontVariant with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontVariant with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_FontVariant with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontVariant with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontVariant",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontVariant with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontVariant {
  fn as_layout_element_builders_font_variant(Self) -> LayoutElementBuilders_FontVariant
}

///|
pub impl IsLayoutElementBuilders_FontVariant for LayoutElementBuilders_FontVariant with fn as_layout_element_builders_font_variant(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontVariant with IsLayoutElementBuilders_FontVariant::{
  as_layout_element_builders_font_variant,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontVariant with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontVariant with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_FontVariant with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontVariant with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontVariant::cast(
  obj : T,
) -> LayoutElementBuilders_FontVariant? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$FontVariant.annotationType`.
pub fn LayoutElementBuilders_FontVariant::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_FontVariant raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$FontVariant"],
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
  LayoutElementBuilders_FontVariant::from_jobject(__proxy)
}
