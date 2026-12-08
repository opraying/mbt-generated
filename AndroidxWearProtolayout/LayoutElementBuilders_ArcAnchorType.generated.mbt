///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAnchorType>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcAnchorType
pub struct LayoutElementBuilders_ArcAnchorType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAnchorType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAnchorType with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcAnchorType(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAnchorType with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcAnchorType")
}

///|
pub impl Eq for LayoutElementBuilders_ArcAnchorType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcAnchorType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcAnchorType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcAnchorType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcAnchorType with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcAnchorType with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ArcAnchorType with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcAnchorType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcAnchorType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcAnchorType with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcAnchorType {
  fn as_layout_element_builders_arc_anchor_type(Self) -> LayoutElementBuilders_ArcAnchorType
}

///|
pub impl IsLayoutElementBuilders_ArcAnchorType for LayoutElementBuilders_ArcAnchorType with fn as_layout_element_builders_arc_anchor_type(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcAnchorType with IsLayoutElementBuilders_ArcAnchorType::{
  as_layout_element_builders_arc_anchor_type,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcAnchorType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcAnchorType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_ArcAnchorType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcAnchorType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcAnchorType::cast(
  obj : T,
) -> LayoutElementBuilders_ArcAnchorType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$ArcAnchorType.annotationType`.
pub fn LayoutElementBuilders_ArcAnchorType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_ArcAnchorType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$ArcAnchorType"],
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
  LayoutElementBuilders_ArcAnchorType::from_jobject(__proxy)
}
