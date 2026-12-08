///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus>
/// java: android.bluetooth.BluetoothCodecStatus
pub struct BluetoothCodecStatus(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecStatus with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecStatus with fn from_jobject(
  obj,
) {
  BluetoothCodecStatus(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecStatus with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothCodecStatus")
}

///|
pub impl Eq for BluetoothCodecStatus with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothCodecStatus with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothCodecStatus with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothCodecStatus with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothCodecStatus with Eq::{equal, not_equal}

///|
pub extend BluetoothCodecStatus with Hash::{hash_combine, hash}

///|
pub extend BluetoothCodecStatus with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothCodecStatus with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothCodecStatus",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothCodecStatus with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothCodecStatus {
  fn as_bluetooth_codec_status(Self) -> BluetoothCodecStatus
}

///|
pub impl IsBluetoothCodecStatus for BluetoothCodecStatus with fn as_bluetooth_codec_status(
  self,
) {
  self
}

///|
pub extend BluetoothCodecStatus with IsBluetoothCodecStatus::{
  as_bluetooth_codec_status,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothCodecStatus with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothCodecStatus with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for BluetoothCodecStatus with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothCodecStatus with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_codec_status__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothCodecStatus;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#CREATOR>
pub fn BluetoothCodecStatus::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_bluetooth_codec_status__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecStatus::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#EXTRA_CODEC_STATUS>
pub const BluetoothCodecStatus_EXTRA_CODEC_STATUS : String = "android.bluetooth.extra.CODEC_STATUS"

///|
let m_bluetooth_codec_status__codec_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"getCodecConfig", b"()Landroid/bluetooth/BluetoothCodecConfig;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#getCodecConfig()>
pub fn BluetoothCodecStatus::codec_config(
  self : BluetoothCodecStatus,
) -> BluetoothCodecConfig? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status__codec_config.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BluetoothCodecConfig::from_jobject(obj))
  }
}

///|
pub fn BluetoothCodecStatus::codec_config_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status__codecs_local_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"getCodecsLocalCapabilities", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothCodecConfig;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#getCodecsLocalCapabilities()>
pub fn BluetoothCodecStatus::codecs_local_capabilities(
  self : BluetoothCodecStatus,
) -> @JavaUtil.List[BluetoothCodecConfig] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status__codecs_local_capabilities.invoke_obj_0(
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
pub fn BluetoothCodecStatus::codecs_local_capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status__codecs_selectable_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"getCodecsSelectableCapabilities",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothCodecConfig;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#getCodecsSelectableCapabilities()>
pub fn BluetoothCodecStatus::codecs_selectable_capabilities(
  self : BluetoothCodecStatus,
) -> @JavaUtil.List[BluetoothCodecConfig] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status__codecs_selectable_capabilities.invoke_obj_0(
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
pub fn BluetoothCodecStatus::codecs_selectable_capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#describeContents()>
pub fn BluetoothCodecStatus::describe_contents(
  self : BluetoothCodecStatus,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecStatus::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BluetoothCodecStatus::equals(
  self : BluetoothCodecStatus,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_bluetooth_codec_status__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn BluetoothCodecStatus::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#hashCode()>
pub fn BluetoothCodecStatus::hash_code(
  self : BluetoothCodecStatus,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecStatus::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status__is_codec_config_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"isCodecConfigSelectable", b"(Landroid/bluetooth/BluetoothCodecConfig;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#isCodecConfigSelectable(android.bluetooth.BluetoothCodecConfig)>
pub fn[T : IsBluetoothCodecConfig] BluetoothCodecStatus::is_codec_config_selectable(
  self : BluetoothCodecStatus,
  codec_config : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match codec_config {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bluetooth_codec_config().as_jobject()
  }
  let value = m_bluetooth_codec_status__is_codec_config_selectable.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn BluetoothCodecStatus::is_codec_config_selectable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#toString()>
pub fn BluetoothCodecStatus::to_string_(
  self : BluetoothCodecStatus,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn BluetoothCodecStatus::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothCodecStatus::write_to_parcel(
  self : BluetoothCodecStatus,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_bluetooth_codec_status__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn BluetoothCodecStatus::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothCodecStatus::cast(
  obj : T,
) -> BluetoothCodecStatus? {
  @JniRuntime.cast(obj.as_jobject())
}
