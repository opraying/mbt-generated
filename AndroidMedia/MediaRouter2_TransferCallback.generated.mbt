///|
/// Callback for receiving events on media transfer.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.TransferCallback>
/// java: android.media.MediaRouter2$TransferCallback
pub struct MediaRouter2_TransferCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_TransferCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_TransferCallback with fn from_jobject(
  obj,
) {
  MediaRouter2_TransferCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_TransferCallback with fn static_class_name() {
  Some(b"android/media/MediaRouter2$TransferCallback")
}

///|
pub impl Eq for MediaRouter2_TransferCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2_TransferCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2_TransferCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2_TransferCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2_TransferCallback with Eq::{equal, not_equal}

///|
pub extend MediaRouter2_TransferCallback with Hash::{hash_combine, hash}

///|
pub extend MediaRouter2_TransferCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter2_TransferCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter2_TransferCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter2_TransferCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter2_TransferCallback {
  fn as_media_router2_transfer_callback(Self) -> MediaRouter2_TransferCallback
}

///|
pub impl IsMediaRouter2_TransferCallback for MediaRouter2_TransferCallback with fn as_media_router2_transfer_callback(
  self,
) {
  self
}

///|
pub extend MediaRouter2_TransferCallback with IsMediaRouter2_TransferCallback::{
  as_media_router2_transfer_callback,
}

///|
pub impl @JavaLang.IsObject for MediaRouter2_TransferCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2_TransferCallback with @JavaLang.IsObject::{as_object}

///|
let m_media_router2_transfer_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$TransferCallback", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.TransferCallback#TransferCallback()>
pub fn MediaRouter2_TransferCallback::new() -> MediaRouter2_TransferCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_media_router2_transfer_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaRouter2_TransferCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRouter2_TransferCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaRouter2_TransferCallback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_transfer_callback__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$TransferCallback", b"onStop", b"(Landroid/media/MediaRouter2$RoutingController;)V",
  false,
)

///|
/// Called when a media routing stops.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.TransferCallback#onStop(android.media.MediaRouter2.RoutingController)>
pub fn[T : IsMediaRouter2_RoutingController] MediaRouter2_TransferCallback::on_stop(
  self : MediaRouter2_TransferCallback,
  controller : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_transfer_callback__on_stop.invoke_void_obj(
    self.0,
    controller.as_media_router2_routing_controller().as_jobject(),
  )
}

///|
pub fn MediaRouter2_TransferCallback::on_stop_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_transfer_callback__on_transfer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$TransferCallback", b"onTransfer", b"(Landroid/media/MediaRouter2$RoutingController;Landroid/media/MediaRouter2$RoutingController;)V",
  false,
)

///|
/// Called when a media is transferred between two different routing controllers.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.TransferCallback#onTransfer(android.media.MediaRouter2.RoutingController,%20android.media.MediaRouter2.RoutingController)>
pub fn[
  T0 : IsMediaRouter2_RoutingController,
  T1 : IsMediaRouter2_RoutingController,
] MediaRouter2_TransferCallback::on_transfer(
  self : MediaRouter2_TransferCallback,
  old_controller : T0,
  new_controller : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_transfer_callback__on_transfer.invoke_void_obj_obj(
    self.0,
    old_controller.as_media_router2_routing_controller().as_jobject(),
    new_controller.as_media_router2_routing_controller().as_jobject(),
  )
}

///|
pub fn MediaRouter2_TransferCallback::on_transfer_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_transfer_callback__on_transfer_failure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$TransferCallback", b"onTransferFailure", b"(Landroid/media/MediaRoute2Info;)V",
  false,
)

///|
/// Called when `#transferTo(MediaRoute2Info)` failed.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.TransferCallback#onTransferFailure(android.media.MediaRoute2Info)>
pub fn[T : IsMediaRoute2Info] MediaRouter2_TransferCallback::on_transfer_failure(
  self : MediaRouter2_TransferCallback,
  requested_route : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_transfer_callback__on_transfer_failure.invoke_void_obj(
    self.0,
    requested_route.as_media_route2info().as_jobject(),
  )
}

///|
pub fn MediaRouter2_TransferCallback::on_transfer_failure_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2_TransferCallback::cast(
  obj : T,
) -> MediaRouter2_TransferCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
