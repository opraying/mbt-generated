///|
/// Information about a route that consists of multiple other routes in a group.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup>
/// java: android.media.MediaRouter$RouteGroup
pub struct MediaRouter_RouteGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteGroup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteGroup with fn from_jobject(
  obj,
) {
  MediaRouter_RouteGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteGroup with fn static_class_name() {
  Some(b"android/media/MediaRouter$RouteGroup")
}

///|
pub impl Eq for MediaRouter_RouteGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter_RouteGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter_RouteGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter_RouteGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter_RouteGroup with Eq::{equal, not_equal}

///|
pub extend MediaRouter_RouteGroup with Hash::{hash_combine, hash}

///|
pub extend MediaRouter_RouteGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter_RouteGroup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter_RouteGroup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter_RouteGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter_RouteGroup {
  fn as_media_router_route_group(Self) -> MediaRouter_RouteGroup
}

///|
pub impl IsMediaRouter_RouteGroup for MediaRouter_RouteGroup with fn as_media_router_route_group(
  self,
) {
  self
}

///|
pub extend MediaRouter_RouteGroup with IsMediaRouter_RouteGroup::{
  as_media_router_route_group,
}

///|
pub impl IsMediaRouter_RouteInfo for MediaRouter_RouteGroup with fn as_media_router_route_info(
  self,
) {
  MediaRouter_RouteInfo::from_jobject(self.0)
}

///|
pub extend MediaRouter_RouteGroup with IsMediaRouter_RouteInfo::{
  as_media_router_route_info,
}

///|
pub impl @JavaLang.IsObject for MediaRouter_RouteGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter_RouteGroup with @JavaLang.IsObject::{as_object}

///|
let m_media_router_route_group__add_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"addRoute", b"(Landroid/media/MediaRouter$RouteInfo;)V",
  false,
)

///|
/// Add a route to this group.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#addRoute(android.media.MediaRouter.RouteInfo)>
pub fn[T : IsMediaRouter_RouteInfo] MediaRouter_RouteGroup::add_route(
  self : MediaRouter_RouteGroup,
  route : T,
) -> Unit {
  m_media_router_route_group__add_route.invoke_void_obj(
    self.0,
    route.as_media_router_route_info().as_jobject(),
  )
}

///|
let m_media_router_route_group__add_route_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"addRoute", b"(Landroid/media/MediaRouter$RouteInfo;I)V",
  false,
)

///|
/// Add a route to this group before the specified index.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#addRoute(android.media.MediaRouter.RouteInfo,%20int)>
pub fn[T : IsMediaRouter_RouteInfo] MediaRouter_RouteGroup::add_route_int(
  self : MediaRouter_RouteGroup,
  route : T,
  insert_at : Int32,
) -> Unit {
  m_media_router_route_group__add_route_int.invoke_void_obj_i32(
    self.0,
    route.as_media_router_route_info().as_jobject(),
    insert_at,
  )
}

///|
let m_media_router_route_group__get_route_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"getRouteAt", b"(I)Landroid/media/MediaRouter$RouteInfo;",
  false,
)

///|
/// Return the route in this group at the specified index
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#getRouteAt(int)>
pub fn MediaRouter_RouteGroup::get_route_at(
  self : MediaRouter_RouteGroup,
  index : Int32,
) -> MediaRouter_RouteInfo? {
  let value = m_media_router_route_group__get_route_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteInfo::from_jobject(obj))
  }
}

///|
let m_media_router_route_group__remove_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"removeRoute", b"(Landroid/media/MediaRouter$RouteInfo;)V",
  false,
)

///|
/// Remove a route from this group.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#removeRoute(android.media.MediaRouter.RouteInfo)>
pub fn[T : IsMediaRouter_RouteInfo] MediaRouter_RouteGroup::remove_route(
  self : MediaRouter_RouteGroup,
  route : T,
) -> Unit {
  m_media_router_route_group__remove_route.invoke_void_obj(
    self.0,
    route.as_media_router_route_info().as_jobject(),
  )
}

///|
let m_media_router_route_group__remove_route_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"removeRoute", b"(I)V", false,
)

///|
/// Remove the route at the specified index from this group.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#removeRoute(int)>
pub fn MediaRouter_RouteGroup::remove_route_int(
  self : MediaRouter_RouteGroup,
  index : Int32,
) -> Unit {
  m_media_router_route_group__remove_route_int.invoke_void_i32(self.0, index)
}

///|
let m_media_router_route_group__request_set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"requestSetVolume", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#requestSetVolume(int)>
pub fn MediaRouter_RouteGroup::request_set_volume(
  self : MediaRouter_RouteGroup,
  volume : Int32,
) -> Unit {
  m_media_router_route_group__request_set_volume.invoke_void_i32(self.0, volume)
}

///|
let m_media_router_route_group__request_update_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"requestUpdateVolume", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#requestUpdateVolume(int)>
pub fn MediaRouter_RouteGroup::request_update_volume(
  self : MediaRouter_RouteGroup,
  direction : Int32,
) -> Unit {
  m_media_router_route_group__request_update_volume.invoke_void_i32(
    self.0,
    direction,
  )
}

///|
let m_media_router_route_group__route_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"getRouteCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#getRouteCount()>
pub fn MediaRouter_RouteGroup::route_count(
  self : MediaRouter_RouteGroup,
) -> Int32 {
  let value = m_media_router_route_group__route_count.invoke_i32_0(self.0)
  value
}

///|
let m_media_router_route_group__set_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"setIconDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set an icon that will be used to represent this group.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#setIconDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MediaRouter_RouteGroup::set_icon_drawable(
  self : MediaRouter_RouteGroup,
  icon : T,
) -> Unit {
  m_media_router_route_group__set_icon_drawable.invoke_void_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_media_router_route_group__set_icon_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"setIconResource", b"(I)V", false,
)

///|
/// Set an icon that will be used to represent this group.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#setIconResource(int)>
pub fn MediaRouter_RouteGroup::set_icon_resource(
  self : MediaRouter_RouteGroup,
  res_id : Int32,
) -> Unit {
  m_media_router_route_group__set_icon_resource.invoke_void_i32(self.0, res_id)
}

///|
let m_media_router_route_group__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteGroup", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteGroup#toString()>
pub fn MediaRouter_RouteGroup::to_string_(
  self : MediaRouter_RouteGroup,
) -> String? {
  let value = m_media_router_route_group__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter_RouteGroup::cast(
  obj : T,
) -> MediaRouter_RouteGroup? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the user-visible name of the route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getName()>
pub fn MediaRouter_RouteGroup::name(
  self : MediaRouter_RouteGroup,
) -> @JavaLang.CharSequence? {
  self.as_media_router_route_info().name()
}

///|
/// Return the properly localized/resource user-visible name of this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getName(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaRouter_RouteGroup::get_name(
  self : MediaRouter_RouteGroup,
  context : T,
) -> @JavaLang.CharSequence? {
  self.as_media_router_route_info().get_name(context)
}

///|
/// Gets the user-visible description of the route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getDescription()>
pub fn MediaRouter_RouteGroup::description(
  self : MediaRouter_RouteGroup,
) -> @JavaLang.CharSequence? {
  self.as_media_router_route_info().description()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getStatus()>
pub fn MediaRouter_RouteGroup::status(
  self : MediaRouter_RouteGroup,
) -> @JavaLang.CharSequence? {
  self.as_media_router_route_info().status()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getSupportedTypes()>
pub fn MediaRouter_RouteGroup::supported_types(
  self : MediaRouter_RouteGroup,
) -> Int32 {
  self.as_media_router_route_info().supported_types()
}

///|
/// Gets the type of the receiver device associated with this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getDeviceType()>
pub fn MediaRouter_RouteGroup::device_type(
  self : MediaRouter_RouteGroup,
) -> Int32 {
  self.as_media_router_route_info().device_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getGroup()>
pub fn MediaRouter_RouteGroup::group(
  self : MediaRouter_RouteGroup,
) -> MediaRouter_RouteGroup? {
  self.as_media_router_route_info().group()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getCategory()>
pub fn MediaRouter_RouteGroup::category(
  self : MediaRouter_RouteGroup,
) -> MediaRouter_RouteCategory? {
  self.as_media_router_route_info().category()
}

///|
/// Get the icon representing this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getIconDrawable()>
pub fn MediaRouter_RouteGroup::icon_drawable(
  self : MediaRouter_RouteGroup,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_media_router_route_info().icon_drawable()
}

///|
/// Set an application-specific tag object for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaRouter_RouteGroup::set_tag(
  self : MediaRouter_RouteGroup,
  tag : T,
) -> Unit {
  self.as_media_router_route_info().set_tag(tag)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getTag()>
pub fn MediaRouter_RouteGroup::tag(
  self : MediaRouter_RouteGroup,
) -> @JavaLang.Object? {
  self.as_media_router_route_info().tag()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPlaybackType()>
pub fn MediaRouter_RouteGroup::playback_type(
  self : MediaRouter_RouteGroup,
) -> Int32 {
  self.as_media_router_route_info().playback_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPlaybackStream()>
pub fn MediaRouter_RouteGroup::playback_stream(
  self : MediaRouter_RouteGroup,
) -> Int32 {
  self.as_media_router_route_info().playback_stream()
}

///|
/// Return the current volume for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolume()>
pub fn MediaRouter_RouteGroup::volume(self : MediaRouter_RouteGroup) -> Int32 {
  self.as_media_router_route_info().volume()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolumeMax()>
pub fn MediaRouter_RouteGroup::volume_max(
  self : MediaRouter_RouteGroup,
) -> Int32 {
  self.as_media_router_route_info().volume_max()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolumeHandling()>
pub fn MediaRouter_RouteGroup::volume_handling(
  self : MediaRouter_RouteGroup,
) -> Int32 {
  self.as_media_router_route_info().volume_handling()
}

///|
/// Gets the `Display` that should be used by the application to show a `android.app.Presentation` on an external display when this route is selected.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPresentationDisplay()>
pub fn MediaRouter_RouteGroup::presentation_display(
  self : MediaRouter_RouteGroup,
) -> @AndroidView.Display? {
  self.as_media_router_route_info().presentation_display()
}

///|
/// Returns true if this route is enabled and may be selected.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#isEnabled()>
pub fn MediaRouter_RouteGroup::is_enabled(
  self : MediaRouter_RouteGroup,
) -> Bool {
  self.as_media_router_route_info().is_enabled()
}

///|
/// Returns true if the route is in the process of connecting and is not yet ready for use.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#isConnecting()>
pub fn MediaRouter_RouteGroup::is_connecting(
  self : MediaRouter_RouteGroup,
) -> Bool {
  self.as_media_router_route_info().is_connecting()
}
