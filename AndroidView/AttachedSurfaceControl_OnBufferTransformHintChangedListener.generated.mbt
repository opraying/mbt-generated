///|
/// Buffer transform hint change listener.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl.OnBufferTransformHintChangedListener>
/// java: android.view.AttachedSurfaceControl$OnBufferTransformHintChangedListener
pub struct AttachedSurfaceControl_OnBufferTransformHintChangedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn from_jobject(
  obj,
) {
  AttachedSurfaceControl_OnBufferTransformHintChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn static_class_name() {
  Some(
    b"android/view/AttachedSurfaceControl$OnBufferTransformHintChangedListener",
  )
}

///|
pub impl Eq for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AttachedSurfaceControl_OnBufferTransformHintChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AttachedSurfaceControl_OnBufferTransformHintChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AttachedSurfaceControl_OnBufferTransformHintChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AttachedSurfaceControl_OnBufferTransformHintChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AttachedSurfaceControl_OnBufferTransformHintChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AttachedSurfaceControl_OnBufferTransformHintChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAttachedSurfaceControl_OnBufferTransformHintChangedListener {
  fn as_attached_surface_control_on_buffer_transform_hint_changed_listener(Self) -> AttachedSurfaceControl_OnBufferTransformHintChangedListener
}

///|
pub impl IsAttachedSurfaceControl_OnBufferTransformHintChangedListener for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn as_attached_surface_control_on_buffer_transform_hint_changed_listener(
  self,
) {
  self
}

///|
pub extend AttachedSurfaceControl_OnBufferTransformHintChangedListener with IsAttachedSurfaceControl_OnBufferTransformHintChangedListener::{
  as_attached_surface_control_on_buffer_transform_hint_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AttachedSurfaceControl_OnBufferTransformHintChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AttachedSurfaceControl_OnBufferTransformHintChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_attached_surface_control_on_buffer_transform_hint_changed_listener__on_buffer_transform_hint_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl$OnBufferTransformHintChangedListener", b"onBufferTransformHintChanged",
  b"(I)V", false,
)

///|
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl.OnBufferTransformHintChangedListener#onBufferTransformHintChanged(int)>
pub fn AttachedSurfaceControl_OnBufferTransformHintChangedListener::on_buffer_transform_hint_changed(
  self : AttachedSurfaceControl_OnBufferTransformHintChangedListener,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  m_attached_surface_control_on_buffer_transform_hint_changed_listener__on_buffer_transform_hint_changed.invoke_void_i32(
    self.0,
    hint,
  )
}

///|
pub fn AttachedSurfaceControl_OnBufferTransformHintChangedListener::on_buffer_transform_hint_changed_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
pub fn[T : @JniRuntime.JavaObject] AttachedSurfaceControl_OnBufferTransformHintChangedListener::cast(
  obj : T,
) -> AttachedSurfaceControl_OnBufferTransformHintChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.AttachedSurfaceControl$OnBufferTransformHintChangedListener.onBufferTransformHintChanged`.
pub fn AttachedSurfaceControl_OnBufferTransformHintChangedListener::implement(
  on_buffer_transform_hint_changed : (Int32) -> Unit raise?,
) -> AttachedSurfaceControl_OnBufferTransformHintChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"android/view/AttachedSurfaceControl$OnBufferTransformHintChangedListener",
    ],
    (__sig, __args) => {
      if __sig == "onBufferTransformHintChanged(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_buffer_transform_hint_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AttachedSurfaceControl_OnBufferTransformHintChangedListener::from_jobject(
    __proxy,
  )
}
