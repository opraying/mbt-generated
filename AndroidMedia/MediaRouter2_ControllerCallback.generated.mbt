///|
/// Callback for receiving `RoutingController` updates.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ControllerCallback>
/// java: android.media.MediaRouter2$ControllerCallback
pub struct MediaRouter2_ControllerCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ControllerCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ControllerCallback with fn from_jobject(
  obj,
) {
  MediaRouter2_ControllerCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ControllerCallback with fn static_class_name() {
  Some(b"android/media/MediaRouter2$ControllerCallback")
}

///|
pub impl Eq for MediaRouter2_ControllerCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2_ControllerCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2_ControllerCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2_ControllerCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2_ControllerCallback with Eq::{equal, not_equal}

///|
pub extend MediaRouter2_ControllerCallback with Hash::{hash_combine, hash}

///|
pub extend MediaRouter2_ControllerCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter2_ControllerCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter2_ControllerCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter2_ControllerCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter2_ControllerCallback {
  fn as_media_router2_controller_callback(Self) -> MediaRouter2_ControllerCallback
}

///|
pub impl IsMediaRouter2_ControllerCallback for MediaRouter2_ControllerCallback with fn as_media_router2_controller_callback(
  self,
) {
  self
}

///|
pub extend MediaRouter2_ControllerCallback with IsMediaRouter2_ControllerCallback::{
  as_media_router2_controller_callback,
}

///|
pub impl @JavaLang.IsObject for MediaRouter2_ControllerCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2_ControllerCallback with @JavaLang.IsObject::{as_object}

///|
let m_media_router2_controller_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$ControllerCallback", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ControllerCallback#ControllerCallback()>
pub fn MediaRouter2_ControllerCallback::new() -> MediaRouter2_ControllerCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_media_router2_controller_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaRouter2_ControllerCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRouter2_ControllerCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaRouter2_ControllerCallback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_controller_callback__on_controller_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$ControllerCallback", b"onControllerUpdated", b"(Landroid/media/MediaRouter2$RoutingController;)V",
  false,
)

///|
/// Called when a controller is updated.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ControllerCallback#onControllerUpdated(android.media.MediaRouter2.RoutingController)>
pub fn[T : IsMediaRouter2_RoutingController] MediaRouter2_ControllerCallback::on_controller_updated(
  self : MediaRouter2_ControllerCallback,
  controller : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_controller_callback__on_controller_updated.invoke_void_obj(
    self.0,
    controller.as_media_router2_routing_controller().as_jobject(),
  )
}

///|
pub fn MediaRouter2_ControllerCallback::on_controller_updated_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2_ControllerCallback::cast(
  obj : T,
) -> MediaRouter2_ControllerCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
