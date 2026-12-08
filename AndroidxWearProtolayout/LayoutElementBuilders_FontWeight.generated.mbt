///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontWeight>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontWeight
pub struct LayoutElementBuilders_FontWeight(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontWeight with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontWeight with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontWeight(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontWeight with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$FontWeight")
}

///|
pub impl Eq for LayoutElementBuilders_FontWeight with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontWeight with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontWeight with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontWeight with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontWeight with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontWeight with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_FontWeight with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontWeight with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontWeight",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontWeight with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontWeight {
  fn as_layout_element_builders_font_weight(Self) -> LayoutElementBuilders_FontWeight
}

///|
pub impl IsLayoutElementBuilders_FontWeight for LayoutElementBuilders_FontWeight with fn as_layout_element_builders_font_weight(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontWeight with IsLayoutElementBuilders_FontWeight::{
  as_layout_element_builders_font_weight,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontWeight with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontWeight with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_FontWeight with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontWeight with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontWeight::cast(
  obj : T,
) -> LayoutElementBuilders_FontWeight? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$FontWeight.annotationType`.
pub fn LayoutElementBuilders_FontWeight::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_FontWeight raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$FontWeight"],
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
  LayoutElementBuilders_FontWeight::from_jobject(__proxy)
}
