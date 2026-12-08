///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ContentScaleMode>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ContentScaleMode
pub struct LayoutElementBuilders_ContentScaleMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleMode with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ContentScaleMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleMode with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ContentScaleMode")
}

///|
pub impl Eq for LayoutElementBuilders_ContentScaleMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ContentScaleMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ContentScaleMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ContentScaleMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ContentScaleMode with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ContentScaleMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ContentScaleMode with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ContentScaleMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ContentScaleMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ContentScaleMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ContentScaleMode {
  fn as_layout_element_builders_content_scale_mode(Self) -> LayoutElementBuilders_ContentScaleMode
}

///|
pub impl IsLayoutElementBuilders_ContentScaleMode for LayoutElementBuilders_ContentScaleMode with fn as_layout_element_builders_content_scale_mode(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ContentScaleMode with IsLayoutElementBuilders_ContentScaleMode::{
  as_layout_element_builders_content_scale_mode,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ContentScaleMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ContentScaleMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_ContentScaleMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ContentScaleMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ContentScaleMode::cast(
  obj : T,
) -> LayoutElementBuilders_ContentScaleMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$ContentScaleMode.annotationType`.
pub fn LayoutElementBuilders_ContentScaleMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LayoutElementBuilders_ContentScaleMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$ContentScaleMode"],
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
  LayoutElementBuilders_ContentScaleMode::from_jobject(__proxy)
}
