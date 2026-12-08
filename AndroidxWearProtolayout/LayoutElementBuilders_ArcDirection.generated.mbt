///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirection>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcDirection
pub struct LayoutElementBuilders_ArcDirection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirection with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcDirection(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirection with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirection")
}

///|
pub impl Eq for LayoutElementBuilders_ArcDirection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcDirection with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcDirection with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcDirection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcDirection with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcDirection with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ArcDirection with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcDirection with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcDirection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcDirection with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcDirection {
  fn as_layout_element_builders_arc_direction(Self) -> LayoutElementBuilders_ArcDirection
}

///|
pub impl IsLayoutElementBuilders_ArcDirection for LayoutElementBuilders_ArcDirection with fn as_layout_element_builders_arc_direction(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcDirection with IsLayoutElementBuilders_ArcDirection::{
  as_layout_element_builders_arc_direction,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcDirection with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcDirection with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_ArcDirection with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcDirection with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcDirection::cast(
  obj : T,
) -> LayoutElementBuilders_ArcDirection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$ArcDirection.annotationType`.
pub fn LayoutElementBuilders_ArcDirection::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_ArcDirection raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirection"],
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
  LayoutElementBuilders_ArcDirection::from_jobject(__proxy)
}
