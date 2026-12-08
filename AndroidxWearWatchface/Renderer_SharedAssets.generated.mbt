///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.SharedAssets>
/// java: androidx.wear.watchface.Renderer$SharedAssets
pub struct Renderer_SharedAssets(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Renderer_SharedAssets with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Renderer_SharedAssets with fn from_jobject(
  obj,
) {
  Renderer_SharedAssets(obj)
}

///|
pub impl @JniRuntime.JavaObject for Renderer_SharedAssets with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$SharedAssets")
}

///|
pub impl Eq for Renderer_SharedAssets with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Renderer_SharedAssets with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Renderer_SharedAssets with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_SharedAssets with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_SharedAssets with Eq::{equal, not_equal}

///|
pub extend Renderer_SharedAssets with Hash::{hash_combine, hash}

///|
pub extend Renderer_SharedAssets with Show::{output, to_string}

///|
pub impl @debug.Debug for Renderer_SharedAssets with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Renderer_SharedAssets",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_SharedAssets with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_SharedAssets {
  fn as_renderer_shared_assets(Self) -> Renderer_SharedAssets
}

///|
pub impl IsRenderer_SharedAssets for Renderer_SharedAssets with fn as_renderer_shared_assets(
  self,
) {
  self
}

///|
pub extend Renderer_SharedAssets with IsRenderer_SharedAssets::{
  as_renderer_shared_assets,
}

///|
pub impl @JavaLang.IsObject for Renderer_SharedAssets with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_SharedAssets with @JavaLang.IsObject::{as_object}

///|
let m_renderer_shared_assets__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$SharedAssets", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.SharedAssets#onDestroy()>
pub fn Renderer_SharedAssets::on_destroy(self : Renderer_SharedAssets) -> Unit {
  m_renderer_shared_assets__on_destroy.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Renderer_SharedAssets::cast(
  obj : T,
) -> Renderer_SharedAssets? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.Renderer$SharedAssets.onDestroy`.
pub fn Renderer_SharedAssets::implement(
  on_destroy : () -> Unit raise?,
) -> Renderer_SharedAssets raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/Renderer$SharedAssets"],
    (__sig, _args) => {
      if __sig == "onDestroy()V" {
        on_destroy()
        None
      } else {
        None
      }
    },
  )
  Renderer_SharedAssets::from_jobject(__proxy)
}
