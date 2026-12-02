/// Interface for receiving events about volume changes.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.VolumeCallback>
/// java: android.media.MediaRouter$VolumeCallback
pub struct MediaRouter_VolumeCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaRouter_VolumeCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaRouter_VolumeCallback with from_jobject(obj) {
  MediaRouter_VolumeCallback(obj)
}

pub impl @JniRuntime.JavaObject for MediaRouter_VolumeCallback with static_class_name() {
  Some(b"android/media/MediaRouter$VolumeCallback")
}

pub impl Eq for MediaRouter_VolumeCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaRouter_VolumeCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaRouter_VolumeCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaRouter_VolumeCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaRouter_VolumeCallback with Eq::{equal, not_equal}

pub extend MediaRouter_VolumeCallback with Hash::{hash_combine, hash}

pub extend MediaRouter_VolumeCallback with Show::{output, to_string}

pub impl @debug.Debug for MediaRouter_VolumeCallback with to_repr(self) {
  @debug.Repr::opaque_("MediaRouter_VolumeCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaRouter_VolumeCallback with @debug.Debug::{to_repr}

pub(open) trait IsMediaRouter_VolumeCallback {
  as_media_router_volume_callback(Self) -> MediaRouter_VolumeCallback
}

pub impl IsMediaRouter_VolumeCallback for MediaRouter_VolumeCallback with as_media_router_volume_callback(self) {
  self
}

pub extend MediaRouter_VolumeCallback with IsMediaRouter_VolumeCallback::{as_media_router_volume_callback}

pub impl @JavaLang.IsObject for MediaRouter_VolumeCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaRouter_VolumeCallback with @JavaLang.IsObject::{as_object}

let m_media_router_volume_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$VolumeCallback", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.VolumeCallback#VolumeCallback()>
pub fn MediaRouter_VolumeCallback::new() -> MediaRouter_VolumeCallback {
  let made = m_media_router_volume_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaRouter_VolumeCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRouter_VolumeCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_media_router_volume_callback__on_volume_set_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$VolumeCallback", b"onVolumeSetRequest", b"(Landroid/media/MediaRouter$RouteInfo;I)V", false)
/// Called when the volume for the route should be set to the given value
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.VolumeCallback#onVolumeSetRequest(android.media.MediaRouter.RouteInfo,%20int)>
pub fn[T : IsMediaRouter_RouteInfo] MediaRouter_VolumeCallback::on_volume_set_request(self : MediaRouter_VolumeCallback, info : T, volume : Int) -> Unit {
  let args = m_media_router_volume_callback__on_volume_set_request.borrow_args(2)
  let held0 = info.as_media_router_route_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, volume)
  m_media_router_volume_callback__on_volume_set_request.invoke_void(self.0, args)
  m_media_router_volume_callback__on_volume_set_request.release_args()
  @JniRuntime.keepalive(held0)
}

let m_media_router_volume_callback__on_volume_update_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$VolumeCallback", b"onVolumeUpdateRequest", b"(Landroid/media/MediaRouter$RouteInfo;I)V", false)
/// Called when the volume for the route should be increased or decreased.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.VolumeCallback#onVolumeUpdateRequest(android.media.MediaRouter.RouteInfo,%20int)>
pub fn[T : IsMediaRouter_RouteInfo] MediaRouter_VolumeCallback::on_volume_update_request(self : MediaRouter_VolumeCallback, info : T, direction : Int) -> Unit {
  let args = m_media_router_volume_callback__on_volume_update_request.borrow_args(2)
  let held0 = info.as_media_router_route_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  m_media_router_volume_callback__on_volume_update_request.invoke_void(self.0, args)
  m_media_router_volume_callback__on_volume_update_request.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] MediaRouter_VolumeCallback::cast(obj : T) -> MediaRouter_VolumeCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

