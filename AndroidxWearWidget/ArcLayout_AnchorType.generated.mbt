///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.AnchorType>
/// java: androidx.wear.widget.ArcLayout$AnchorType
pub struct ArcLayout_AnchorType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArcLayout_AnchorType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArcLayout_AnchorType with fn from_jobject(
  obj,
) {
  ArcLayout_AnchorType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArcLayout_AnchorType with fn static_class_name() {
  Some(b"androidx/wear/widget/ArcLayout$AnchorType")
}

///|
pub impl Eq for ArcLayout_AnchorType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArcLayout_AnchorType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArcLayout_AnchorType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArcLayout_AnchorType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArcLayout_AnchorType with Eq::{equal, not_equal}

///|
pub extend ArcLayout_AnchorType with Hash::{hash_combine, hash}

///|
pub extend ArcLayout_AnchorType with Show::{output, to_string}

///|
pub impl @debug.Debug for ArcLayout_AnchorType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArcLayout_AnchorType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArcLayout_AnchorType with @debug.Debug::{to_repr}

///|
pub(open) trait IsArcLayout_AnchorType {
  fn as_arc_layout_anchor_type(Self) -> ArcLayout_AnchorType
}

///|
pub impl IsArcLayout_AnchorType for ArcLayout_AnchorType with fn as_arc_layout_anchor_type(
  self,
) {
  self
}

///|
pub extend ArcLayout_AnchorType with IsArcLayout_AnchorType::{
  as_arc_layout_anchor_type,
}

///|
pub impl @JavaLang.IsObject for ArcLayout_AnchorType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArcLayout_AnchorType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ArcLayout_AnchorType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ArcLayout_AnchorType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ArcLayout_AnchorType::cast(
  obj : T,
) -> ArcLayout_AnchorType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.widget.ArcLayout$AnchorType.annotationType`.
pub fn ArcLayout_AnchorType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ArcLayout_AnchorType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/widget/ArcLayout$AnchorType"],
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
  ArcLayout_AnchorType::from_jobject(__proxy)
}
