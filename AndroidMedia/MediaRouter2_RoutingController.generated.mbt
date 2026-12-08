///|
/// A class to control media routing session in media route provider.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController>
/// java: android.media.MediaRouter2$RoutingController
pub struct MediaRouter2_RoutingController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_RoutingController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_RoutingController with fn from_jobject(
  obj,
) {
  MediaRouter2_RoutingController(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_RoutingController with fn static_class_name() {
  Some(b"android/media/MediaRouter2$RoutingController")
}

///|
pub impl Eq for MediaRouter2_RoutingController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2_RoutingController with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2_RoutingController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2_RoutingController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2_RoutingController with Eq::{equal, not_equal}

///|
pub extend MediaRouter2_RoutingController with Hash::{hash_combine, hash}

///|
pub extend MediaRouter2_RoutingController with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter2_RoutingController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter2_RoutingController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter2_RoutingController with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter2_RoutingController {
  fn as_media_router2_routing_controller(Self) -> MediaRouter2_RoutingController
}

///|
pub impl IsMediaRouter2_RoutingController for MediaRouter2_RoutingController with fn as_media_router2_routing_controller(
  self,
) {
  self
}

///|
pub extend MediaRouter2_RoutingController with IsMediaRouter2_RoutingController::{
  as_media_router2_routing_controller,
}

///|
pub impl @JavaLang.IsObject for MediaRouter2_RoutingController with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2_RoutingController with @JavaLang.IsObject::{as_object}

///|
let m_media_router2_routing_controller__control_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getControlHints", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Gets the control hints used to control routing session if available.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getControlHints()>
pub fn MediaRouter2_RoutingController::control_hints(
  self : MediaRouter2_RoutingController,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__control_hints.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn MediaRouter2_RoutingController::control_hints_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__deselect_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"deselectRoute", b"(Landroid/media/MediaRoute2Info;)V",
  false,
)

///|
/// Deselects a route from the remote session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#deselectRoute(android.media.MediaRoute2Info)>
pub fn[T : IsMediaRoute2Info] MediaRouter2_RoutingController::deselect_route(
  self : MediaRouter2_RoutingController,
  route : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_routing_controller__deselect_route.invoke_void_obj(
    self.0,
    route.as_media_route2info().as_jobject(),
  )
}

///|
pub fn MediaRouter2_RoutingController::deselect_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__deselectable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getDeselectableRoutes", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/media/MediaRoute2Info;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getDeselectableRoutes()>
pub fn MediaRouter2_RoutingController::deselectable_routes(
  self : MediaRouter2_RoutingController,
) -> @JavaUtil.List[MediaRoute2Info] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__deselectable_routes.invoke_obj_0(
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
pub fn MediaRouter2_RoutingController::deselectable_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getId()>
pub fn MediaRouter2_RoutingController::id(
  self : MediaRouter2_RoutingController,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaRouter2_RoutingController::id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__is_released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"isReleased", b"()Z", false,
)

///|
/// Returns true if this controller is released, false otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#isReleased()>
pub fn MediaRouter2_RoutingController::is_released(
  self : MediaRouter2_RoutingController,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__is_released.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MediaRouter2_RoutingController::is_released_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"release", b"()V", false,
)

///|
/// Releases this controller and the corresponding session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#release()>
pub fn MediaRouter2_RoutingController::release(
  self : MediaRouter2_RoutingController,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_routing_controller__release.invoke_void_0(self.0)
}

///|
pub fn MediaRouter2_RoutingController::release_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__routing_session_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getRoutingSessionInfo", b"()Landroid/media/RoutingSessionInfo;",
  false,
)

///|
/// Returns the current `RoutingSessionInfo` associated to this controller.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getRoutingSessionInfo()>
pub fn MediaRouter2_RoutingController::routing_session_info(
  self : MediaRouter2_RoutingController,
) -> RoutingSessionInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_router2_routing_controller__routing_session_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo::from_jobject(obj)
  }
}

///|
pub fn MediaRouter2_RoutingController::routing_session_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_router2_routing_controller__select_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"selectRoute", b"(Landroid/media/MediaRoute2Info;)V",
  false,
)

///|
/// Selects a route for the remote session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#selectRoute(android.media.MediaRoute2Info)>
pub fn[T : IsMediaRoute2Info] MediaRouter2_RoutingController::select_route(
  self : MediaRouter2_RoutingController,
  route : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_routing_controller__select_route.invoke_void_obj(
    self.0,
    route.as_media_route2info().as_jobject(),
  )
}

///|
pub fn MediaRouter2_RoutingController::select_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__selectable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getSelectableRoutes", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/media/MediaRoute2Info;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getSelectableRoutes()>
pub fn MediaRouter2_RoutingController::selectable_routes(
  self : MediaRouter2_RoutingController,
) -> @JavaUtil.List[MediaRoute2Info] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__selectable_routes.invoke_obj_0(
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
pub fn MediaRouter2_RoutingController::selectable_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__selected_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getSelectedRoutes", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/media/MediaRoute2Info;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getSelectedRoutes()>
pub fn MediaRouter2_RoutingController::selected_routes(
  self : MediaRouter2_RoutingController,
) -> @JavaUtil.List[MediaRoute2Info] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__selected_routes.invoke_obj_0(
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
pub fn MediaRouter2_RoutingController::selected_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"setVolume", b"(I)V", false,
)

///|
/// Requests a volume change for the remote session asynchronously.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#setVolume(int)>
pub fn MediaRouter2_RoutingController::set_volume(
  self : MediaRouter2_RoutingController,
  volume : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_router2_routing_controller__set_volume.invoke_void_i32(self.0, volume)
}

///|
pub fn MediaRouter2_RoutingController::set_volume_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#toString()>
pub fn MediaRouter2_RoutingController::to_string_(
  self : MediaRouter2_RoutingController,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn MediaRouter2_RoutingController::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__transferable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getTransferableRoutes", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the unmodifiable list of transferable routes for the session.
/// signature: ()Ljava/util/List<Landroid/media/MediaRoute2Info;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getTransferableRoutes()>
pub fn MediaRouter2_RoutingController::transferable_routes(
  self : MediaRouter2_RoutingController,
) -> @JavaUtil.List[MediaRoute2Info] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_router2_routing_controller__transferable_routes.invoke_obj_0(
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
pub fn MediaRouter2_RoutingController::transferable_routes_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_router2_routing_controller__volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getVolume", b"()I", false,
)

///|
/// Gets the current volume of the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getVolume()>
pub fn MediaRouter2_RoutingController::volume(
  self : MediaRouter2_RoutingController,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__volume.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRouter2_RoutingController::volume_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__volume_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getVolumeHandling", b"()I",
  false,
)

///|
/// Gets the information about how volume is handled on the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getVolumeHandling()>
pub fn MediaRouter2_RoutingController::volume_handling(
  self : MediaRouter2_RoutingController,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__volume_handling.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaRouter2_RoutingController::volume_handling_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__volume_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"getVolumeMax", b"()I", false,
)

///|
/// Gets the maximum volume of the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#getVolumeMax()>
pub fn MediaRouter2_RoutingController::volume_max(
  self : MediaRouter2_RoutingController,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_routing_controller__volume_max.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaRouter2_RoutingController::volume_max_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_router2_routing_controller__was_transfer_initiated_by_self : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$RoutingController", b"wasTransferInitiatedBySelf",
  b"()Z", false,
)

///|
/// Returns whether the transfer was initiated by the calling app (as determined by comparing `UserHandle` and package name).
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.RoutingController#wasTransferInitiatedBySelf()>
pub fn MediaRouter2_RoutingController::was_transfer_initiated_by_self(
  self : MediaRouter2_RoutingController,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_router2_routing_controller__was_transfer_initiated_by_self.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MediaRouter2_RoutingController::was_transfer_initiated_by_self_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2_RoutingController::cast(
  obj : T,
) -> MediaRouter2_RoutingController? {
  @JniRuntime.cast(obj.as_jobject())
}
