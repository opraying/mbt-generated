///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.EdgeEffectFactory.EdgeDirection>
/// java: androidx.recyclerview.widget.RecyclerView$EdgeEffectFactory$EdgeDirection
pub struct RecyclerView_EdgeEffectFactory_EdgeDirection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_EdgeEffectFactory_EdgeDirection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_EdgeEffectFactory_EdgeDirection with fn from_jobject(
  obj,
) {
  RecyclerView_EdgeEffectFactory_EdgeDirection(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_EdgeEffectFactory_EdgeDirection with fn static_class_name() {
  Some(
    b"androidx/recyclerview/widget/RecyclerView$EdgeEffectFactory$EdgeDirection",
  )
}

///|
pub impl Eq for RecyclerView_EdgeEffectFactory_EdgeDirection with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_EdgeEffectFactory_EdgeDirection with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_EdgeEffectFactory_EdgeDirection with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_EdgeEffectFactory_EdgeDirection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_EdgeEffectFactory_EdgeDirection with Eq::{
  equal,
  not_equal,
}

///|
pub extend RecyclerView_EdgeEffectFactory_EdgeDirection with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_EdgeEffectFactory_EdgeDirection with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RecyclerView_EdgeEffectFactory_EdgeDirection with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_EdgeEffectFactory_EdgeDirection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_EdgeEffectFactory_EdgeDirection with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRecyclerView_EdgeEffectFactory_EdgeDirection {
  fn as_recycler_view_edge_effect_factory_edge_direction(Self) -> RecyclerView_EdgeEffectFactory_EdgeDirection
}

///|
pub impl IsRecyclerView_EdgeEffectFactory_EdgeDirection for RecyclerView_EdgeEffectFactory_EdgeDirection with fn as_recycler_view_edge_effect_factory_edge_direction(
  self,
) {
  self
}

///|
pub extend RecyclerView_EdgeEffectFactory_EdgeDirection with IsRecyclerView_EdgeEffectFactory_EdgeDirection::{
  as_recycler_view_edge_effect_factory_edge_direction,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_EdgeEffectFactory_EdgeDirection with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_EdgeEffectFactory_EdgeDirection with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RecyclerView_EdgeEffectFactory_EdgeDirection with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RecyclerView_EdgeEffectFactory_EdgeDirection with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_EdgeEffectFactory_EdgeDirection::cast(
  obj : T,
) -> RecyclerView_EdgeEffectFactory_EdgeDirection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$EdgeEffectFactory$EdgeDirection.annotationType`.
pub fn RecyclerView_EdgeEffectFactory_EdgeDirection::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> RecyclerView_EdgeEffectFactory_EdgeDirection raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/recyclerview/widget/RecyclerView$EdgeEffectFactory$EdgeDirection",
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
  RecyclerView_EdgeEffectFactory_EdgeDirection::from_jobject(__proxy)
}
