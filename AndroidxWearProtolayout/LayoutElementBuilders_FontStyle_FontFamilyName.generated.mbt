///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.FontFamilyName>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontStyle$FontFamilyName
pub struct LayoutElementBuilders_FontStyle_FontFamilyName(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle_FontFamilyName with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle_FontFamilyName with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontStyle_FontFamilyName(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle_FontFamilyName with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$FontFamilyName",
  )
}

///|
pub impl Eq for LayoutElementBuilders_FontStyle_FontFamilyName with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontStyle_FontFamilyName with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontStyle_FontFamilyName with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontStyle_FontFamilyName with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontStyle_FontFamilyName with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_FontStyle_FontFamilyName with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_FontStyle_FontFamilyName with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontStyle_FontFamilyName with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontStyle_FontFamilyName",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontStyle_FontFamilyName with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_FontStyle_FontFamilyName {
  fn as_layout_element_builders_font_style_font_family_name(Self) -> LayoutElementBuilders_FontStyle_FontFamilyName
}

///|
pub impl IsLayoutElementBuilders_FontStyle_FontFamilyName for LayoutElementBuilders_FontStyle_FontFamilyName with fn as_layout_element_builders_font_style_font_family_name(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontStyle_FontFamilyName with IsLayoutElementBuilders_FontStyle_FontFamilyName::{
  as_layout_element_builders_font_style_font_family_name,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontStyle_FontFamilyName with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontStyle_FontFamilyName with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_FontStyle_FontFamilyName with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontStyle_FontFamilyName with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontStyle_FontFamilyName::cast(
  obj : T,
) -> LayoutElementBuilders_FontStyle_FontFamilyName? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$FontStyle$FontFamilyName.annotationType`.
pub fn LayoutElementBuilders_FontStyle_FontFamilyName::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_FontStyle_FontFamilyName raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$FontFamilyName",
    ],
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
  LayoutElementBuilders_FontStyle_FontFamilyName::from_jobject(__proxy)
}
