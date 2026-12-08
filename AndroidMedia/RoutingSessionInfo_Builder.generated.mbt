///|
/// Builder class for `RoutingSessionInfo`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder>
/// java: android.media.RoutingSessionInfo$Builder
pub struct RoutingSessionInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RoutingSessionInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RoutingSessionInfo_Builder with fn from_jobject(
  obj,
) {
  RoutingSessionInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RoutingSessionInfo_Builder with fn static_class_name() {
  Some(b"android/media/RoutingSessionInfo$Builder")
}

///|
pub impl Eq for RoutingSessionInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RoutingSessionInfo_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RoutingSessionInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RoutingSessionInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RoutingSessionInfo_Builder with Eq::{equal, not_equal}

///|
pub extend RoutingSessionInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend RoutingSessionInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RoutingSessionInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RoutingSessionInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RoutingSessionInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRoutingSessionInfo_Builder {
  fn as_routing_session_info_builder(Self) -> RoutingSessionInfo_Builder
}

///|
pub impl IsRoutingSessionInfo_Builder for RoutingSessionInfo_Builder with fn as_routing_session_info_builder(
  self,
) {
  self
}

///|
pub extend RoutingSessionInfo_Builder with IsRoutingSessionInfo_Builder::{
  as_routing_session_info_builder,
}

///|
pub impl @JavaLang.IsObject for RoutingSessionInfo_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RoutingSessionInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_routing_session_info_builder__add_deselectable_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"addDeselectableRoute", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Adds a route to the deselectable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#addDeselectableRoute(java.lang.String)>
pub fn RoutingSessionInfo_Builder::add_deselectable_route(
  self : RoutingSessionInfo_Builder,
  route_id : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__add_deselectable_route.borrow_args(
    1,
  )
  args.set_string(0, route_id)
  let value = m_routing_session_info_builder__add_deselectable_route.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__add_deselectable_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::add_deselectable_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__add_selectable_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"addSelectableRoute", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Adds a route to the selectable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#addSelectableRoute(java.lang.String)>
pub fn RoutingSessionInfo_Builder::add_selectable_route(
  self : RoutingSessionInfo_Builder,
  route_id : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__add_selectable_route.borrow_args(1)
  args.set_string(0, route_id)
  let value = m_routing_session_info_builder__add_selectable_route.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__add_selectable_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::add_selectable_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__add_selected_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"addSelectedRoute", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Adds a route to the selected routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#addSelectedRoute(java.lang.String)>
pub fn RoutingSessionInfo_Builder::add_selected_route(
  self : RoutingSessionInfo_Builder,
  route_id : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__add_selected_route.borrow_args(1)
  args.set_string(0, route_id)
  let value = m_routing_session_info_builder__add_selected_route.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__add_selected_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::add_selected_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__add_transferable_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"addTransferableRoute", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Adds a route to the transferable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#addTransferableRoute(java.lang.String)>
pub fn RoutingSessionInfo_Builder::add_transferable_route(
  self : RoutingSessionInfo_Builder,
  route_id : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__add_transferable_route.borrow_args(
    1,
  )
  args.set_string(0, route_id)
  let value = m_routing_session_info_builder__add_transferable_route.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__add_transferable_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::add_transferable_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"build", b"()Landroid/media/RoutingSessionInfo;",
  false,
)

///|
/// Builds a routing session info.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#build()>
pub fn RoutingSessionInfo_Builder::build(
  self : RoutingSessionInfo_Builder,
) -> RoutingSessionInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__clear_deselectable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"clearDeselectableRoutes", b"()Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Clears the deselectable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#clearDeselectableRoutes()>
pub fn RoutingSessionInfo_Builder::clear_deselectable_routes(
  self : RoutingSessionInfo_Builder,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__clear_deselectable_routes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::clear_deselectable_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__clear_selectable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"clearSelectableRoutes", b"()Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Clears the selectable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#clearSelectableRoutes()>
pub fn RoutingSessionInfo_Builder::clear_selectable_routes(
  self : RoutingSessionInfo_Builder,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__clear_selectable_routes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::clear_selectable_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__clear_selected_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"clearSelectedRoutes", b"()Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Clears the selected routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#clearSelectedRoutes()>
pub fn RoutingSessionInfo_Builder::clear_selected_routes(
  self : RoutingSessionInfo_Builder,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__clear_selected_routes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::clear_selected_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__clear_transferable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"clearTransferableRoutes", b"()Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Clears the transferable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#clearTransferableRoutes()>
pub fn RoutingSessionInfo_Builder::clear_transferable_routes(
  self : RoutingSessionInfo_Builder,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__clear_transferable_routes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::clear_transferable_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"<init>", b"(Landroid/media/RoutingSessionInfo;)V",
  false,
)

///|
/// Constructor for builder to create `RoutingSessionInfo` with existing `RoutingSessionInfo` instance.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#Builder(android.media.RoutingSessionInfo)>
pub fn[T : IsRoutingSessionInfo] RoutingSessionInfo_Builder::new(
  session_info : T,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_routing_session_info_builder__new.invoke_new_obj(
    session_info.as_routing_session_info().as_jobject(),
  )
  match made {
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RoutingSessionInfo_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Constructor for builder to create `RoutingSessionInfo`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#Builder(java.lang.String,%20java.lang.String)>
pub fn RoutingSessionInfo_Builder::new_string_string(
  id : String,
  client_package_name : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__new_string_string.borrow_args(2)
  args.set_string(0, id)
  args.set_string(1, client_package_name)
  let made = m_routing_session_info_builder__new_string_string.invoke_new(args)
  args.drop_locals()
  m_routing_session_info_builder__new_string_string.release_args()
  match made {
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RoutingSessionInfo_Builder::new_string_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__remove_deselectable_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"removeDeselectableRoute", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Removes a route from the deselectable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#removeDeselectableRoute(java.lang.String)>
pub fn RoutingSessionInfo_Builder::remove_deselectable_route(
  self : RoutingSessionInfo_Builder,
  route_id : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__remove_deselectable_route.borrow_args(
    1,
  )
  args.set_string(0, route_id)
  let value = m_routing_session_info_builder__remove_deselectable_route.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__remove_deselectable_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::remove_deselectable_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__remove_selectable_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"removeSelectableRoute", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Removes a route from the selectable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#removeSelectableRoute(java.lang.String)>
pub fn RoutingSessionInfo_Builder::remove_selectable_route(
  self : RoutingSessionInfo_Builder,
  route_id : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__remove_selectable_route.borrow_args(
    1,
  )
  args.set_string(0, route_id)
  let value = m_routing_session_info_builder__remove_selectable_route.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__remove_selectable_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::remove_selectable_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__remove_selected_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"removeSelectedRoute", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Removes a route from the selected routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#removeSelectedRoute(java.lang.String)>
pub fn RoutingSessionInfo_Builder::remove_selected_route(
  self : RoutingSessionInfo_Builder,
  route_id : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__remove_selected_route.borrow_args(
    1,
  )
  args.set_string(0, route_id)
  let value = m_routing_session_info_builder__remove_selected_route.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__remove_selected_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::remove_selected_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__remove_transferable_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"removeTransferableRoute", b"(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Removes a route from the transferable routes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#removeTransferableRoute(java.lang.String)>
pub fn RoutingSessionInfo_Builder::remove_transferable_route(
  self : RoutingSessionInfo_Builder,
  route_id : String,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_routing_session_info_builder__remove_transferable_route.borrow_args(
    1,
  )
  args.set_string(0, route_id)
  let value = m_routing_session_info_builder__remove_transferable_route.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__remove_transferable_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::remove_transferable_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__set_control_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"setControlHints", b"(Landroid/os/Bundle;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Sets control hints.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#setControlHints(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RoutingSessionInfo_Builder::set_control_hints(
  self : RoutingSessionInfo_Builder,
  control_hints : T?,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match control_hints {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_routing_session_info_builder__set_control_hints.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::set_control_hints_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"setName", b"(Ljava/lang/CharSequence;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Sets the user-visible name of the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#setName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RoutingSessionInfo_Builder::set_name(
  self : RoutingSessionInfo_Builder,
  name : T,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__set_name.invoke_obj_obj(
    self.0,
    name.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::set_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__set_transfer_initiator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"setTransferInitiator", b"(Landroid/os/UserHandle;Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Sets the user handle and package name of the process that initiated the transfer.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#setTransferInitiator(android.os.UserHandle,%20java.lang.String)>
pub fn[T : @AndroidOs.IsUserHandle] RoutingSessionInfo_Builder::set_transfer_initiator(
  self : RoutingSessionInfo_Builder,
  transfer_initiator_user_handle : T?,
  transfer_initiator_package_name : String?,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_routing_session_info_builder__set_transfer_initiator.borrow_args(
    2,
  )
  let held0 = match transfer_initiator_user_handle {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_user_handle().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, transfer_initiator_package_name)
  let value = m_routing_session_info_builder__set_transfer_initiator.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_routing_session_info_builder__set_transfer_initiator.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::set_transfer_initiator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_routing_session_info_builder__set_transfer_reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"setTransferReason", b"(I)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Sets transfer reason for the current session.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#setTransferReason(int)>
pub fn RoutingSessionInfo_Builder::set_transfer_reason(
  self : RoutingSessionInfo_Builder,
  transfer_reason : Int32,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_routing_session_info_builder__set_transfer_reason.invoke_obj_i32(
    self.0,
    transfer_reason,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::set_transfer_reason_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_routing_session_info_builder__set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"setVolume", b"(I)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Sets the session's current volume, or 0 if unknown.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#setVolume(int)>
pub fn RoutingSessionInfo_Builder::set_volume(
  self : RoutingSessionInfo_Builder,
  volume : Int32,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__set_volume.invoke_obj_i32(
    self.0,
    volume,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::set_volume_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__set_volume_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"setVolumeHandling", b"(I)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Sets the session's volume handling.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#setVolumeHandling(int)>
pub fn RoutingSessionInfo_Builder::set_volume_handling(
  self : RoutingSessionInfo_Builder,
  volume_handling : Int32,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__set_volume_handling.invoke_obj_i32(
    self.0,
    volume_handling,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::set_volume_handling_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info_builder__set_volume_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo$Builder", b"setVolumeMax", b"(I)Landroid/media/RoutingSessionInfo$Builder;",
  false,
)

///|
/// Sets the session's maximum volume, or 0 if unknown.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo.Builder#setVolumeMax(int)>
pub fn RoutingSessionInfo_Builder::set_volume_max(
  self : RoutingSessionInfo_Builder,
  volume_max : Int32,
) -> RoutingSessionInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info_builder__set_volume_max.invoke_obj_i32(
    self.0,
    volume_max,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RoutingSessionInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RoutingSessionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo_Builder::set_volume_max_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] RoutingSessionInfo_Builder::cast(
  obj : T,
) -> RoutingSessionInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
