///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer.Companion>
/// java: androidx.wear.watchface.Renderer$GlesRenderer$Companion
pub struct Renderer_GlesRenderer_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer_Companion with fn from_jobject(
  obj,
) {
  Renderer_GlesRenderer_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$GlesRenderer$Companion")
}

///|
pub impl Eq for Renderer_GlesRenderer_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Renderer_GlesRenderer_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Renderer_GlesRenderer_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_GlesRenderer_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_GlesRenderer_Companion with Eq::{equal, not_equal}

///|
pub extend Renderer_GlesRenderer_Companion with Hash::{hash_combine, hash}

///|
pub extend Renderer_GlesRenderer_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for Renderer_GlesRenderer_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Renderer_GlesRenderer_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_GlesRenderer_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_GlesRenderer_Companion {
  fn as_renderer_gles_renderer_companion(Self) -> Renderer_GlesRenderer_Companion
}

///|
pub impl IsRenderer_GlesRenderer_Companion for Renderer_GlesRenderer_Companion with fn as_renderer_gles_renderer_companion(
  self,
) {
  self
}

///|
pub extend Renderer_GlesRenderer_Companion with IsRenderer_GlesRenderer_Companion::{
  as_renderer_gles_renderer_companion,
}

///|
pub impl @JavaLang.IsObject for Renderer_GlesRenderer_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Renderer_GlesRenderer_Companion::cast(
  obj : T,
) -> Renderer_GlesRenderer_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
