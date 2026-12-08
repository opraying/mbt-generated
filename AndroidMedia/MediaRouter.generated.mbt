///|
/// This API is not recommended for new applications.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter>
/// java: android.media.MediaRouter
pub struct MediaRouter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter with fn from_jobject(obj) {
  MediaRouter(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter with fn static_class_name() {
  Some(b"android/media/MediaRouter")
}

///|
pub impl Eq for MediaRouter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter with Eq::{equal, not_equal}

///|
pub extend MediaRouter with Hash::{hash_combine, hash}

///|
pub extend MediaRouter with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter with fn to_repr(self) {
  @debug.Repr::opaque_("MediaRouter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaRouter with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter {
  fn as_media_router(Self) -> MediaRouter
}

///|
pub impl IsMediaRouter for MediaRouter with fn as_media_router(self) {
  self
}

///|
pub extend MediaRouter with IsMediaRouter::{as_media_router}

///|
pub impl @JavaLang.IsObject for MediaRouter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#CALLBACK_FLAG_PERFORM_ACTIVE_SCAN>
pub const MediaRouter_CALLBACK_FLAG_PERFORM_ACTIVE_SCAN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#CALLBACK_FLAG_UNFILTERED_EVENTS>
pub const MediaRouter_CALLBACK_FLAG_UNFILTERED_EVENTS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#ROUTE_TYPE_LIVE_AUDIO>
pub const MediaRouter_ROUTE_TYPE_LIVE_AUDIO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#ROUTE_TYPE_LIVE_VIDEO>
pub const MediaRouter_ROUTE_TYPE_LIVE_VIDEO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#ROUTE_TYPE_USER>
pub const MediaRouter_ROUTE_TYPE_USER : Int32 = 8388608

///|
let m_media_router__add_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"addCallback", b"(ILandroid/media/MediaRouter$Callback;)V",
  false,
)

///|
/// Add a callback to listen to events about specific kinds of media routes.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#addCallback(int,%20android.media.MediaRouter.Callback)>
pub fn[T : IsMediaRouter_Callback] MediaRouter::add_callback(
  self : MediaRouter,
  types : Int32,
  cb : T,
) -> Unit {
  m_media_router__add_callback.invoke_void_i32_obj(
    self.0,
    types,
    cb.as_media_router_callback().as_jobject(),
  )
}

///|
let m_media_router__add_callback_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"addCallback", b"(ILandroid/media/MediaRouter$Callback;I)V",
  false,
)

///|
/// Add a callback to listen to events about specific kinds of media routes.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#addCallback(int,%20android.media.MediaRouter.Callback,%20int)>
pub fn[T : IsMediaRouter_Callback] MediaRouter::add_callback_int(
  self : MediaRouter,
  types : Int32,
  cb : T,
  flags : Int32,
) -> Unit {
  let args = m_media_router__add_callback_int.borrow_args(3)
  args.set_i32(0, types)
  let held1 = cb.as_media_router_callback().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_media_router__add_callback_int.invoke_void(self.0, args)
  m_media_router__add_callback_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_router__add_user_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"addUserRoute", b"(Landroid/media/MediaRouter$UserRouteInfo;)V",
  false,
)

///|
/// Add an app-specified route for media to the MediaRouter.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#addUserRoute(android.media.MediaRouter.UserRouteInfo)>
pub fn[T : IsMediaRouter_UserRouteInfo] MediaRouter::add_user_route(
  self : MediaRouter,
  info : T,
) -> Unit {
  m_media_router__add_user_route.invoke_void_obj(
    self.0,
    info.as_media_router_user_route_info().as_jobject(),
  )
}

///|
let m_media_router__category_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"getCategoryCount", b"()I", false,
)

///|
/// Return the number of `MediaRouter.RouteCategory categories` currently represented by routes known to this MediaRouter.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#getCategoryCount()>
pub fn MediaRouter::category_count(self : MediaRouter) -> Int32 {
  let value = m_media_router__category_count.invoke_i32_0(self.0)
  value
}

///|
let m_media_router__clear_user_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"clearUserRoutes", b"()V", false,
)

///|
/// Remove all app-specified routes from the MediaRouter.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#clearUserRoutes()>
pub fn MediaRouter::clear_user_routes(self : MediaRouter) -> Unit {
  m_media_router__clear_user_routes.invoke_void_0(self.0)
}

///|
let m_media_router__create_route_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"createRouteCategory", b"(Ljava/lang/CharSequence;Z)Landroid/media/MediaRouter$RouteCategory;",
  false,
)

///|
/// Create a new route category.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#createRouteCategory(java.lang.CharSequence,%20boolean)>
pub fn[T : @JavaLang.ToCharSequence] MediaRouter::create_route_category(
  self : MediaRouter,
  name : T,
  is_groupable : Bool,
) -> MediaRouter_RouteCategory? {
  let args = m_media_router__create_route_category.borrow_args(2)
  let held0 = name.to_char_sequence()
  args.set_obj(0, held0)
  args.set_bool(1, is_groupable)
  let value = m_media_router__create_route_category.invoke_obj(self.0, args)
  m_media_router__create_route_category.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteCategory::from_jobject(obj))
  }
}

///|
let m_media_router__create_route_category_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"createRouteCategory", b"(IZ)Landroid/media/MediaRouter$RouteCategory;",
  false,
)

///|
/// Create a new route category.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#createRouteCategory(int,%20boolean)>
pub fn MediaRouter::create_route_category_int_bool(
  self : MediaRouter,
  name_res_id : Int32,
  is_groupable : Bool,
) -> MediaRouter_RouteCategory? {
  let args = m_media_router__create_route_category_int_bool.borrow_args(2)
  args.set_i32(0, name_res_id)
  args.set_bool(1, is_groupable)
  let value = m_media_router__create_route_category_int_bool.invoke_obj(
    self.0,
    args,
  )
  m_media_router__create_route_category_int_bool.release_args()
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteCategory::from_jobject(obj))
  }
}

///|
let m_media_router__create_user_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"createUserRoute", b"(Landroid/media/MediaRouter$RouteCategory;)Landroid/media/MediaRouter$UserRouteInfo;",
  false,
)

///|
/// Create a new user route that may be modified and registered for use by the application.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#createUserRoute(android.media.MediaRouter.RouteCategory)>
pub fn[T : IsMediaRouter_RouteCategory] MediaRouter::create_user_route(
  self : MediaRouter,
  category : T,
) -> MediaRouter_UserRouteInfo? {
  let value = m_media_router__create_user_route.invoke_obj_obj(
    self.0,
    category.as_media_router_route_category().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(MediaRouter_UserRouteInfo::from_jobject(obj))
  }
}

///|
let m_media_router__default_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"getDefaultRoute", b"()Landroid/media/MediaRouter$RouteInfo;",
  false,
)

///|
/// Gets the default route for playing media content on the system.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#getDefaultRoute()>
pub fn MediaRouter::default_route(self : MediaRouter) -> MediaRouter_RouteInfo? {
  let value = m_media_router__default_route.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteInfo::from_jobject(obj))
  }
}

///|
let m_media_router__get_category_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"getCategoryAt", b"(I)Landroid/media/MediaRouter$RouteCategory;",
  false,
)

///|
/// Return the `MediaRouter.RouteCategory category` at the given index.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#getCategoryAt(int)>
pub fn MediaRouter::get_category_at(
  self : MediaRouter,
  index : Int32,
) -> MediaRouter_RouteCategory? {
  let value = m_media_router__get_category_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteCategory::from_jobject(obj))
  }
}

///|
let m_media_router__get_route_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"getRouteAt", b"(I)Landroid/media/MediaRouter$RouteInfo;",
  false,
)

///|
/// Return the route at the specified index.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#getRouteAt(int)>
pub fn MediaRouter::get_route_at(
  self : MediaRouter,
  index : Int32,
) -> MediaRouter_RouteInfo? {
  let value = m_media_router__get_route_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteInfo::from_jobject(obj))
  }
}

///|
let m_media_router__get_selected_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"getSelectedRoute", b"(I)Landroid/media/MediaRouter$RouteInfo;",
  false,
)

///|
/// Return the currently selected route for any of the given types
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#getSelectedRoute(int)>
pub fn MediaRouter::get_selected_route(
  self : MediaRouter,
  type_ : Int32,
) -> MediaRouter_RouteInfo? {
  let value = m_media_router__get_selected_route.invoke_obj_i32(self.0, type_)
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteInfo::from_jobject(obj))
  }
}

///|
let m_media_router__remove_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"removeCallback", b"(Landroid/media/MediaRouter$Callback;)V",
  false,
)

///|
/// Remove the specified callback.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#removeCallback(android.media.MediaRouter.Callback)>
pub fn[T : IsMediaRouter_Callback] MediaRouter::remove_callback(
  self : MediaRouter,
  cb : T,
) -> Unit {
  m_media_router__remove_callback.invoke_void_obj(
    self.0,
    cb.as_media_router_callback().as_jobject(),
  )
}

///|
let m_media_router__remove_user_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"removeUserRoute", b"(Landroid/media/MediaRouter$UserRouteInfo;)V",
  false,
)

///|
/// Remove an app-specified route for media from the MediaRouter.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#removeUserRoute(android.media.MediaRouter.UserRouteInfo)>
pub fn[T : IsMediaRouter_UserRouteInfo] MediaRouter::remove_user_route(
  self : MediaRouter,
  info : T,
) -> Unit {
  m_media_router__remove_user_route.invoke_void_obj(
    self.0,
    info.as_media_router_user_route_info().as_jobject(),
  )
}

///|
let m_media_router__route_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"getRouteCount", b"()I", false,
)

///|
/// Return the number of `MediaRouter.RouteInfo routes` currently known to this MediaRouter.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#getRouteCount()>
pub fn MediaRouter::route_count(self : MediaRouter) -> Int32 {
  let value = m_media_router__route_count.invoke_i32_0(self.0)
  value
}

///|
let m_media_router__select_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter", b"selectRoute", b"(ILandroid/media/MediaRouter$RouteInfo;)V",
  false,
)

///|
/// Select the specified route to use for output of the given media types.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter#selectRoute(int,%20android.media.MediaRouter.RouteInfo)>
pub fn[T : IsMediaRouter_RouteInfo] MediaRouter::select_route(
  self : MediaRouter,
  types : Int32,
  route : T,
) -> Unit {
  m_media_router__select_route.invoke_void_i32_obj(
    self.0,
    types,
    route.as_media_router_route_info().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter::cast(obj : T) -> MediaRouter? {
  @JniRuntime.cast(obj.as_jobject())
}
