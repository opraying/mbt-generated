///|
/// Threshold values that are sent with `Transaction#setTrustedPresentationCallback(SurfaceControl,` TrustedPresentationThresholds, Executor, Consumer)}
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.TrustedPresentationThresholds>
/// java: android.view.SurfaceControl$TrustedPresentationThresholds
pub struct SurfaceControl_TrustedPresentationThresholds(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TrustedPresentationThresholds with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TrustedPresentationThresholds with fn from_jobject(
  obj,
) {
  SurfaceControl_TrustedPresentationThresholds(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TrustedPresentationThresholds with fn static_class_name() {
  Some(b"android/view/SurfaceControl$TrustedPresentationThresholds")
}

///|
pub impl Eq for SurfaceControl_TrustedPresentationThresholds with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceControl_TrustedPresentationThresholds with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceControl_TrustedPresentationThresholds with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceControl_TrustedPresentationThresholds with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceControl_TrustedPresentationThresholds with Eq::{
  equal,
  not_equal,
}

///|
pub extend SurfaceControl_TrustedPresentationThresholds with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SurfaceControl_TrustedPresentationThresholds with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SurfaceControl_TrustedPresentationThresholds with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SurfaceControl_TrustedPresentationThresholds",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceControl_TrustedPresentationThresholds with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSurfaceControl_TrustedPresentationThresholds {
  fn as_surface_control_trusted_presentation_thresholds(Self) -> SurfaceControl_TrustedPresentationThresholds
}

///|
pub impl IsSurfaceControl_TrustedPresentationThresholds for SurfaceControl_TrustedPresentationThresholds with fn as_surface_control_trusted_presentation_thresholds(
  self,
) {
  self
}

///|
pub extend SurfaceControl_TrustedPresentationThresholds with IsSurfaceControl_TrustedPresentationThresholds::{
  as_surface_control_trusted_presentation_thresholds,
}

///|
pub impl @JavaLang.IsObject for SurfaceControl_TrustedPresentationThresholds with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceControl_TrustedPresentationThresholds with @JavaLang.IsObject::{
  as_object,
}

///|
let m_surface_control_trusted_presentation_thresholds__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$TrustedPresentationThresholds", b"<init>", b"(FFI)V",
  false,
)

///|
/// Creates a TrustedPresentationThresholds that's used when calling `Transaction#setTrustedPresentationCallback(SurfaceControl,` TrustedPresentationThresholds, Executor, Consumer)}
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.TrustedPresentationThresholds#TrustedPresentationThresholds(float,%20float,%20int)>
pub fn SurfaceControl_TrustedPresentationThresholds::new(
  min_alpha : Float,
  min_fraction_rendered : Float,
  stability_requirement_ms : Int32,
) -> SurfaceControl_TrustedPresentationThresholds raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_surface_control_trusted_presentation_thresholds__new.borrow_args(
    3,
  )
  args.set_f32(0, min_alpha)
  args.set_f32(1, min_fraction_rendered)
  args.set_i32(2, stability_requirement_ms)
  let made = m_surface_control_trusted_presentation_thresholds__new.invoke_new(
    args,
  )
  m_surface_control_trusted_presentation_thresholds__new.release_args()
  match made {
    Some(obj) => SurfaceControl_TrustedPresentationThresholds::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_TrustedPresentationThresholds::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn SurfaceControl_TrustedPresentationThresholds::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceControl_TrustedPresentationThresholds::cast(
  obj : T,
) -> SurfaceControl_TrustedPresentationThresholds? {
  @JniRuntime.cast(obj.as_jobject())
}
