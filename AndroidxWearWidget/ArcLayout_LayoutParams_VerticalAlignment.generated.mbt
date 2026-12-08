///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams.VerticalAlignment>
/// java: androidx.wear.widget.ArcLayout$LayoutParams$VerticalAlignment
pub struct ArcLayout_LayoutParams_VerticalAlignment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArcLayout_LayoutParams_VerticalAlignment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArcLayout_LayoutParams_VerticalAlignment with fn from_jobject(
  obj,
) {
  ArcLayout_LayoutParams_VerticalAlignment(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArcLayout_LayoutParams_VerticalAlignment with fn static_class_name() {
  Some(b"androidx/wear/widget/ArcLayout$LayoutParams$VerticalAlignment")
}

///|
pub impl Eq for ArcLayout_LayoutParams_VerticalAlignment with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ArcLayout_LayoutParams_VerticalAlignment with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArcLayout_LayoutParams_VerticalAlignment with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArcLayout_LayoutParams_VerticalAlignment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArcLayout_LayoutParams_VerticalAlignment with Eq::{equal, not_equal}

///|
pub extend ArcLayout_LayoutParams_VerticalAlignment with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ArcLayout_LayoutParams_VerticalAlignment with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ArcLayout_LayoutParams_VerticalAlignment with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ArcLayout_LayoutParams_VerticalAlignment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArcLayout_LayoutParams_VerticalAlignment with @debug.Debug::{to_repr}

///|
pub(open) trait IsArcLayout_LayoutParams_VerticalAlignment {
  fn as_arc_layout_layout_params_vertical_alignment(Self) -> ArcLayout_LayoutParams_VerticalAlignment
}

///|
pub impl IsArcLayout_LayoutParams_VerticalAlignment for ArcLayout_LayoutParams_VerticalAlignment with fn as_arc_layout_layout_params_vertical_alignment(
  self,
) {
  self
}

///|
pub extend ArcLayout_LayoutParams_VerticalAlignment with IsArcLayout_LayoutParams_VerticalAlignment::{
  as_arc_layout_layout_params_vertical_alignment,
}

///|
pub impl @JavaLang.IsObject for ArcLayout_LayoutParams_VerticalAlignment with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArcLayout_LayoutParams_VerticalAlignment with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ArcLayout_LayoutParams_VerticalAlignment with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ArcLayout_LayoutParams_VerticalAlignment with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ArcLayout_LayoutParams_VerticalAlignment::cast(
  obj : T,
) -> ArcLayout_LayoutParams_VerticalAlignment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.widget.ArcLayout$LayoutParams$VerticalAlignment.annotationType`.
pub fn ArcLayout_LayoutParams_VerticalAlignment::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ArcLayout_LayoutParams_VerticalAlignment raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/widget/ArcLayout$LayoutParams$VerticalAlignment"],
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
  ArcLayout_LayoutParams_VerticalAlignment::from_jobject(__proxy)
}
