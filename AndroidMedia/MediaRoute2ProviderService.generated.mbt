///|
/// Base class for media route provider services.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService>
/// java: android.media.MediaRoute2ProviderService
pub struct MediaRoute2ProviderService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRoute2ProviderService with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRoute2ProviderService with fn from_jobject(
  obj,
) {
  MediaRoute2ProviderService(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRoute2ProviderService with fn static_class_name() {
  Some(b"android/media/MediaRoute2ProviderService")
}

///|
pub impl Eq for MediaRoute2ProviderService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRoute2ProviderService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRoute2ProviderService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRoute2ProviderService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRoute2ProviderService with Eq::{equal, not_equal}

///|
pub extend MediaRoute2ProviderService with Hash::{hash_combine, hash}

///|
pub extend MediaRoute2ProviderService with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRoute2ProviderService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRoute2ProviderService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRoute2ProviderService with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRoute2ProviderService {
  fn as_media_route2provider_service(Self) -> MediaRoute2ProviderService
}

///|
pub impl IsMediaRoute2ProviderService for MediaRoute2ProviderService with fn as_media_route2provider_service(
  self,
) {
  self
}

///|
pub extend MediaRoute2ProviderService with IsMediaRoute2ProviderService::{
  as_media_route2provider_service,
}

///|
pub fn MediaRoute2ProviderService::as_service(
  self : MediaRoute2ProviderService,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @AndroidContent.IsComponentCallbacks for MediaRoute2ProviderService with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend MediaRoute2ProviderService with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for MediaRoute2ProviderService with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend MediaRoute2ProviderService with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for MediaRoute2ProviderService with fn as_context(
  self,
) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend MediaRoute2ProviderService with @AndroidContent.IsContext::{
  as_context,
}

///|
pub impl @AndroidContent.IsContextWrapper for MediaRoute2ProviderService with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend MediaRoute2ProviderService with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @JavaLang.IsObject for MediaRoute2ProviderService with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRoute2ProviderService with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#REASON_INVALID_COMMAND>
pub const MediaRoute2ProviderService_REASON_INVALID_COMMAND : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#REASON_NETWORK_ERROR>
pub const MediaRoute2ProviderService_REASON_NETWORK_ERROR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#REASON_REJECTED>
pub const MediaRoute2ProviderService_REASON_REJECTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#REASON_ROUTE_NOT_AVAILABLE>
pub const MediaRoute2ProviderService_REASON_ROUTE_NOT_AVAILABLE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#REASON_UNKNOWN_ERROR>
pub const MediaRoute2ProviderService_REASON_UNKNOWN_ERROR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#REQUEST_ID_NONE>
pub const MediaRoute2ProviderService_REQUEST_ID_NONE : Int64 = 0L

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#SERVICE_INTERFACE>
pub const MediaRoute2ProviderService_SERVICE_INTERFACE : String = "android.media.MediaRoute2ProviderService"

///|
let m_media_route2provider_service__all_session_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"getAllSessionInfo", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of `RoutingSessionInfo session info` that the provider service maintains.
/// signature: ()Ljava/util/List<Landroid/media/RoutingSessionInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#getAllSessionInfo()>
pub fn MediaRoute2ProviderService::all_session_info(
  self : MediaRoute2ProviderService,
) -> @JavaUtil.List[RoutingSessionInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2provider_service__all_session_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2ProviderService::all_session_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__get_session_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"getSessionInfo", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo;",
  false,
)

///|
/// Gets information of the session with the given id.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#getSessionInfo(java.lang.String)>
pub fn MediaRoute2ProviderService::get_session_info(
  self : MediaRoute2ProviderService,
  session_id : String,
) -> RoutingSessionInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__get_session_info.borrow_args(1)
  args.set_string(0, session_id)
  let value = m_media_route2provider_service__get_session_info.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_route2provider_service__get_session_info.release_args()
  match value {
    None => None
    Some(obj) => Some(RoutingSessionInfo::from_jobject(obj))
  }
}

///|
pub fn MediaRoute2ProviderService::get_session_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#MediaRoute2ProviderService()>
pub fn MediaRoute2ProviderService::new() -> MediaRoute2ProviderService raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_media_route2provider_service__new.invoke_new_0()
  match made {
    Some(obj) => MediaRoute2ProviderService::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRoute2ProviderService::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaRoute2ProviderService::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__notify_request_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"notifyRequestFailed", b"(JI)V",
  false,
)

///|
/// Notifies to the client that the request has failed.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#notifyRequestFailed(long,%20int)>
pub fn MediaRoute2ProviderService::notify_request_failed(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  reason : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__notify_request_failed.borrow_args(
    2,
  )
  args.set_i64(0, request_id)
  args.set_i32(1, reason)
  m_media_route2provider_service__notify_request_failed.invoke_void(
    self.0,
    args,
  )
  m_media_route2provider_service__notify_request_failed.release_args()
}

///|
pub fn MediaRoute2ProviderService::notify_request_failed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__notify_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"notifyRoutes", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// Updates routes of the provider and notifies the system media router service.
/// signature: (Ljava/util/Collection<Landroid/media/MediaRoute2Info;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#notifyRoutes(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] MediaRoute2ProviderService::notify_routes(
  self : MediaRoute2ProviderService,
  routes : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_route2provider_service__notify_routes.invoke_void_obj(
    self.0,
    routes.as_collection().as_jobject(),
  )
}

///|
pub fn MediaRoute2ProviderService::notify_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__notify_session_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"notifySessionCreated", b"(JLandroid/media/RoutingSessionInfo;)V",
  false,
)

///|
/// Notifies clients of that the session is created and ready for use.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#notifySessionCreated(long,%20android.media.RoutingSessionInfo)>
pub fn[T : IsRoutingSessionInfo] MediaRoute2ProviderService::notify_session_created(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  session_info : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__notify_session_created.borrow_args(
    2,
  )
  args.set_i64(0, request_id)
  let held1 = session_info.as_routing_session_info().as_jobject()
  args.set_obj(1, held1)
  m_media_route2provider_service__notify_session_created.invoke_void(
    self.0,
    args,
  )
  m_media_route2provider_service__notify_session_created.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn MediaRoute2ProviderService::notify_session_created_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__notify_session_released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"notifySessionReleased", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Notifies that the session is released.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#notifySessionReleased(java.lang.String)>
pub fn MediaRoute2ProviderService::notify_session_released(
  self : MediaRoute2ProviderService,
  session_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__notify_session_released.borrow_args(
    1,
  )
  args.set_string(0, session_id)
  m_media_route2provider_service__notify_session_released.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_route2provider_service__notify_session_released.release_args()
}

///|
pub fn MediaRoute2ProviderService::notify_session_released_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__notify_session_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"notifySessionUpdated", b"(Landroid/media/RoutingSessionInfo;)V",
  false,
)

///|
/// Notifies the existing session is updated.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#notifySessionUpdated(android.media.RoutingSessionInfo)>
pub fn[T : IsRoutingSessionInfo] MediaRoute2ProviderService::notify_session_updated(
  self : MediaRoute2ProviderService,
  session_info : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_route2provider_service__notify_session_updated.invoke_void_obj(
    self.0,
    session_info.as_routing_session_info().as_jobject(),
  )
}

///|
pub fn MediaRoute2ProviderService::notify_session_updated_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onBind", b"(Landroid/content/Intent;)Landroid/os/IBinder;",
  false,
)

///|
/// If overriding this method, call through to the super method for any unknown actions.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onBind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::on_bind(
  self : MediaRoute2ProviderService,
  intent : T,
) -> @AndroidOs.IBinder? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2provider_service__on_bind.invoke_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
pub fn MediaRoute2ProviderService::on_bind_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_create_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onCreateSession", b"(JLjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when the service receives a request to create a session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onCreateSession(long,%20java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaRoute2ProviderService::on_create_session(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  package_name : String,
  route_id : String,
  session_hints : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__on_create_session.borrow_args(4)
  args.set_i64(0, request_id)
  args.set_string(1, package_name)
  args.set_string(2, route_id)
  let held3 = match session_hints {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_media_route2provider_service__on_create_session.invoke_void(self.0, args)
  args.drop_locals()
  m_media_route2provider_service__on_create_session.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn MediaRoute2ProviderService::on_create_session_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_deselect_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onDeselectRoute", b"(JLjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Called when a client requests deselecting a route from the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onDeselectRoute(long,%20java.lang.String,%20java.lang.String)>
pub fn MediaRoute2ProviderService::on_deselect_route(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  session_id : String,
  route_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__on_deselect_route.borrow_args(3)
  args.set_i64(0, request_id)
  args.set_string(1, session_id)
  args.set_string(2, route_id)
  m_media_route2provider_service__on_deselect_route.invoke_void(self.0, args)
  args.drop_locals()
  m_media_route2provider_service__on_deselect_route.release_args()
}

///|
pub fn MediaRoute2ProviderService::on_deselect_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_discovery_preference_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onDiscoveryPreferenceChanged", b"(Landroid/media/RouteDiscoveryPreference;)V",
  false,
)

///|
/// Called when the `RouteDiscoveryPreference discovery preference` has changed.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onDiscoveryPreferenceChanged(android.media.RouteDiscoveryPreference)>
pub fn[T : IsRouteDiscoveryPreference] MediaRoute2ProviderService::on_discovery_preference_changed(
  self : MediaRoute2ProviderService,
  preference : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_route2provider_service__on_discovery_preference_changed.invoke_void_obj(
    self.0,
    preference.as_route_discovery_preference().as_jobject(),
  )
}

///|
pub fn MediaRoute2ProviderService::on_discovery_preference_changed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_release_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onReleaseSession", b"(JLjava/lang/String;)V",
  false,
)

///|
/// Called when the session should be released.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onReleaseSession(long,%20java.lang.String)>
pub fn MediaRoute2ProviderService::on_release_session(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  session_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__on_release_session.borrow_args(2)
  args.set_i64(0, request_id)
  args.set_string(1, session_id)
  m_media_route2provider_service__on_release_session.invoke_void(self.0, args)
  args.drop_locals()
  m_media_route2provider_service__on_release_session.release_args()
}

///|
pub fn MediaRoute2ProviderService::on_release_session_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_select_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onSelectRoute", b"(JLjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Called when a client requests selecting a route for the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onSelectRoute(long,%20java.lang.String,%20java.lang.String)>
pub fn MediaRoute2ProviderService::on_select_route(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  session_id : String,
  route_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__on_select_route.borrow_args(3)
  args.set_i64(0, request_id)
  args.set_string(1, session_id)
  args.set_string(2, route_id)
  m_media_route2provider_service__on_select_route.invoke_void(self.0, args)
  args.drop_locals()
  m_media_route2provider_service__on_select_route.release_args()
}

///|
pub fn MediaRoute2ProviderService::on_select_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_set_route_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onSetRouteVolume", b"(JLjava/lang/String;I)V",
  false,
)

///|
/// Called when a volume setting is requested on a route of the provider
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onSetRouteVolume(long,%20java.lang.String,%20int)>
pub fn MediaRoute2ProviderService::on_set_route_volume(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  route_id : String,
  volume : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__on_set_route_volume.borrow_args(3)
  args.set_i64(0, request_id)
  args.set_string(1, route_id)
  args.set_i32(2, volume)
  m_media_route2provider_service__on_set_route_volume.invoke_void(self.0, args)
  args.drop_locals()
  m_media_route2provider_service__on_set_route_volume.release_args()
}

///|
pub fn MediaRoute2ProviderService::on_set_route_volume_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_set_session_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onSetSessionVolume", b"(JLjava/lang/String;I)V",
  false,
)

///|
/// Called when `MediaRouter2.RoutingController#setVolume(int)` is called on a routing session of the provider
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onSetSessionVolume(long,%20java.lang.String,%20int)>
pub fn MediaRoute2ProviderService::on_set_session_volume(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  session_id : String,
  volume : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__on_set_session_volume.borrow_args(
    3,
  )
  args.set_i64(0, request_id)
  args.set_string(1, session_id)
  args.set_i32(2, volume)
  m_media_route2provider_service__on_set_session_volume.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_route2provider_service__on_set_session_volume.release_args()
}

///|
pub fn MediaRoute2ProviderService::on_set_session_volume_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2provider_service__on_transfer_to_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2ProviderService", b"onTransferToRoute", b"(JLjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Called when a client requests transferring a session to a route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2ProviderService#onTransferToRoute(long,%20java.lang.String,%20java.lang.String)>
pub fn MediaRoute2ProviderService::on_transfer_to_route(
  self : MediaRoute2ProviderService,
  request_id : Int64,
  session_id : String,
  route_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2provider_service__on_transfer_to_route.borrow_args(3)
  args.set_i64(0, request_id)
  args.set_string(1, session_id)
  args.set_string(2, route_id)
  m_media_route2provider_service__on_transfer_to_route.invoke_void(self.0, args)
  args.drop_locals()
  m_media_route2provider_service__on_transfer_to_route.release_args()
}

///|
pub fn MediaRoute2ProviderService::on_transfer_to_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRoute2ProviderService::cast(
  obj : T,
) -> MediaRoute2ProviderService? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn MediaRoute2ProviderService::base_context(
  self : MediaRoute2ProviderService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAssets()>
pub fn MediaRoute2ProviderService::assets(
  self : MediaRoute2ProviderService,
) -> @AndroidContentRes.AssetManager {
  self.as_context_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getResources()>
pub fn MediaRoute2ProviderService::resources(
  self : MediaRoute2ProviderService,
) -> @AndroidContentRes.Resources {
  self.as_context_wrapper().resources()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn MediaRoute2ProviderService::content_resolver(
  self : MediaRoute2ProviderService,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn MediaRoute2ProviderService::main_looper(
  self : MediaRoute2ProviderService,
) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn MediaRoute2ProviderService::main_executor(
  self : MediaRoute2ProviderService,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn MediaRoute2ProviderService::application_context(
  self : MediaRoute2ProviderService,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setTheme(int)>
pub fn MediaRoute2ProviderService::set_theme(
  self : MediaRoute2ProviderService,
  resid : Int32,
) -> Unit {
  self.as_context_wrapper().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getTheme()>
pub fn MediaRoute2ProviderService::theme(
  self : MediaRoute2ProviderService,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn MediaRoute2ProviderService::class_loader(
  self : MediaRoute2ProviderService,
) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn MediaRoute2ProviderService::package_name(
  self : MediaRoute2ProviderService,
) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn MediaRoute2ProviderService::op_package_name(
  self : MediaRoute2ProviderService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn MediaRoute2ProviderService::attribution_tag(
  self : MediaRoute2ProviderService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn MediaRoute2ProviderService::params(
  self : MediaRoute2ProviderService,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn MediaRoute2ProviderService::package_resource_path(
  self : MediaRoute2ProviderService,
) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn MediaRoute2ProviderService::package_code_path(
  self : MediaRoute2ProviderService,
) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn MediaRoute2ProviderService::get_shared_preferences(
  self : MediaRoute2ProviderService,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] MediaRoute2ProviderService::move_shared_preferences_from(
  self : MediaRoute2ProviderService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn MediaRoute2ProviderService::delete_shared_preferences(
  self : MediaRoute2ProviderService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn MediaRoute2ProviderService::open_file_input(
  self : MediaRoute2ProviderService,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn MediaRoute2ProviderService::open_file_output(
  self : MediaRoute2ProviderService,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn MediaRoute2ProviderService::delete_file(
  self : MediaRoute2ProviderService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn MediaRoute2ProviderService::get_file_stream_path(
  self : MediaRoute2ProviderService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn MediaRoute2ProviderService::file_list(
  self : MediaRoute2ProviderService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn MediaRoute2ProviderService::data_dir(
  self : MediaRoute2ProviderService,
) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn MediaRoute2ProviderService::files_dir(
  self : MediaRoute2ProviderService,
) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn MediaRoute2ProviderService::no_backup_files_dir(
  self : MediaRoute2ProviderService,
) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn MediaRoute2ProviderService::get_external_files_dir(
  self : MediaRoute2ProviderService,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn MediaRoute2ProviderService::get_external_files_dirs(
  self : MediaRoute2ProviderService,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn MediaRoute2ProviderService::obb_dir(
  self : MediaRoute2ProviderService,
) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn MediaRoute2ProviderService::obb_dirs(
  self : MediaRoute2ProviderService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn MediaRoute2ProviderService::cache_dir(
  self : MediaRoute2ProviderService,
) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn MediaRoute2ProviderService::code_cache_dir(
  self : MediaRoute2ProviderService,
) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn MediaRoute2ProviderService::external_cache_dir(
  self : MediaRoute2ProviderService,
) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn MediaRoute2ProviderService::external_cache_dirs(
  self : MediaRoute2ProviderService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn MediaRoute2ProviderService::external_media_dirs(
  self : MediaRoute2ProviderService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn MediaRoute2ProviderService::get_dir(
  self : MediaRoute2ProviderService,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] MediaRoute2ProviderService::move_database_from(
  self : MediaRoute2ProviderService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn MediaRoute2ProviderService::delete_database(
  self : MediaRoute2ProviderService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn MediaRoute2ProviderService::get_database_path(
  self : MediaRoute2ProviderService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn MediaRoute2ProviderService::database_list(
  self : MediaRoute2ProviderService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn MediaRoute2ProviderService::wallpaper(
  self : MediaRoute2ProviderService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn MediaRoute2ProviderService::peek_wallpaper(
  self : MediaRoute2ProviderService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn MediaRoute2ProviderService::wallpaper_desired_minimum_width(
  self : MediaRoute2ProviderService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn MediaRoute2ProviderService::wallpaper_desired_minimum_height(
  self : MediaRoute2ProviderService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] MediaRoute2ProviderService::set_wallpaper(
  self : MediaRoute2ProviderService,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] MediaRoute2ProviderService::set_wallpaper_input_stream(
  self : MediaRoute2ProviderService,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn MediaRoute2ProviderService::clear_wallpaper(
  self : MediaRoute2ProviderService,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::start_activity(
  self : MediaRoute2ProviderService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().start_activity(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] MediaRoute2ProviderService::start_activity_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_context_wrapper().start_activity_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[])>
pub fn MediaRoute2ProviderService::start_activities(
  self : MediaRoute2ProviderService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_context_wrapper().start_activities(intents)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaRoute2ProviderService::start_activities_bundle(
  self : MediaRoute2ProviderService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_context_wrapper().start_activities_bundle(intents, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] MediaRoute2ProviderService::start_intent_sender(
  self : MediaRoute2ProviderService,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T1 : @AndroidContent.IsIntent,
  T5 : @AndroidOs.IsBundle,
] MediaRoute2ProviderService::start_intent_sender_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender_bundle(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::send_broadcast(
  self : MediaRoute2ProviderService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::send_broadcast_string(
  self : MediaRoute2ProviderService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] MediaRoute2ProviderService::send_broadcast_string_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_broadcast_string_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::send_ordered_broadcast(
  self : MediaRoute2ProviderService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] MediaRoute2ProviderService::send_ordered_broadcast_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] MediaRoute2ProviderService::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, result_receiver, scheduler, initial_code, initial_data,
    initial_extras,
  )
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] MediaRoute2ProviderService::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, options, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] MediaRoute2ProviderService::send_broadcast_as_user(
  self : MediaRoute2ProviderService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] MediaRoute2ProviderService::send_broadcast_as_user_string(
  self : MediaRoute2ProviderService,
  intent : T0,
  user : T1,
  receiver_permission : String,
) -> Unit {
  self
  .as_context_wrapper()
  .send_broadcast_as_user_string(intent, user, receiver_permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] MediaRoute2ProviderService::send_ordered_broadcast_as_user(
  self : MediaRoute2ProviderService,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_as_user(
    intent, user, receiver_permission, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] MediaRoute2ProviderService::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, receiver_app_op, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20int,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T4 : @AndroidContent.IsBroadcastReceiver,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
  T8 : @AndroidOs.IsBundle,
] MediaRoute2ProviderService::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  initial_code : Int32,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T4?,
  scheduler : T5?,
  initial_data : String?,
  initial_extras : T7?,
  options : T8?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
    intent, initial_code, receiver_permission, receiver_app_op, result_receiver,
    scheduler, initial_data, initial_extras, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::send_sticky_broadcast(
  self : MediaRoute2ProviderService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] MediaRoute2ProviderService::send_sticky_broadcast_bundle(
  self : MediaRoute2ProviderService,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().send_sticky_broadcast_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] MediaRoute2ProviderService::send_sticky_ordered_broadcast(
  self : MediaRoute2ProviderService,
  intent : T0,
  result_receiver : T1?,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast(
    intent, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::remove_sticky_broadcast(
  self : MediaRoute2ProviderService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] MediaRoute2ProviderService::send_sticky_broadcast_as_user(
  self : MediaRoute2ProviderService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] MediaRoute2ProviderService::send_sticky_ordered_broadcast_as_user(
  self : MediaRoute2ProviderService,
  intent : T0,
  user : T1,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast_as_user(
    intent, user, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] MediaRoute2ProviderService::remove_sticky_broadcast_as_user(
  self : MediaRoute2ProviderService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] MediaRoute2ProviderService::register_receiver(
  self : MediaRoute2ProviderService,
  receiver : T0?,
  filter : T1,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver(receiver, filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] MediaRoute2ProviderService::register_receiver_int(
  self : MediaRoute2ProviderService,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver_int(receiver, filter, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] MediaRoute2ProviderService::register_receiver_string_handler(
  self : MediaRoute2ProviderService,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler(
    receiver, filter, broadcast_permission, scheduler,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] MediaRoute2ProviderService::register_receiver_string_handler_int(
  self : MediaRoute2ProviderService,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler_int(
    receiver, filter, broadcast_permission, scheduler, flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : @AndroidContent.IsBroadcastReceiver] MediaRoute2ProviderService::unregister_receiver(
  self : MediaRoute2ProviderService,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::start_service(
  self : MediaRoute2ProviderService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::start_foreground_service(
  self : MediaRoute2ProviderService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::stop_service(
  self : MediaRoute2ProviderService,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] MediaRoute2ProviderService::bind_service(
  self : MediaRoute2ProviderService,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  self.as_context_wrapper().bind_service(service, conn, flags)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
] MediaRoute2ProviderService::bind_service_bind_service_flags(
  self : MediaRoute2ProviderService,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags(service, conn, flags)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] MediaRoute2ProviderService::bind_service_int_executor_service_connection(
  self : MediaRoute2ProviderService,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_int_executor_service_connection(service, flags, executor, conn)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] MediaRoute2ProviderService::bind_service_bind_service_flags_executor_service_connection(
  self : MediaRoute2ProviderService,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags_executor_service_connection(
    service, flags, executor, conn,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] MediaRoute2ProviderService::bind_isolated_service(
  self : MediaRoute2ProviderService,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_isolated_service(service, flags, instance_name, executor, conn)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T3 : @AndroidOs.IsUserHandle,
] MediaRoute2ProviderService::bind_service_as_user(
  self : MediaRoute2ProviderService,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().bind_service_as_user(service, conn, flags, user)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] MediaRoute2ProviderService::bind_service_as_user_bind_service_flags_user_handle(
  self : MediaRoute2ProviderService,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_as_user_bind_service_flags_user_handle(
    service, conn, flags, user,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : @AndroidContent.IsServiceConnection] MediaRoute2ProviderService::update_service_group(
  self : MediaRoute2ProviderService,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] MediaRoute2ProviderService::unbind_service(
  self : MediaRoute2ProviderService,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] MediaRoute2ProviderService::start_instrumentation(
  self : MediaRoute2ProviderService,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  self
  .as_context_wrapper()
  .start_instrumentation(class_name, profile_file, arguments)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemService(java.lang.String)>
pub fn MediaRoute2ProviderService::get_system_service(
  self : MediaRoute2ProviderService,
  name : String,
) -> @JavaLang.Object? {
  self.as_context_wrapper().get_system_service(name)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] MediaRoute2ProviderService::get_system_service_name(
  self : MediaRoute2ProviderService,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn MediaRoute2ProviderService::check_permission(
  self : MediaRoute2ProviderService,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn MediaRoute2ProviderService::check_calling_permission(
  self : MediaRoute2ProviderService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn MediaRoute2ProviderService::check_calling_or_self_permission(
  self : MediaRoute2ProviderService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn MediaRoute2ProviderService::check_self_permission(
  self : MediaRoute2ProviderService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn MediaRoute2ProviderService::enforce_permission(
  self : MediaRoute2ProviderService,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn MediaRoute2ProviderService::enforce_calling_permission(
  self : MediaRoute2ProviderService,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn MediaRoute2ProviderService::enforce_calling_or_self_permission(
  self : MediaRoute2ProviderService,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::grant_uri_permission(
  self : MediaRoute2ProviderService,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::revoke_uri_permission(
  self : MediaRoute2ProviderService,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::revoke_uri_permission_string_uri_int(
  self : MediaRoute2ProviderService,
  target_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self
  .as_context_wrapper()
  .revoke_uri_permission_string_uri_int(target_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::check_uri_permission(
  self : MediaRoute2ProviderService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_uri_permission(uri, pid, uid, mode_flags)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::check_content_uri_permission_full(
  self : MediaRoute2ProviderService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_content_uri_permission_full(uri, pid, uid, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] MediaRoute2ProviderService::check_uri_permissions(
  self : MediaRoute2ProviderService,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::check_calling_uri_permission(
  self : MediaRoute2ProviderService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] MediaRoute2ProviderService::check_calling_uri_permissions(
  self : MediaRoute2ProviderService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::check_calling_or_self_uri_permission(
  self : MediaRoute2ProviderService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] MediaRoute2ProviderService::check_calling_or_self_uri_permissions(
  self : MediaRoute2ProviderService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::check_uri_permission_string_string_int_int_int(
  self : MediaRoute2ProviderService,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_uri_permission_string_string_int_int_int(
    uri, read_permission, write_permission, pid, uid, mode_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::enforce_uri_permission(
  self : MediaRoute2ProviderService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission(uri, pid, uid, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::enforce_calling_uri_permission(
  self : MediaRoute2ProviderService,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::enforce_calling_or_self_uri_permission(
  self : MediaRoute2ProviderService,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2ProviderService::enforce_uri_permission_string_string_int_int_int_string(
  self : MediaRoute2ProviderService,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission_string_string_int_int_int_string(
    uri, read_permission, write_permission, pid, uid, mode_flags, message,
  )
}

///|
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] MediaRoute2ProviderService::revoke_self_permissions_on_kill(
  self : MediaRoute2ProviderService,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn MediaRoute2ProviderService::create_package_context(
  self : MediaRoute2ProviderService,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn MediaRoute2ProviderService::create_context_for_split(
  self : MediaRoute2ProviderService,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] MediaRoute2ProviderService::create_configuration_context(
  self : MediaRoute2ProviderService,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn MediaRoute2ProviderService::create_device_context(
  self : MediaRoute2ProviderService,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaRoute2ProviderService::create_window_context(
  self : MediaRoute2ProviderService,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] MediaRoute2ProviderService::create_context(
  self : MediaRoute2ProviderService,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn MediaRoute2ProviderService::create_attribution_context(
  self : MediaRoute2ProviderService,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn MediaRoute2ProviderService::attribution_source(
  self : MediaRoute2ProviderService,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn MediaRoute2ProviderService::is_restricted(
  self : MediaRoute2ProviderService,
) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn MediaRoute2ProviderService::device_id(
  self : MediaRoute2ProviderService,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] MediaRoute2ProviderService::register_device_id_change_listener(
  self : MediaRoute2ProviderService,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .register_device_id_change_listener(executor, listener)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] MediaRoute2ProviderService::unregister_device_id_change_listener(
  self : MediaRoute2ProviderService,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn MediaRoute2ProviderService::create_device_protected_storage_context(
  self : MediaRoute2ProviderService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn MediaRoute2ProviderService::is_device_protected_storage(
  self : MediaRoute2ProviderService,
) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn MediaRoute2ProviderService::is_ui_context(
  self : MediaRoute2ProviderService,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Add a new `ComponentCallbacks` to the base application of the Context, which will be called at the same times as the ComponentCallbacks methods of activities and other components are
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] MediaRoute2ProviderService::register_component_callbacks(
  self : MediaRoute2ProviderService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().register_component_callbacks(callback)
}

///|
/// Remove a `ComponentCallbacks` object that was previously registered with `#registerComponentCallbacks(ComponentCallbacks)`.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] MediaRoute2ProviderService::unregister_component_callbacks(
  self : MediaRoute2ProviderService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().unregister_component_callbacks(callback)
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn MediaRoute2ProviderService::get_text(
  self : MediaRoute2ProviderService,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn MediaRoute2ProviderService::get_string(
  self : MediaRoute2ProviderService,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn MediaRoute2ProviderService::get_string_array_object(
  self : MediaRoute2ProviderService,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn MediaRoute2ProviderService::get_color(
  self : MediaRoute2ProviderService,
  id : Int32,
) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn MediaRoute2ProviderService::get_drawable(
  self : MediaRoute2ProviderService,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn MediaRoute2ProviderService::get_color_state_list(
  self : MediaRoute2ProviderService,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn MediaRoute2ProviderService::obtain_styled_attributes(
  self : MediaRoute2ProviderService,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn MediaRoute2ProviderService::obtain_styled_attributes_int_array_int(
  self : MediaRoute2ProviderService,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] MediaRoute2ProviderService::obtain_styled_attributes_attribute_set_array_int(
  self : MediaRoute2ProviderService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] MediaRoute2ProviderService::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : MediaRoute2ProviderService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> @AndroidContentRes.TypedArray {
  self
  .as_context()
  .obtain_styled_attributes_attribute_set_array_int_int_int(
    set, attrs, def_style_attr, def_style_res,
  )
}

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an array of required permissions to be enforced.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastWithMultiplePermissions(android.content.Intent,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsIntent] MediaRoute2ProviderService::send_broadcast_with_multiple_permissions(
  self : MediaRoute2ProviderService,
  intent : T,
  receiver_permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context()
  .send_broadcast_with_multiple_permissions(intent, receiver_permissions)
}

///|
/// See `#bindIsolatedService(Intent, int, String, Executor,ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] MediaRoute2ProviderService::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : MediaRoute2ProviderService,
  service : T0,
  flags : T1,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context()
  .bind_isolated_service_bind_service_flags_string_executor_service_connection(
    service, flags, instance_name, executor, conn,
  )
}

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] MediaRoute2ProviderService::get_system_service_class(
  self : MediaRoute2ProviderService,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn MediaRoute2ProviderService::revoke_self_permission_on_kill(
  self : MediaRoute2ProviderService,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}
