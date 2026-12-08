///|
/// This API is not generally intended for third party application developers.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2>
/// java: android.media.MediaRouter2
pub struct MediaRouter2(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2 with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2 with fn from_jobject(obj) {
  MediaRouter2(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2 with fn static_class_name() {
  Some(b"android/media/MediaRouter2")
}

///|
pub impl Eq for MediaRouter2 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2 with Eq::{equal, not_equal}

///|
pub extend MediaRouter2 with Hash::{hash_combine, hash}

///|
pub extend MediaRouter2 with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter2 with fn to_repr(self) {
  @debug.Repr::opaque_("MediaRouter2", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaRouter2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter2 {
  fn as_media_router2(Self) -> MediaRouter2
}

///|
pub impl IsMediaRouter2 for MediaRouter2 with fn as_media_router2(self) {
  self
}

///|
pub extend MediaRouter2 with IsMediaRouter2::{as_media_router2}

///|
pub impl @JavaLang.IsObject for MediaRouter2 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2 with @JavaLang.IsObject::{as_object}

///|
let m_media_router2__cancel_scan_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"cancelScanRequest", b"(Landroid/media/MediaRouter2$ScanToken;)V",
  false,
)

///|
/// Releases the active scan request linked to the provided `ScanToken`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#cancelScanRequest(android.media.MediaRouter2.ScanToken)>
pub fn[T : IsMediaRouter2_ScanToken] MediaRouter2::cancel_scan_request(
  self : MediaRouter2,
  token : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_media_router2__cancel_scan_request.invoke_void_obj(
    self.0,
    token.as_media_router2_scan_token().as_jobject(),
  )
}

///|
pub fn MediaRouter2::cancel_scan_request_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2__controllers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"getControllers", b"()Ljava/util/List;", false,
)

///|
/// Gets the list of currently active `RoutingController routing controllers` on which media can be played.
/// signature: ()Ljava/util/List<Landroid/media/MediaRouter2$RoutingController;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#getControllers()>
pub fn MediaRouter2::controllers(
  self : MediaRouter2,
) -> @JavaUtil.List[MediaRouter2_RoutingController] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2__controllers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2::controllers_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__get_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"getController", b"(Ljava/lang/String;)Landroid/media/MediaRouter2$RoutingController;",
  false,
)

///|
/// Gets a `RoutingController` whose ID is equal to the given ID.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#getController(java.lang.String)>
pub fn MediaRouter2::get_controller(
  self : MediaRouter2,
  id : String,
) -> MediaRouter2_RoutingController? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_router2__get_controller.borrow_args(1)
  args.set_string(0, id)
  let value = m_media_router2__get_controller.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_router2__get_controller.release_args()
  match value {
    None => None
    Some(obj) => Some(MediaRouter2_RoutingController::from_jobject(obj))
  }
}

///|
pub fn MediaRouter2::get_controller_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_router2__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"getInstance", b"(Landroid/content/Context;)Landroid/media/MediaRouter2;",
  true,
)

///|
/// Gets an instance of the media router associated with the context.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#getInstance(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaRouter2::get_instance(
  context : T,
) -> MediaRouter2 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2__get_instance.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRouter2::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRouter2::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2::get_instance_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__get_instance_string_executor_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"getInstance", b"(Landroid/content/Context;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Landroid/media/MediaRouter2;",
  true,
)

///|
/// Returns a proxy MediaRouter2 instance that allows you to control the routing of an app specified by `clientPackageName`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#getInstance(android.content.Context,%20java.lang.String,%20java.util.concurrent.Executor,%20java.lang.Runnable)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @JavaLang.IsRunnable,
] MediaRouter2::get_instance_string_executor_runnable(
  context : T0,
  client_package_name : String,
  executor : T2,
  on_instance_invalidated_listener : T3,
) -> MediaRouter2 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_media_router2__get_instance_string_executor_runnable.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, client_package_name)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = on_instance_invalidated_listener.as_runnable().as_jobject()
  args.set_obj(3, held3)
  let value = m_media_router2__get_instance_string_executor_runnable.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_router2__get_instance_string_executor_runnable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRouter2::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRouter2::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2::get_instance_string_executor_runnable_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2__register_controller_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"registerControllerCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$ControllerCallback;)V",
  false,
)

///|
/// Registers a `ControllerCallback`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#registerControllerCallback(java.util.concurrent.Executor,%20android.media.MediaRouter2.ControllerCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsMediaRouter2_ControllerCallback,
] MediaRouter2::register_controller_callback(
  self : MediaRouter2,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2__register_controller_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_media_router2_controller_callback().as_jobject(),
  )
}

///|
pub fn MediaRouter2::register_controller_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__register_route_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"registerRouteCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$RouteCallback;Landroid/media/RouteDiscoveryPreference;)V",
  false,
)

///|
/// Registers a callback to discover routes and to receive events when they change.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#registerRouteCallback(java.util.concurrent.Executor,%20android.media.MediaRouter2.RouteCallback,%20android.media.RouteDiscoveryPreference)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsMediaRouter2_RouteCallback,
  T2 : IsRouteDiscoveryPreference,
] MediaRouter2::register_route_callback(
  self : MediaRouter2,
  executor : T0,
  route_callback : T1,
  preference : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_router2__register_route_callback.borrow_args(3)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = route_callback.as_media_router2_route_callback().as_jobject()
  args.set_obj(1, held1)
  let held2 = preference.as_route_discovery_preference().as_jobject()
  args.set_obj(2, held2)
  m_media_router2__register_route_callback.invoke_void(self.0, args)
  m_media_router2__register_route_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn MediaRouter2::register_route_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__register_route_listing_preference_updated_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"registerRouteListingPreferenceUpdatedCallback",
  b"(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V", false,
)

///|
/// Registers the given callback to be invoked when the `RouteListingPreference` of the target router changes.
/// signature: (Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/media/RouteListingPreference;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#registerRouteListingPreferenceUpdatedCallback(java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaUtilFunction.IsConsumer] MediaRouter2::register_route_listing_preference_updated_callback(
  self : MediaRouter2,
  executor : T0,
  route_listing_preference_callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_media_router2__register_route_listing_preference_updated_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    route_listing_preference_callback.as_consumer().as_jobject(),
  )
}

///|
pub fn MediaRouter2::register_route_listing_preference_updated_callback_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2__register_transfer_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"registerTransferCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$TransferCallback;)V",
  false,
)

///|
/// Registers a callback to get the result of `#transferTo(MediaRoute2Info)`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#registerTransferCallback(java.util.concurrent.Executor,%20android.media.MediaRouter2.TransferCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsMediaRouter2_TransferCallback,
] MediaRouter2::register_transfer_callback(
  self : MediaRouter2,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2__register_transfer_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_media_router2_transfer_callback().as_jobject(),
  )
}

///|
pub fn MediaRouter2::register_transfer_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__request_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"requestScan", b"(Landroid/media/MediaRouter2$ScanRequest;)Landroid/media/MediaRouter2$ScanToken;",
  false,
)

///|
/// Requests the system to actively scan for routes based on the router's RouteDiscoveryPreference route discovery preference}.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#requestScan(android.media.MediaRouter2.ScanRequest)>
pub fn[T : IsMediaRouter2_ScanRequest] MediaRouter2::request_scan(
  self : MediaRouter2,
  scan_request : T,
) -> MediaRouter2_ScanToken raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_router2__request_scan.invoke_obj_obj(
    self.0,
    scan_request.as_media_router2_scan_request().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRouter2_ScanToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRouter2_ScanToken::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2::request_scan_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2__route_listing_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"getRouteListingPreference", b"()Landroid/media/RouteListingPreference;",
  false,
)

///|
/// Returns the current `RouteListingPreference` of the target router.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#getRouteListingPreference()>
pub fn MediaRouter2::route_listing_preference(
  self : MediaRouter2,
) -> RouteListingPreference? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_router2__route_listing_preference.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RouteListingPreference::from_jobject(obj))
  }
}

///|
pub fn MediaRouter2::route_listing_preference_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2__routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"getRoutes", b"()Ljava/util/List;", false,
)

///|
/// Gets the unmodifiable list of `MediaRoute2Info routes` currently known to the media router.
/// signature: ()Ljava/util/List<Landroid/media/MediaRoute2Info;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#getRoutes()>
pub fn MediaRouter2::routes(
  self : MediaRouter2,
) -> @JavaUtil.List[MediaRoute2Info] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2__routes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2::routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__set_on_get_controller_hints_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"setOnGetControllerHintsListener", b"(Landroid/media/MediaRouter2$OnGetControllerHintsListener;)V",
  false,
)

///|
/// Sets an `OnGetControllerHintsListener` to send hints when creating a `RoutingController`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#setOnGetControllerHintsListener(android.media.MediaRouter2.OnGetControllerHintsListener)>
pub fn[T : IsMediaRouter2_OnGetControllerHintsListener] MediaRouter2::set_on_get_controller_hints_listener(
  self : MediaRouter2,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_media_router2_on_get_controller_hints_listener().as_jobject()
  }
  m_media_router2__set_on_get_controller_hints_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn MediaRouter2::set_on_get_controller_hints_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__set_route_listing_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"setRouteListingPreference", b"(Landroid/media/RouteListingPreference;)V",
  false,
)

///|
/// Sets the `RouteListingPreference` of the app associated to this media router.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#setRouteListingPreference(android.media.RouteListingPreference)>
pub fn[T : IsRouteListingPreference] MediaRouter2::set_route_listing_preference(
  self : MediaRouter2,
  route_listing_preference : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match route_listing_preference {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_route_listing_preference().as_jobject()
  }
  m_media_router2__set_route_listing_preference.invoke_void_obj(self.0, held0)
}

///|
pub fn MediaRouter2::set_route_listing_preference_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_router2__set_route_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"setRouteVolume", b"(Landroid/media/MediaRoute2Info;I)V",
  false,
)

///|
/// Sets the volume for a specific route.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#setRouteVolume(android.media.MediaRoute2Info,%20int)>
pub fn[T : IsMediaRoute2Info] MediaRouter2::set_route_volume(
  self : MediaRouter2,
  route : T,
  volume : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_media_router2__set_route_volume.invoke_void_obj_i32(
    self.0,
    route.as_media_route2info().as_jobject(),
    volume,
  )
}

///|
pub fn MediaRouter2::set_route_volume_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2__show_system_output_switcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"showSystemOutputSwitcher", b"()Z", false,
)

///|
/// Shows the system output switcher dialog.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#showSystemOutputSwitcher()>
pub fn MediaRouter2::show_system_output_switcher(
  self : MediaRouter2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_router2__show_system_output_switcher.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaRouter2::show_system_output_switcher_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_router2__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"stop", b"()V", false,
)

///|
/// Stops the current media routing.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#stop()>
pub fn MediaRouter2::stop(
  self : MediaRouter2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2__stop.invoke_void_0(self.0)
}

///|
pub fn MediaRouter2::stop_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__system_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"getSystemController", b"()Landroid/media/MediaRouter2$RoutingController;",
  false,
)

///|
/// Gets a `RoutingController` which can control the routes provided by system.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#getSystemController()>
pub fn MediaRouter2::system_controller(
  self : MediaRouter2,
) -> MediaRouter2_RoutingController raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2__system_controller.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRouter2_RoutingController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRouter2_RoutingController::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2::system_controller_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__transfer_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"transferTo", b"(Landroid/media/MediaRoute2Info;)V",
  false,
)

///|
/// Transfers the current media to the given route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#transferTo(android.media.MediaRoute2Info)>
pub fn[T : IsMediaRoute2Info] MediaRouter2::transfer_to(
  self : MediaRouter2,
  route : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2__transfer_to.invoke_void_obj(
    self.0,
    route.as_media_route2info().as_jobject(),
  )
}

///|
pub fn MediaRouter2::transfer_to_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__unregister_controller_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"unregisterControllerCallback", b"(Landroid/media/MediaRouter2$ControllerCallback;)V",
  false,
)

///|
/// Unregisters a `ControllerCallback`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#unregisterControllerCallback(android.media.MediaRouter2.ControllerCallback)>
pub fn[T : IsMediaRouter2_ControllerCallback] MediaRouter2::unregister_controller_callback(
  self : MediaRouter2,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2__unregister_controller_callback.invoke_void_obj(
    self.0,
    callback.as_media_router2_controller_callback().as_jobject(),
  )
}

///|
pub fn MediaRouter2::unregister_controller_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__unregister_route_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"unregisterRouteCallback", b"(Landroid/media/MediaRouter2$RouteCallback;)V",
  false,
)

///|
/// Unregisters the given callback.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#unregisterRouteCallback(android.media.MediaRouter2.RouteCallback)>
pub fn[T : IsMediaRouter2_RouteCallback] MediaRouter2::unregister_route_callback(
  self : MediaRouter2,
  route_callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2__unregister_route_callback.invoke_void_obj(
    self.0,
    route_callback.as_media_router2_route_callback().as_jobject(),
  )
}

///|
pub fn MediaRouter2::unregister_route_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2__unregister_route_listing_preference_updated_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"unregisterRouteListingPreferenceUpdatedCallback",
  b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// Unregisters the given callback to not receive `RouteListingPreference` change events.
/// signature: (Ljava/util/function/Consumer<Landroid/media/RouteListingPreference;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#unregisterRouteListingPreferenceUpdatedCallback(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] MediaRouter2::unregister_route_listing_preference_updated_callback(
  self : MediaRouter2,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_media_router2__unregister_route_listing_preference_updated_callback.invoke_void_obj(
    self.0,
    callback.as_consumer().as_jobject(),
  )
}

///|
pub fn MediaRouter2::unregister_route_listing_preference_updated_callback_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2__unregister_transfer_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2", b"unregisterTransferCallback", b"(Landroid/media/MediaRouter2$TransferCallback;)V",
  false,
)

///|
/// Unregisters the given callback.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2#unregisterTransferCallback(android.media.MediaRouter2.TransferCallback)>
pub fn[T : IsMediaRouter2_TransferCallback] MediaRouter2::unregister_transfer_callback(
  self : MediaRouter2,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2__unregister_transfer_callback.invoke_void_obj(
    self.0,
    callback.as_media_router2_transfer_callback().as_jobject(),
  )
}

///|
pub fn MediaRouter2::unregister_transfer_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2::cast(obj : T) -> MediaRouter2? {
  @JniRuntime.cast(obj.as_jobject())
}
