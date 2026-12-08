///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams.BoxedEdges>
/// java: androidx.wear.widget.BoxInsetLayout$LayoutParams$BoxedEdges
pub struct BoxInsetLayout_LayoutParams_BoxedEdges(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BoxInsetLayout_LayoutParams_BoxedEdges with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BoxInsetLayout_LayoutParams_BoxedEdges with fn from_jobject(
  obj,
) {
  BoxInsetLayout_LayoutParams_BoxedEdges(obj)
}

///|
pub impl @JniRuntime.JavaObject for BoxInsetLayout_LayoutParams_BoxedEdges with fn static_class_name() {
  Some(b"androidx/wear/widget/BoxInsetLayout$LayoutParams$BoxedEdges")
}

///|
pub impl Eq for BoxInsetLayout_LayoutParams_BoxedEdges with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BoxInsetLayout_LayoutParams_BoxedEdges with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BoxInsetLayout_LayoutParams_BoxedEdges with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BoxInsetLayout_LayoutParams_BoxedEdges with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BoxInsetLayout_LayoutParams_BoxedEdges with Eq::{equal, not_equal}

///|
pub extend BoxInsetLayout_LayoutParams_BoxedEdges with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BoxInsetLayout_LayoutParams_BoxedEdges with Show::{output, to_string}

///|
pub impl @debug.Debug for BoxInsetLayout_LayoutParams_BoxedEdges with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BoxInsetLayout_LayoutParams_BoxedEdges",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BoxInsetLayout_LayoutParams_BoxedEdges with @debug.Debug::{to_repr}

///|
pub(open) trait IsBoxInsetLayout_LayoutParams_BoxedEdges {
  fn as_box_inset_layout_layout_params_boxed_edges(Self) -> BoxInsetLayout_LayoutParams_BoxedEdges
}

///|
pub impl IsBoxInsetLayout_LayoutParams_BoxedEdges for BoxInsetLayout_LayoutParams_BoxedEdges with fn as_box_inset_layout_layout_params_boxed_edges(
  self,
) {
  self
}

///|
pub extend BoxInsetLayout_LayoutParams_BoxedEdges with IsBoxInsetLayout_LayoutParams_BoxedEdges::{
  as_box_inset_layout_layout_params_boxed_edges,
}

///|
pub impl @JavaLang.IsObject for BoxInsetLayout_LayoutParams_BoxedEdges with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BoxInsetLayout_LayoutParams_BoxedEdges with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BoxInsetLayout_LayoutParams_BoxedEdges with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend BoxInsetLayout_LayoutParams_BoxedEdges with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] BoxInsetLayout_LayoutParams_BoxedEdges::cast(
  obj : T,
) -> BoxInsetLayout_LayoutParams_BoxedEdges? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.widget.BoxInsetLayout$LayoutParams$BoxedEdges.annotationType`.
pub fn BoxInsetLayout_LayoutParams_BoxedEdges::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> BoxInsetLayout_LayoutParams_BoxedEdges raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/widget/BoxInsetLayout$LayoutParams$BoxedEdges"],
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
  BoxInsetLayout_LayoutParams_BoxedEdges::from_jobject(__proxy)
}
