///|
/// Information about a media route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo>
/// java: android.media.MediaRouter$RouteInfo
pub struct MediaRouter_RouteInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteInfo with fn from_jobject(
  obj,
) {
  MediaRouter_RouteInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter_RouteInfo with fn static_class_name() {
  Some(b"android/media/MediaRouter$RouteInfo")
}

///|
pub impl Eq for MediaRouter_RouteInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter_RouteInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter_RouteInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter_RouteInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter_RouteInfo with Eq::{equal, not_equal}

///|
pub extend MediaRouter_RouteInfo with Hash::{hash_combine, hash}

///|
pub extend MediaRouter_RouteInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter_RouteInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter_RouteInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter_RouteInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter_RouteInfo {
  fn as_media_router_route_info(Self) -> MediaRouter_RouteInfo
}

///|
pub impl IsMediaRouter_RouteInfo for MediaRouter_RouteInfo with fn as_media_router_route_info(
  self,
) {
  self
}

///|
pub extend MediaRouter_RouteInfo with IsMediaRouter_RouteInfo::{
  as_media_router_route_info,
}

///|
pub impl @JavaLang.IsObject for MediaRouter_RouteInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter_RouteInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#DEVICE_TYPE_BLUETOOTH>
pub const MediaRouter_RouteInfo_DEVICE_TYPE_BLUETOOTH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#DEVICE_TYPE_SPEAKER>
pub const MediaRouter_RouteInfo_DEVICE_TYPE_SPEAKER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#DEVICE_TYPE_TV>
pub const MediaRouter_RouteInfo_DEVICE_TYPE_TV : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#DEVICE_TYPE_UNKNOWN>
pub const MediaRouter_RouteInfo_DEVICE_TYPE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#PLAYBACK_TYPE_LOCAL>
pub const MediaRouter_RouteInfo_PLAYBACK_TYPE_LOCAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#PLAYBACK_TYPE_REMOTE>
pub const MediaRouter_RouteInfo_PLAYBACK_TYPE_REMOTE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#PLAYBACK_VOLUME_FIXED>
pub const MediaRouter_RouteInfo_PLAYBACK_VOLUME_FIXED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#PLAYBACK_VOLUME_VARIABLE>
pub const MediaRouter_RouteInfo_PLAYBACK_VOLUME_VARIABLE : Int32 = 1

///|
let m_media_router_route_info__category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getCategory", b"()Landroid/media/MediaRouter$RouteCategory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getCategory()>
pub fn MediaRouter_RouteInfo::category(
  self : MediaRouter_RouteInfo,
) -> MediaRouter_RouteCategory? {
  let value = m_media_router_route_info__category.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteCategory::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the user-visible description of the route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getDescription()>
pub fn MediaRouter_RouteInfo::description(
  self : MediaRouter_RouteInfo,
) -> @JavaLang.CharSequence? {
  let value = m_media_router_route_info__description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__device_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getDeviceType", b"()I", false,
)

///|
/// Gets the type of the receiver device associated with this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getDeviceType()>
pub fn MediaRouter_RouteInfo::device_type(
  self : MediaRouter_RouteInfo,
) -> Int32 {
  let value = m_media_router_route_info__device_type.invoke_i32_0(self.0)
  value
}

///|
let m_media_router_route_info__get_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getName", b"(Landroid/content/Context;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Return the properly localized/resource user-visible name of this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getName(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaRouter_RouteInfo::get_name(
  self : MediaRouter_RouteInfo,
  context : T,
) -> @JavaLang.CharSequence? {
  let value = m_media_router_route_info__get_name.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getGroup", b"()Landroid/media/MediaRouter$RouteGroup;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getGroup()>
pub fn MediaRouter_RouteInfo::group(
  self : MediaRouter_RouteInfo,
) -> MediaRouter_RouteGroup? {
  let value = m_media_router_route_info__group.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaRouter_RouteGroup::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getIconDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Get the icon representing this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getIconDrawable()>
pub fn MediaRouter_RouteInfo::icon_drawable(
  self : MediaRouter_RouteInfo,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_media_router_route_info__icon_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__is_connecting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"isConnecting", b"()Z", false,
)

///|
/// Returns true if the route is in the process of connecting and is not yet ready for use.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#isConnecting()>
pub fn MediaRouter_RouteInfo::is_connecting(
  self : MediaRouter_RouteInfo,
) -> Bool {
  let value = m_media_router_route_info__is_connecting.invoke_bool_0(self.0)
  value
}

///|
let m_media_router_route_info__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"isEnabled", b"()Z", false,
)

///|
/// Returns true if this route is enabled and may be selected.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#isEnabled()>
pub fn MediaRouter_RouteInfo::is_enabled(self : MediaRouter_RouteInfo) -> Bool {
  let value = m_media_router_route_info__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_media_router_route_info__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the user-visible name of the route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getName()>
pub fn MediaRouter_RouteInfo::name(
  self : MediaRouter_RouteInfo,
) -> @JavaLang.CharSequence? {
  let value = m_media_router_route_info__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__playback_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getPlaybackStream", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPlaybackStream()>
pub fn MediaRouter_RouteInfo::playback_stream(
  self : MediaRouter_RouteInfo,
) -> Int32 {
  let value = m_media_router_route_info__playback_stream.invoke_i32_0(self.0)
  value
}

///|
let m_media_router_route_info__playback_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getPlaybackType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPlaybackType()>
pub fn MediaRouter_RouteInfo::playback_type(
  self : MediaRouter_RouteInfo,
) -> Int32 {
  let value = m_media_router_route_info__playback_type.invoke_i32_0(self.0)
  value
}

///|
let m_media_router_route_info__presentation_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getPresentationDisplay", b"()Landroid/view/Display;",
  false,
)

///|
/// Gets the `Display` that should be used by the application to show a `android.app.Presentation` on an external display when this route is selected.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getPresentationDisplay()>
pub fn MediaRouter_RouteInfo::presentation_display(
  self : MediaRouter_RouteInfo,
) -> @AndroidView.Display? {
  let value = m_media_router_route_info__presentation_display.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Display::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__request_set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"requestSetVolume", b"(I)V", false,
)

///|
/// Request a volume change for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#requestSetVolume(int)>
pub fn MediaRouter_RouteInfo::request_set_volume(
  self : MediaRouter_RouteInfo,
  volume : Int32,
) -> Unit {
  m_media_router_route_info__request_set_volume.invoke_void_i32(self.0, volume)
}

///|
let m_media_router_route_info__request_update_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"requestUpdateVolume", b"(I)V", false,
)

///|
/// Request an incremental volume update for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#requestUpdateVolume(int)>
pub fn MediaRouter_RouteInfo::request_update_volume(
  self : MediaRouter_RouteInfo,
  direction : Int32,
) -> Unit {
  m_media_router_route_info__request_update_volume.invoke_void_i32(
    self.0,
    direction,
  )
}

///|
let m_media_router_route_info__set_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"setTag", b"(Ljava/lang/Object;)V", false,
)

///|
/// Set an application-specific tag object for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaRouter_RouteInfo::set_tag(
  self : MediaRouter_RouteInfo,
  tag : T,
) -> Unit {
  m_media_router_route_info__set_tag.invoke_void_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
}

///|
let m_media_router_route_info__status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getStatus", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getStatus()>
pub fn MediaRouter_RouteInfo::status(
  self : MediaRouter_RouteInfo,
) -> @JavaLang.CharSequence? {
  let value = m_media_router_route_info__status.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__supported_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getSupportedTypes", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getSupportedTypes()>
pub fn MediaRouter_RouteInfo::supported_types(
  self : MediaRouter_RouteInfo,
) -> Int32 {
  let value = m_media_router_route_info__supported_types.invoke_i32_0(self.0)
  value
}

///|
let m_media_router_route_info__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getTag", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getTag()>
pub fn MediaRouter_RouteInfo::tag(
  self : MediaRouter_RouteInfo,
) -> @JavaLang.Object? {
  let value = m_media_router_route_info__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_media_router_route_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#toString()>
pub fn MediaRouter_RouteInfo::to_string_(
  self : MediaRouter_RouteInfo,
) -> String? {
  let value = m_media_router_route_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_media_router_route_info__volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getVolume", b"()I", false,
)

///|
/// Return the current volume for this route.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolume()>
pub fn MediaRouter_RouteInfo::volume(self : MediaRouter_RouteInfo) -> Int32 {
  let value = m_media_router_route_info__volume.invoke_i32_0(self.0)
  value
}

///|
let m_media_router_route_info__volume_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getVolumeHandling", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolumeHandling()>
pub fn MediaRouter_RouteInfo::volume_handling(
  self : MediaRouter_RouteInfo,
) -> Int32 {
  let value = m_media_router_route_info__volume_handling.invoke_i32_0(self.0)
  value
}

///|
let m_media_router_route_info__volume_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter$RouteInfo", b"getVolumeMax", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.RouteInfo#getVolumeMax()>
pub fn MediaRouter_RouteInfo::volume_max(self : MediaRouter_RouteInfo) -> Int32 {
  let value = m_media_router_route_info__volume_max.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter_RouteInfo::cast(
  obj : T,
) -> MediaRouter_RouteInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
