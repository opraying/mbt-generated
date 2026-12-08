///|
/// Describes a routing session which is created when a media route is selected.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo>
/// java: android.media.RoutingSessionInfo
pub struct RoutingSessionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RoutingSessionInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RoutingSessionInfo with fn from_jobject(obj) {
  RoutingSessionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for RoutingSessionInfo with fn static_class_name() {
  Some(b"android/media/RoutingSessionInfo")
}

///|
pub impl Eq for RoutingSessionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RoutingSessionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RoutingSessionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RoutingSessionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RoutingSessionInfo with Eq::{equal, not_equal}

///|
pub extend RoutingSessionInfo with Hash::{hash_combine, hash}

///|
pub extend RoutingSessionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for RoutingSessionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RoutingSessionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RoutingSessionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsRoutingSessionInfo {
  fn as_routing_session_info(Self) -> RoutingSessionInfo
}

///|
pub impl IsRoutingSessionInfo for RoutingSessionInfo with fn as_routing_session_info(
  self,
) {
  self
}

///|
pub extend RoutingSessionInfo with IsRoutingSessionInfo::{
  as_routing_session_info,
}

///|
pub impl @AndroidOs.IsParcelable for RoutingSessionInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RoutingSessionInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RoutingSessionInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RoutingSessionInfo with @JavaLang.IsObject::{as_object}

///|
let f_routing_session_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/RoutingSessionInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/RoutingSessionInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#CREATOR>
pub fn RoutingSessionInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_routing_session_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#TRANSFER_REASON_APP>
pub const RoutingSessionInfo_TRANSFER_REASON_APP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#TRANSFER_REASON_FALLBACK>
pub const RoutingSessionInfo_TRANSFER_REASON_FALLBACK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#TRANSFER_REASON_SYSTEM_REQUEST>
pub const RoutingSessionInfo_TRANSFER_REASON_SYSTEM_REQUEST : Int32 = 1

///|
let m_routing_session_info__client_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getClientPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the client package name of the session
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getClientPackageName()>
pub fn RoutingSessionInfo::client_package_name(
  self : RoutingSessionInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__client_package_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn RoutingSessionInfo::client_package_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__control_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getControlHints", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Gets the control hints
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getControlHints()>
pub fn RoutingSessionInfo::control_hints(
  self : RoutingSessionInfo,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__control_hints.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn RoutingSessionInfo::control_hints_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#describeContents()>
pub fn RoutingSessionInfo::describe_contents(
  self : RoutingSessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn RoutingSessionInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__deselectable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getDeselectableRoutes", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of IDs of deselectable routes for the session.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getDeselectableRoutes()>
pub fn RoutingSessionInfo::deselectable_routes(
  self : RoutingSessionInfo,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__deselectable_routes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo::deselectable_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RoutingSessionInfo::equals(
  self : RoutingSessionInfo,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_routing_session_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn RoutingSessionInfo::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#hashCode()>
pub fn RoutingSessionInfo::hash_code(
  self : RoutingSessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn RoutingSessionInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Gets the id of the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getId()>
pub fn RoutingSessionInfo::id(
  self : RoutingSessionInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn RoutingSessionInfo::id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the user-visible name of the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getName()>
pub fn RoutingSessionInfo::name(
  self : RoutingSessionInfo,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn RoutingSessionInfo::name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__selectable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getSelectableRoutes", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of IDs of selectable routes for the session.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getSelectableRoutes()>
pub fn RoutingSessionInfo::selectable_routes(
  self : RoutingSessionInfo,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__selectable_routes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo::selectable_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__selected_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getSelectedRoutes", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of IDs of selected routes for the session.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getSelectedRoutes()>
pub fn RoutingSessionInfo::selected_routes(
  self : RoutingSessionInfo,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__selected_routes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo::selected_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#toString()>
pub fn RoutingSessionInfo::to_string_(
  self : RoutingSessionInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn RoutingSessionInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__transfer_reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getTransferReason", b"()I", false,
)

///|
/// Returns the transfer reason for this routing session.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getTransferReason()>
pub fn RoutingSessionInfo::transfer_reason(
  self : RoutingSessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_routing_session_info__transfer_reason.invoke_i32_0(self.0)
  value
}

///|
pub fn RoutingSessionInfo::transfer_reason_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_routing_session_info__transferable_routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getTransferableRoutes", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of IDs of transferable routes for the session.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getTransferableRoutes()>
pub fn RoutingSessionInfo::transferable_routes(
  self : RoutingSessionInfo,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__transferable_routes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn RoutingSessionInfo::transferable_routes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getVolume", b"()I", false,
)

///|
/// Gets the current volume of the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getVolume()>
pub fn RoutingSessionInfo::volume(
  self : RoutingSessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__volume.invoke_i32_0(self.0)
  value
}

///|
pub fn RoutingSessionInfo::volume_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__volume_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getVolumeHandling", b"()I", false,
)

///|
/// Gets the information about how volume is handled on the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getVolumeHandling()>
pub fn RoutingSessionInfo::volume_handling(
  self : RoutingSessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__volume_handling.invoke_i32_0(self.0)
  value
}

///|
pub fn RoutingSessionInfo::volume_handling_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__volume_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"getVolumeMax", b"()I", false,
)

///|
/// Gets the maximum volume of the session.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#getVolumeMax()>
pub fn RoutingSessionInfo::volume_max(
  self : RoutingSessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_routing_session_info__volume_max.invoke_i32_0(self.0)
  value
}

///|
pub fn RoutingSessionInfo::volume_max_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_routing_session_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RoutingSessionInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RoutingSessionInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RoutingSessionInfo::write_to_parcel(
  self : RoutingSessionInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_routing_session_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RoutingSessionInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] RoutingSessionInfo::cast(
  obj : T,
) -> RoutingSessionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
