///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion>
/// java: androidx.wear.watchface.Renderer$Companion
pub struct Renderer_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Renderer_Companion with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Renderer_Companion with fn from_jobject(obj) {
  Renderer_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for Renderer_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$Companion")
}

///|
pub impl Eq for Renderer_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Renderer_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Renderer_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_Companion with Eq::{equal, not_equal}

///|
pub extend Renderer_Companion with Hash::{hash_combine, hash}

///|
pub extend Renderer_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for Renderer_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Renderer_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_Companion {
  fn as_renderer_companion(Self) -> Renderer_Companion
}

///|
pub impl IsRenderer_Companion for Renderer_Companion with fn as_renderer_companion(
  self,
) {
  self
}

///|
pub extend Renderer_Companion with IsRenderer_Companion::{as_renderer_companion}

///|
pub impl @JavaLang.IsObject for Renderer_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Renderer_Companion::cast(
  obj : T,
) -> Renderer_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
