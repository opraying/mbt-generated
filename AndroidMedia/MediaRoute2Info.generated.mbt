///|
/// Describes the properties of a route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info>
/// java: android.media.MediaRoute2Info
pub struct MediaRoute2Info(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRoute2Info with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRoute2Info with fn from_jobject(obj) {
  MediaRoute2Info(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRoute2Info with fn static_class_name() {
  Some(b"android/media/MediaRoute2Info")
}

///|
pub impl Eq for MediaRoute2Info with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRoute2Info with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRoute2Info with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRoute2Info with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRoute2Info with Eq::{equal, not_equal}

///|
pub extend MediaRoute2Info with Hash::{hash_combine, hash}

///|
pub extend MediaRoute2Info with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRoute2Info with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRoute2Info",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRoute2Info with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRoute2Info {
  fn as_media_route2info(Self) -> MediaRoute2Info
}

///|
pub impl IsMediaRoute2Info for MediaRoute2Info with fn as_media_route2info(self) {
  self
}

///|
pub extend MediaRoute2Info with IsMediaRoute2Info::{as_media_route2info}

///|
pub impl @AndroidOs.IsParcelable for MediaRoute2Info with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MediaRoute2Info with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for MediaRoute2Info with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRoute2Info with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#CONNECTION_STATE_CONNECTED>
pub const MediaRoute2Info_CONNECTION_STATE_CONNECTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#CONNECTION_STATE_CONNECTING>
pub const MediaRoute2Info_CONNECTION_STATE_CONNECTING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#CONNECTION_STATE_DISCONNECTED>
pub const MediaRoute2Info_CONNECTION_STATE_DISCONNECTED : Int32 = 0

///|
let f_media_route2info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaRoute2Info", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/MediaRoute2Info;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#CREATOR>
pub fn MediaRoute2Info::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_media_route2info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#FEATURE_LIVE_AUDIO>
pub const MediaRoute2Info_FEATURE_LIVE_AUDIO : String = "android.media.route.feature.LIVE_AUDIO"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#FEATURE_LIVE_VIDEO>
pub const MediaRoute2Info_FEATURE_LIVE_VIDEO : String = "android.media.route.feature.LIVE_VIDEO"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#FEATURE_REMOTE_AUDIO_PLAYBACK>
pub const MediaRoute2Info_FEATURE_REMOTE_AUDIO_PLAYBACK : String = "android.media.route.feature.REMOTE_AUDIO_PLAYBACK"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#FEATURE_REMOTE_PLAYBACK>
pub const MediaRoute2Info_FEATURE_REMOTE_PLAYBACK : String = "android.media.route.feature.REMOTE_PLAYBACK"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#FEATURE_REMOTE_VIDEO_PLAYBACK>
pub const MediaRoute2Info_FEATURE_REMOTE_VIDEO_PLAYBACK : String = "android.media.route.feature.REMOTE_VIDEO_PLAYBACK"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#PLAYBACK_VOLUME_FIXED>
pub const MediaRoute2Info_PLAYBACK_VOLUME_FIXED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#PLAYBACK_VOLUME_VARIABLE>
pub const MediaRoute2Info_PLAYBACK_VOLUME_VARIABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#SUITABILITY_STATUS_NOT_SUITABLE_FOR_TRANSFER>
pub const MediaRoute2Info_SUITABILITY_STATUS_NOT_SUITABLE_FOR_TRANSFER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#SUITABILITY_STATUS_SUITABLE_FOR_DEFAULT_TRANSFER>
pub const MediaRoute2Info_SUITABILITY_STATUS_SUITABLE_FOR_DEFAULT_TRANSFER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#SUITABILITY_STATUS_SUITABLE_FOR_MANUAL_TRANSFER>
pub const MediaRoute2Info_SUITABILITY_STATUS_SUITABLE_FOR_MANUAL_TRANSFER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_BLE_HEADSET>
pub const MediaRoute2Info_TYPE_BLE_HEADSET : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_BLUETOOTH_A2DP>
pub const MediaRoute2Info_TYPE_BLUETOOTH_A2DP : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_BUILTIN_SPEAKER>
pub const MediaRoute2Info_TYPE_BUILTIN_SPEAKER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_DOCK>
pub const MediaRoute2Info_TYPE_DOCK : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_GROUP>
pub const MediaRoute2Info_TYPE_GROUP : Int32 = 2000

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_HDMI>
pub const MediaRoute2Info_TYPE_HDMI : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_HDMI_ARC>
pub const MediaRoute2Info_TYPE_HDMI_ARC : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_HDMI_EARC>
pub const MediaRoute2Info_TYPE_HDMI_EARC : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_HEARING_AID>
pub const MediaRoute2Info_TYPE_HEARING_AID : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_AUDIO_VIDEO_RECEIVER>
pub const MediaRoute2Info_TYPE_REMOTE_AUDIO_VIDEO_RECEIVER : Int32 = 1003

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_CAR>
pub const MediaRoute2Info_TYPE_REMOTE_CAR : Int32 = 1008

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_COMPUTER>
pub const MediaRoute2Info_TYPE_REMOTE_COMPUTER : Int32 = 1006

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_GAME_CONSOLE>
pub const MediaRoute2Info_TYPE_REMOTE_GAME_CONSOLE : Int32 = 1007

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_SMARTPHONE>
pub const MediaRoute2Info_TYPE_REMOTE_SMARTPHONE : Int32 = 1010

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_SMARTWATCH>
pub const MediaRoute2Info_TYPE_REMOTE_SMARTWATCH : Int32 = 1009

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_SPEAKER>
pub const MediaRoute2Info_TYPE_REMOTE_SPEAKER : Int32 = 1002

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_TABLET>
pub const MediaRoute2Info_TYPE_REMOTE_TABLET : Int32 = 1004

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_TABLET_DOCKED>
pub const MediaRoute2Info_TYPE_REMOTE_TABLET_DOCKED : Int32 = 1005

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_REMOTE_TV>
pub const MediaRoute2Info_TYPE_REMOTE_TV : Int32 = 1001

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_UNKNOWN>
pub const MediaRoute2Info_TYPE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_USB_ACCESSORY>
pub const MediaRoute2Info_TYPE_USB_ACCESSORY : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_USB_DEVICE>
pub const MediaRoute2Info_TYPE_USB_DEVICE : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_USB_HEADSET>
pub const MediaRoute2Info_TYPE_USB_HEADSET : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_WIRED_HEADPHONES>
pub const MediaRoute2Info_TYPE_WIRED_HEADPHONES : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#TYPE_WIRED_HEADSET>
pub const MediaRoute2Info_TYPE_WIRED_HEADSET : Int32 = 3

///|
let m_media_route2info__client_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getClientPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the package name of the app using the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getClientPackageName()>
pub fn MediaRoute2Info::client_package_name(
  self : MediaRoute2Info,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__client_package_name.invoke_string_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::client_package_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getConnectionState", b"()I", false,
)

///|
/// Gets the connection state of the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getConnectionState()>
pub fn MediaRoute2Info::connection_state(
  self : MediaRoute2Info,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__connection_state.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::connection_state_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__deduplication_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getDeduplicationIds", b"()Ljava/util/Set;",
  false,
)

///|
/// Gets the deduplication IDs associated to the route.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getDeduplicationIds()>
pub fn MediaRoute2Info::deduplication_ids(
  self : MediaRoute2Info,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_route2info__deduplication_ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info::deduplication_ids_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_route2info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#describeContents()>
pub fn MediaRoute2Info::describe_contents(
  self : MediaRoute2Info,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the user-visible description of the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getDescription()>
pub fn MediaRoute2Info::description(
  self : MediaRoute2Info,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn MediaRoute2Info::description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaRoute2Info::equals(
  self : MediaRoute2Info,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn MediaRoute2Info::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Gets an optional bundle with extra data.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getExtras()>
pub fn MediaRoute2Info::extras(
  self : MediaRoute2Info,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn MediaRoute2Info::extras_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getFeatures", b"()Ljava/util/List;", false,
)

///|
/// Gets the supported features of the route.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getFeatures()>
pub fn MediaRoute2Info::features(
  self : MediaRoute2Info,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__features.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info::features_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getType", b"()I", false,
)

///|
/// Returns the type of this route.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getType()>
pub fn MediaRoute2Info::get_type(
  self : MediaRoute2Info,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_route2info__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::get_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_route2info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#hashCode()>
pub fn MediaRoute2Info::hash_code(
  self : MediaRoute2Info,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__icon_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getIconUri", b"()Landroid/net/Uri;", false,
)

///|
/// Gets the URI of the icon representing this route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getIconUri()>
pub fn MediaRoute2Info::icon_uri(
  self : MediaRoute2Info,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__icon_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn MediaRoute2Info::icon_uri_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Gets the id of the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getId()>
pub fn MediaRoute2Info::id(
  self : MediaRoute2Info,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaRoute2Info::id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__is_system_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"isSystemRoute", b"()Z", false,
)

///|
/// Returns whether the route is a system route or not.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#isSystemRoute()>
pub fn MediaRoute2Info::is_system_route(
  self : MediaRoute2Info,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__is_system_route.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::is_system_route_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getName", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Gets the user-visible name of the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getName()>
pub fn MediaRoute2Info::name(
  self : MediaRoute2Info,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__name.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info::name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__suitability_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getSuitabilityStatus", b"()I", false,
)

///|
/// Returns the route suitability status.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getSuitabilityStatus()>
pub fn MediaRoute2Info::suitability_status(
  self : MediaRoute2Info,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_route2info__suitability_status.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::suitability_status_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_route2info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#toString()>
pub fn MediaRoute2Info::to_string_(
  self : MediaRoute2Info,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getVolume", b"()I", false,
)

///|
/// Gets the current volume of the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getVolume()>
pub fn MediaRoute2Info::volume(
  self : MediaRoute2Info,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__volume.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::volume_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__volume_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getVolumeHandling", b"()I", false,
)

///|
/// Gets information about how volume is handled on the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getVolumeHandling()>
pub fn MediaRoute2Info::volume_handling(
  self : MediaRoute2Info,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__volume_handling.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::volume_handling_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__volume_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"getVolumeMax", b"()I", false,
)

///|
/// Gets the maximum volume of the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#getVolumeMax()>
pub fn MediaRoute2Info::volume_max(
  self : MediaRoute2Info,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info__volume_max.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaRoute2Info::volume_max_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MediaRoute2Info::write_to_parcel(
  self : MediaRoute2Info,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_route2info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn MediaRoute2Info::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRoute2Info::cast(
  obj : T,
) -> MediaRoute2Info? {
  @JniRuntime.cast(obj.as_jobject())
}
