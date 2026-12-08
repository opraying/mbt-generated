///|
/// Definition of a category of routes.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteCategory>
/// java: android.media.MediaRouter$RouteCategory
pub struct MediaRouter_RouteCategory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteCategory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteCategory with fn from_jobject(
  obj,
) {
  MediaRouter_RouteCategory(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteCategory with fn static_class_name() {
  Some(b"android/media/MediaRouter$RouteCategory")
}

///|
pub impl Eq for MediaRouter_RouteCategory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter_RouteCategory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter_RouteCategory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter_RouteCategory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter_RouteCategory with Eq::{equal, not_equal}

///|
pub extend MediaRouter_RouteCategory with Hash::{hash_combine, hash}

///|
pub extend MediaRouter_RouteCategory with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter_RouteCategory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter_RouteCategory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter_RouteCategory with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter_RouteCategory {
  fn as_media_router_route_category(Self) -> MediaRouter_RouteCategory
}

///|
pub impl IsMediaRouter_RouteCategory for MediaRouter_RouteCategory with fn as_media_router_route_category(
  self,
) {
  self
}

///|
pub extend MediaRouter_RouteCategory with IsMediaRouter_RouteCategory::{
  as_media_router_route_category,
}

///|
pub impl @JavaLang.IsObject for MediaRouter_RouteCategory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter_RouteCategory with @JavaLang.IsObject::{as_object}

///|
let m_media_router_route_category__get_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteCategory", b"getName", b"(Landroid/content/Context;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Return the properly localized/configuration dependent name of this RouteCategory.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteCategory#getName(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaRouter_RouteCategory::get_name(
  self : MediaRouter_RouteCategory,
  context : T,
) -> @JavaLang.CharSequence? {
  let value = m_media_router_route_category__get_name.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_router_route_category__get_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteCategory", b"getRoutes", b"(Ljava/util/List;)Ljava/util/List;",
  false,
)

///|
/// Return the current list of routes in this category that have been added to the MediaRouter.
/// signature: (Ljava/util/List<Landroid/media/MediaRouter$RouteInfo;>;)Ljava/util/List<Landroid/media/MediaRouter$RouteInfo;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteCategory#getRoutes(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaRouter_RouteCategory::get_routes(
  self : MediaRouter_RouteCategory,
  out : T,
) -> @JavaUtil.List[MediaRouter_RouteInfo]? {
  let value = m_media_router_route_category__get_routes.invoke_obj_obj(
    self.0,
    out.as_list().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_media_router_route_category__is_groupable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteCategory", b"isGroupable", b"()Z", false,
)

///|
/// Return whether or not this category supports grouping.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteCategory#isGroupable()>
pub fn MediaRouter_RouteCategory::is_groupable(
  self : MediaRouter_RouteCategory,
) -> Bool {
  let value = m_media_router_route_category__is_groupable.invoke_bool_0(self.0)
  value
}

///|
let m_media_router_route_category__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteCategory", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteCategory#getName()>
pub fn MediaRouter_RouteCategory::name(
  self : MediaRouter_RouteCategory,
) -> @JavaLang.CharSequence? {
  let value = m_media_router_route_category__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_router_route_category__supported_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteCategory", b"getSupportedTypes", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteCategory#getSupportedTypes()>
pub fn MediaRouter_RouteCategory::supported_types(
  self : MediaRouter_RouteCategory,
) -> Int32 {
  let value = m_media_router_route_category__supported_types.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_router_route_category__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteCategory", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteCategory#toString()>
pub fn MediaRouter_RouteCategory::to_string_(
  self : MediaRouter_RouteCategory,
) -> String? {
  let value = m_media_router_route_category__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter_RouteCategory::cast(
  obj : T,
) -> MediaRouter_RouteCategory? {
  @JniRuntime.cast(obj.as_jobject())
}
