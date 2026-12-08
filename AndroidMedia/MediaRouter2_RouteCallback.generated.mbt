///|
/// Callback for receiving events about media route discovery.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RouteCallback>
/// java: android.media.MediaRouter2$RouteCallback
pub struct MediaRouter2_RouteCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_RouteCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_RouteCallback with fn from_jobject(
  obj,
) {
  MediaRouter2_RouteCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_RouteCallback with fn static_class_name() {
  Some(b"android/media/MediaRouter2$RouteCallback")
}

///|
pub impl Eq for MediaRouter2_RouteCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2_RouteCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2_RouteCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2_RouteCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2_RouteCallback with Eq::{equal, not_equal}

///|
pub extend MediaRouter2_RouteCallback with Hash::{hash_combine, hash}

///|
pub extend MediaRouter2_RouteCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter2_RouteCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter2_RouteCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter2_RouteCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter2_RouteCallback {
  fn as_media_router2_route_callback(Self) -> MediaRouter2_RouteCallback
}

///|
pub impl IsMediaRouter2_RouteCallback for MediaRouter2_RouteCallback with fn as_media_router2_route_callback(
  self,
) {
  self
}

///|
pub extend MediaRouter2_RouteCallback with IsMediaRouter2_RouteCallback::{
  as_media_router2_route_callback,
}

///|
pub impl @JavaLang.IsObject for MediaRouter2_RouteCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2_RouteCallback with @JavaLang.IsObject::{as_object}

///|
let m_media_router2_route_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RouteCallback", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RouteCallback#RouteCallback()>
pub fn MediaRouter2_RouteCallback::new() -> MediaRouter2_RouteCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_media_router2_route_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaRouter2_RouteCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRouter2_RouteCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaRouter2_RouteCallback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_route_callback__on_routes_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RouteCallback", b"onRoutesAdded", b"(Ljava/util/List;)V",
  false,
)

///|
/// Called when routes are added.
/// signature: (Ljava/util/List<Landroid/media/MediaRoute2Info;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RouteCallback#onRoutesAdded(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaRouter2_RouteCallback::on_routes_added(
  self : MediaRouter2_RouteCallback,
  routes : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_route_callback__on_routes_added.invoke_void_obj(
    self.0,
    routes.as_list().as_jobject(),
  )
}

///|
pub fn MediaRouter2_RouteCallback::on_routes_added_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_route_callback__on_routes_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RouteCallback", b"onRoutesChanged", b"(Ljava/util/List;)V",
  false,
)

///|
/// Called when the properties of one or more existing routes are changed.
/// signature: (Ljava/util/List<Landroid/media/MediaRoute2Info;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RouteCallback#onRoutesChanged(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaRouter2_RouteCallback::on_routes_changed(
  self : MediaRouter2_RouteCallback,
  routes : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_route_callback__on_routes_changed.invoke_void_obj(
    self.0,
    routes.as_list().as_jobject(),
  )
}

///|
pub fn MediaRouter2_RouteCallback::on_routes_changed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_route_callback__on_routes_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RouteCallback", b"onRoutesRemoved", b"(Ljava/util/List;)V",
  false,
)

///|
/// Called when routes are removed.
/// signature: (Ljava/util/List<Landroid/media/MediaRoute2Info;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RouteCallback#onRoutesRemoved(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaRouter2_RouteCallback::on_routes_removed(
  self : MediaRouter2_RouteCallback,
  routes : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_route_callback__on_routes_removed.invoke_void_obj(
    self.0,
    routes.as_list().as_jobject(),
  )
}

///|
pub fn MediaRouter2_RouteCallback::on_routes_removed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_route_callback__on_routes_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RouteCallback", b"onRoutesUpdated", b"(Ljava/util/List;)V",
  false,
)

///|
/// Called when the route list is updated, which can happen when routes are added, removed, or modified.
/// signature: (Ljava/util/List<Landroid/media/MediaRoute2Info;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RouteCallback#onRoutesUpdated(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaRouter2_RouteCallback::on_routes_updated(
  self : MediaRouter2_RouteCallback,
  routes : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_media_router2_route_callback__on_routes_updated.invoke_void_obj(
    self.0,
    routes.as_list().as_jobject(),
  )
}

///|
pub fn MediaRouter2_RouteCallback::on_routes_updated_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2_RouteCallback::cast(
  obj : T,
) -> MediaRouter2_RouteCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
