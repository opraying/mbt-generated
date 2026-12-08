///|
/// Information about a route that the application may define and modify.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo>
/// java: android.media.MediaRouter$UserRouteInfo
pub struct MediaRouter_UserRouteInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter_UserRouteInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter_UserRouteInfo with fn from_jobject(
  obj,
) {
  MediaRouter_UserRouteInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter_UserRouteInfo with fn static_class_name() {
  Some(b"android/media/MediaRouter$UserRouteInfo")
}

///|
pub impl Eq for MediaRouter_UserRouteInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter_UserRouteInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter_UserRouteInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter_UserRouteInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter_UserRouteInfo with Eq::{equal, not_equal}

///|
pub extend MediaRouter_UserRouteInfo with Hash::{hash_combine, hash}

///|
pub extend MediaRouter_UserRouteInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter_UserRouteInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter_UserRouteInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter_UserRouteInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter_UserRouteInfo {
  fn as_media_router_user_route_info(Self) -> MediaRouter_UserRouteInfo
}

///|
pub impl IsMediaRouter_UserRouteInfo for MediaRouter_UserRouteInfo with fn as_media_router_user_route_info(
  self,
) {
  self
}

///|
pub extend MediaRouter_UserRouteInfo with IsMediaRouter_UserRouteInfo::{
  as_media_router_user_route_info,
}

///|
pub impl IsMediaRouter_RouteInfo for MediaRouter_UserRouteInfo with fn as_media_router_route_info(
  self,
) {
  MediaRouter_RouteInfo::from_jobject(self.0)
}

///|
pub extend MediaRouter_UserRouteInfo with IsMediaRouter_RouteInfo::{
  as_media_router_route_info,
}

///|
pub impl @JavaLang.IsObject for MediaRouter_UserRouteInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter_UserRouteInfo with @JavaLang.IsObject::{as_object}

///|
let m_media_router_user_route_info__remote_control_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"getRemoteControlClient", b"()Landroid/media/RemoteControlClient;",
  false,
)

///|
/// Retrieve the RemoteControlClient associated with this route, if one has been set.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#getRemoteControlClient()>
pub fn MediaRouter_UserRouteInfo::remote_control_client(
  self : MediaRouter_UserRouteInfo,
) -> RemoteControlClient? {
  let value = m_media_router_user_route_info__remote_control_client.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RemoteControlClient::from_jobject(obj))
  }
}

///|
let m_media_router_user_route_info__request_set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"requestSetVolume", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#requestSetVolume(int)>
pub fn MediaRouter_UserRouteInfo::request_set_volume(
  self : MediaRouter_UserRouteInfo,
  volume : Int32,
) -> Unit {
  m_media_router_user_route_info__request_set_volume.invoke_void_i32(
    self.0,
    volume,
  )
}

///|
let m_media_router_user_route_info__request_update_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"requestUpdateVolume", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#requestUpdateVolume(int)>
pub fn MediaRouter_UserRouteInfo::request_update_volume(
  self : MediaRouter_UserRouteInfo,
  direction : Int32,
) -> Unit {
  m_media_router_user_route_info__request_update_volume.invoke_void_i32(
    self.0,
    direction,
  )
}

///|
let m_media_router_user_route_info__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setDescription", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the user-visible description of this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaRouter_UserRouteInfo::set_description(
  self : MediaRouter_UserRouteInfo,
  description : T,
) -> Unit {
  m_media_router_user_route_info__set_description.invoke_void_obj(
    self.0,
    description.to_char_sequence(),
  )
}

///|
let m_media_router_user_route_info__set_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setIconDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set an icon that will be used to represent this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setIconDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MediaRouter_UserRouteInfo::set_icon_drawable(
  self : MediaRouter_UserRouteInfo,
  icon : T,
) -> Unit {
  m_media_router_user_route_info__set_icon_drawable.invoke_void_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_media_router_user_route_info__set_icon_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setIconResource", b"(I)V", false,
)

///|
/// Set an icon that will be used to represent this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setIconResource(int)>
pub fn MediaRouter_UserRouteInfo::set_icon_resource(
  self : MediaRouter_UserRouteInfo,
  res_id : Int32,
) -> Unit {
  m_media_router_user_route_info__set_icon_resource.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_media_router_user_route_info__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setName", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the user-visible name of this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaRouter_UserRouteInfo::set_name(
  self : MediaRouter_UserRouteInfo,
  name : T,
) -> Unit {
  m_media_router_user_route_info__set_name.invoke_void_obj(
    self.0,
    name.to_char_sequence(),
  )
}

///|
let m_media_router_user_route_info__set_name_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setName", b"(I)V", false,
)

///|
/// Set the user-visible name of this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setName(int)>
pub fn MediaRouter_UserRouteInfo::set_name_int(
  self : MediaRouter_UserRouteInfo,
  res_id : Int32,
) -> Unit {
  m_media_router_user_route_info__set_name_int.invoke_void_i32(self.0, res_id)
}

///|
let m_media_router_user_route_info__set_playback_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setPlaybackStream", b"(I)V", false,
)

///|
/// Defines over what stream type the media is presented.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setPlaybackStream(int)>
pub fn MediaRouter_UserRouteInfo::set_playback_stream(
  self : MediaRouter_UserRouteInfo,
  stream : Int32,
) -> Unit {
  m_media_router_user_route_info__set_playback_stream.invoke_void_i32(
    self.0,
    stream,
  )
}

///|
let m_media_router_user_route_info__set_playback_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setPlaybackType", b"(I)V", false,
)

///|
/// Defines whether playback associated with this route is "local" (`RouteInfo#PLAYBACK_TYPE_LOCAL`) or "remote" (`RouteInfo#PLAYBACK_TYPE_REMOTE`).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setPlaybackType(int)>
pub fn MediaRouter_UserRouteInfo::set_playback_type(
  self : MediaRouter_UserRouteInfo,
  type_ : Int32,
) -> Unit {
  m_media_router_user_route_info__set_playback_type.invoke_void_i32(
    self.0,
    type_,
  )
}

///|
let m_media_router_user_route_info__set_remote_control_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setRemoteControlClient", b"(Landroid/media/RemoteControlClient;)V",
  false,
)

///|
/// Set the RemoteControlClient responsible for reporting playback info for this user route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setRemoteControlClient(android.media.RemoteControlClient)>
pub fn[T : IsRemoteControlClient] MediaRouter_UserRouteInfo::set_remote_control_client(
  self : MediaRouter_UserRouteInfo,
  rcc : T,
) -> Unit {
  m_media_router_user_route_info__set_remote_control_client.invoke_void_obj(
    self.0,
    rcc.as_remote_control_client().as_jobject(),
  )
}

///|
let m_media_router_user_route_info__set_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setStatus", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the current user-visible status for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setStatus(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaRouter_UserRouteInfo::set_status(
  self : MediaRouter_UserRouteInfo,
  status : T,
) -> Unit {
  m_media_router_user_route_info__set_status.invoke_void_obj(
    self.0,
    status.to_char_sequence(),
  )
}

///|
let m_media_router_user_route_info__set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setVolume", b"(I)V", false,
)

///|
/// Defines at what volume the playback associated with this route is performed (for user feedback purposes).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setVolume(int)>
pub fn MediaRouter_UserRouteInfo::set_volume(
  self : MediaRouter_UserRouteInfo,
  volume : Int32,
) -> Unit {
  m_media_router_user_route_info__set_volume.invoke_void_i32(self.0, volume)
}

///|
let m_media_router_user_route_info__set_volume_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setVolumeCallback", b"(Landroid/media/MediaRouter$VolumeCallback;)V",
  false,
)

///|
/// Set a callback to be notified of volume update requests
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setVolumeCallback(android.media.MediaRouter.VolumeCallback)>
pub fn[T : IsMediaRouter_VolumeCallback] MediaRouter_UserRouteInfo::set_volume_callback(
  self : MediaRouter_UserRouteInfo,
  vcb : T,
) -> Unit {
  m_media_router_user_route_info__set_volume_callback.invoke_void_obj(
    self.0,
    vcb.as_media_router_volume_callback().as_jobject(),
  )
}

///|
let m_media_router_user_route_info__set_volume_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setVolumeHandling", b"(I)V", false,
)

///|
/// Defines whether volume for the playback associated with this route is fixed (`RouteInfo#PLAYBACK_VOLUME_FIXED`) or can modified (`RouteInfo#PLAYBACK_VOLUME_VARIABLE`).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setVolumeHandling(int)>
pub fn MediaRouter_UserRouteInfo::set_volume_handling(
  self : MediaRouter_UserRouteInfo,
  volume_handling : Int32,
) -> Unit {
  m_media_router_user_route_info__set_volume_handling.invoke_void_i32(
    self.0,
    volume_handling,
  )
}

///|
let m_media_router_user_route_info__set_volume_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$UserRouteInfo", b"setVolumeMax", b"(I)V", false,
)

///|
/// Defines the maximum volume at which the playback associated with this route is performed (for user feedback purposes).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.UserRouteInfo#setVolumeMax(int)>
pub fn MediaRouter_UserRouteInfo::set_volume_max(
  self : MediaRouter_UserRouteInfo,
  volume_max : Int32,
) -> Unit {
  m_media_router_user_route_info__set_volume_max.invoke_void_i32(
    self.0,
    volume_max,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter_UserRouteInfo::cast(
  obj : T,
) -> MediaRouter_UserRouteInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the user-visible name of the route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getName()>
pub fn MediaRouter_UserRouteInfo::name(
  self : MediaRouter_UserRouteInfo,
) -> @JavaLang.CharSequence? {
  self.as_media_router_route_info().name()
}

///|
/// Return the properly localized/resource user-visible name of this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getName(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaRouter_UserRouteInfo::get_name(
  self : MediaRouter_UserRouteInfo,
  context : T,
) -> @JavaLang.CharSequence? {
  self.as_media_router_route_info().get_name(context)
}

///|
/// Gets the user-visible description of the route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getDescription()>
pub fn MediaRouter_UserRouteInfo::description(
  self : MediaRouter_UserRouteInfo,
) -> @JavaLang.CharSequence? {
  self.as_media_router_route_info().description()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getStatus()>
pub fn MediaRouter_UserRouteInfo::status(
  self : MediaRouter_UserRouteInfo,
) -> @JavaLang.CharSequence? {
  self.as_media_router_route_info().status()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getSupportedTypes()>
pub fn MediaRouter_UserRouteInfo::supported_types(
  self : MediaRouter_UserRouteInfo,
) -> Int32 {
  self.as_media_router_route_info().supported_types()
}

///|
/// Gets the type of the receiver device associated with this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getDeviceType()>
pub fn MediaRouter_UserRouteInfo::device_type(
  self : MediaRouter_UserRouteInfo,
) -> Int32 {
  self.as_media_router_route_info().device_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getGroup()>
pub fn MediaRouter_UserRouteInfo::group(
  self : MediaRouter_UserRouteInfo,
) -> MediaRouter_RouteGroup? {
  self.as_media_router_route_info().group()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getCategory()>
pub fn MediaRouter_UserRouteInfo::category(
  self : MediaRouter_UserRouteInfo,
) -> MediaRouter_RouteCategory? {
  self.as_media_router_route_info().category()
}

///|
/// Get the icon representing this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getIconDrawable()>
pub fn MediaRouter_UserRouteInfo::icon_drawable(
  self : MediaRouter_UserRouteInfo,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_media_router_route_info().icon_drawable()
}

///|
/// Set an application-specific tag object for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaRouter_UserRouteInfo::set_tag(
  self : MediaRouter_UserRouteInfo,
  tag : T,
) -> Unit {
  self.as_media_router_route_info().set_tag(tag)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getTag()>
pub fn MediaRouter_UserRouteInfo::tag(
  self : MediaRouter_UserRouteInfo,
) -> @JavaLang.Object? {
  self.as_media_router_route_info().tag()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPlaybackType()>
pub fn MediaRouter_UserRouteInfo::playback_type(
  self : MediaRouter_UserRouteInfo,
) -> Int32 {
  self.as_media_router_route_info().playback_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPlaybackStream()>
pub fn MediaRouter_UserRouteInfo::playback_stream(
  self : MediaRouter_UserRouteInfo,
) -> Int32 {
  self.as_media_router_route_info().playback_stream()
}

///|
/// Return the current volume for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolume()>
pub fn MediaRouter_UserRouteInfo::volume(
  self : MediaRouter_UserRouteInfo,
) -> Int32 {
  self.as_media_router_route_info().volume()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolumeMax()>
pub fn MediaRouter_UserRouteInfo::volume_max(
  self : MediaRouter_UserRouteInfo,
) -> Int32 {
  self.as_media_router_route_info().volume_max()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolumeHandling()>
pub fn MediaRouter_UserRouteInfo::volume_handling(
  self : MediaRouter_UserRouteInfo,
) -> Int32 {
  self.as_media_router_route_info().volume_handling()
}

///|
/// Gets the `Display` that should be used by the application to show a `android.app.Presentation` on an external display when this route is selected.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPresentationDisplay()>
pub fn MediaRouter_UserRouteInfo::presentation_display(
  self : MediaRouter_UserRouteInfo,
) -> @AndroidView.Display? {
  self.as_media_router_route_info().presentation_display()
}

///|
/// Returns true if this route is enabled and may be selected.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#isEnabled()>
pub fn MediaRouter_UserRouteInfo::is_enabled(
  self : MediaRouter_UserRouteInfo,
) -> Bool {
  self.as_media_router_route_info().is_enabled()
}

///|
/// Returns true if the route is in the process of connecting and is not yet ready for use.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#isConnecting()>
pub fn MediaRouter_UserRouteInfo::is_connecting(
  self : MediaRouter_UserRouteInfo,
) -> Bool {
  self.as_media_router_route_info().is_connecting()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#toString()>
pub fn MediaRouter_UserRouteInfo::to_string_(
  self : MediaRouter_UserRouteInfo,
) -> String? {
  self.as_media_router_route_info().to_string_()
}
