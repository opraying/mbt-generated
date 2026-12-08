///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus>
/// java: android.bluetooth.BluetoothLeAudioCodecStatus
pub struct BluetoothLeAudioCodecStatus(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecStatus with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecStatus with fn from_jobject(
  obj,
) {
  BluetoothLeAudioCodecStatus(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecStatus with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothLeAudioCodecStatus")
}

///|
pub impl Eq for BluetoothLeAudioCodecStatus with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothLeAudioCodecStatus with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothLeAudioCodecStatus with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothLeAudioCodecStatus with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothLeAudioCodecStatus with Eq::{equal, not_equal}

///|
pub extend BluetoothLeAudioCodecStatus with Hash::{hash_combine, hash}

///|
pub extend BluetoothLeAudioCodecStatus with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothLeAudioCodecStatus with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothLeAudioCodecStatus",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothLeAudioCodecStatus with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothLeAudioCodecStatus {
  fn as_bluetooth_le_audio_codec_status(Self) -> BluetoothLeAudioCodecStatus
}

///|
pub impl IsBluetoothLeAudioCodecStatus for BluetoothLeAudioCodecStatus with fn as_bluetooth_le_audio_codec_status(
  self,
) {
  self
}

///|
pub extend BluetoothLeAudioCodecStatus with IsBluetoothLeAudioCodecStatus::{
  as_bluetooth_le_audio_codec_status,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothLeAudioCodecStatus with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothLeAudioCodecStatus with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for BluetoothLeAudioCodecStatus with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothLeAudioCodecStatus with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_le_audio_codec_status__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothLeAudioCodecStatus;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#CREATOR>
pub fn BluetoothLeAudioCodecStatus::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_bluetooth_le_audio_codec_status__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecStatus::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#EXTRA_LE_AUDIO_CODEC_STATUS>
pub const BluetoothLeAudioCodecStatus_EXTRA_LE_AUDIO_CODEC_STATUS : String = "android.bluetooth.extra.LE_AUDIO_CODEC_STATUS"

///|
let m_bluetooth_le_audio_codec_status__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#describeContents()>
pub fn BluetoothLeAudioCodecStatus::describe_contents(
  self : BluetoothLeAudioCodecStatus,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecStatus::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BluetoothLeAudioCodecStatus::equals(
  self : BluetoothLeAudioCodecStatus,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_bluetooth_le_audio_codec_status__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecStatus::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#hashCode()>
pub fn BluetoothLeAudioCodecStatus::hash_code(
  self : BluetoothLeAudioCodecStatus,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothLeAudioCodecStatus::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__input_codec_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"getInputCodecConfig", b"()Landroid/bluetooth/BluetoothLeAudioCodecConfig;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#getInputCodecConfig()>
pub fn BluetoothLeAudioCodecStatus::input_codec_config(
  self : BluetoothLeAudioCodecStatus,
) -> BluetoothLeAudioCodecConfig? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__input_codec_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothLeAudioCodecConfig::from_jobject(obj))
  }
}

///|
pub fn BluetoothLeAudioCodecStatus::input_codec_config_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__input_codec_local_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"getInputCodecLocalCapabilities",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#getInputCodecLocalCapabilities()>
pub fn BluetoothLeAudioCodecStatus::input_codec_local_capabilities(
  self : BluetoothLeAudioCodecStatus,
) -> @JavaUtil.List[BluetoothLeAudioCodecConfig] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__input_codec_local_capabilities.invoke_obj_0(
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
pub fn BluetoothLeAudioCodecStatus::input_codec_local_capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__input_codec_selectable_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"getInputCodecSelectableCapabilities",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#getInputCodecSelectableCapabilities()>
pub fn BluetoothLeAudioCodecStatus::input_codec_selectable_capabilities(
  self : BluetoothLeAudioCodecStatus,
) -> @JavaUtil.List[BluetoothLeAudioCodecConfig] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__input_codec_selectable_capabilities.invoke_obj_0(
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
pub fn BluetoothLeAudioCodecStatus::input_codec_selectable_capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__is_input_codec_config_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"isInputCodecConfigSelectable",
  b"(Landroid/bluetooth/BluetoothLeAudioCodecConfig;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#isInputCodecConfigSelectable(android.bluetooth.BluetoothLeAudioCodecConfig)>
pub fn[T : IsBluetoothLeAudioCodecConfig] BluetoothLeAudioCodecStatus::is_input_codec_config_selectable(
  self : BluetoothLeAudioCodecStatus,
  codec_config : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match codec_config {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bluetooth_le_audio_codec_config().as_jobject()
  }
  let value = m_bluetooth_le_audio_codec_status__is_input_codec_config_selectable.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecStatus::is_input_codec_config_selectable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__is_output_codec_config_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"isOutputCodecConfigSelectable",
  b"(Landroid/bluetooth/BluetoothLeAudioCodecConfig;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#isOutputCodecConfigSelectable(android.bluetooth.BluetoothLeAudioCodecConfig)>
pub fn[T : IsBluetoothLeAudioCodecConfig] BluetoothLeAudioCodecStatus::is_output_codec_config_selectable(
  self : BluetoothLeAudioCodecStatus,
  codec_config : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match codec_config {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bluetooth_le_audio_codec_config().as_jobject()
  }
  let value = m_bluetooth_le_audio_codec_status__is_output_codec_config_selectable.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecStatus::is_output_codec_config_selectable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"<init>", b"(Landroid/bluetooth/BluetoothLeAudioCodecConfig;Landroid/bluetooth/BluetoothLeAudioCodecConfig;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Landroid/bluetooth/BluetoothLeAudioCodecConfig;Landroid/bluetooth/BluetoothLeAudioCodecConfig;Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#BluetoothLeAudioCodecStatus(android.bluetooth.BluetoothLeAudioCodecConfig,%20android.bluetooth.BluetoothLeAudioCodecConfig,%20java.util.List,%20java.util.List,%20java.util.List,%20java.util.List)>
pub fn[
  T0 : IsBluetoothLeAudioCodecConfig,
  T1 : IsBluetoothLeAudioCodecConfig,
  T2 : @JavaUtil.IsList,
  T3 : @JavaUtil.IsList,
  T4 : @JavaUtil.IsList,
  T5 : @JavaUtil.IsList,
] BluetoothLeAudioCodecStatus::new(
  input_codec_config : T0?,
  output_codec_config : T1?,
  input_codecs_local_capabilities : T2,
  output_codecs_local_capabilities : T3,
  input_codecs_selectable_capabilities : T4,
  output_codecs_selectable_capabilities : T5,
) -> BluetoothLeAudioCodecStatus raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bluetooth_le_audio_codec_status__new.borrow_args(6)
  let held0 = match input_codec_config {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bluetooth_le_audio_codec_config().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match output_codec_config {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bluetooth_le_audio_codec_config().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = input_codecs_local_capabilities.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = output_codecs_local_capabilities.as_list().as_jobject()
  args.set_obj(3, held3)
  let held4 = input_codecs_selectable_capabilities.as_list().as_jobject()
  args.set_obj(4, held4)
  let held5 = output_codecs_selectable_capabilities.as_list().as_jobject()
  args.set_obj(5, held5)
  let made = m_bluetooth_le_audio_codec_status__new.invoke_new(args)
  m_bluetooth_le_audio_codec_status__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => BluetoothLeAudioCodecStatus::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecStatus::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BluetoothLeAudioCodecStatus::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__output_codec_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"getOutputCodecConfig", b"()Landroid/bluetooth/BluetoothLeAudioCodecConfig;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#getOutputCodecConfig()>
pub fn BluetoothLeAudioCodecStatus::output_codec_config(
  self : BluetoothLeAudioCodecStatus,
) -> BluetoothLeAudioCodecConfig? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__output_codec_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothLeAudioCodecConfig::from_jobject(obj))
  }
}

///|
pub fn BluetoothLeAudioCodecStatus::output_codec_config_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__output_codec_local_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"getOutputCodecLocalCapabilities",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#getOutputCodecLocalCapabilities()>
pub fn BluetoothLeAudioCodecStatus::output_codec_local_capabilities(
  self : BluetoothLeAudioCodecStatus,
) -> @JavaUtil.List[BluetoothLeAudioCodecConfig] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__output_codec_local_capabilities.invoke_obj_0(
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
pub fn BluetoothLeAudioCodecStatus::output_codec_local_capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__output_codec_selectable_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"getOutputCodecSelectableCapabilities",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#getOutputCodecSelectableCapabilities()>
pub fn BluetoothLeAudioCodecStatus::output_codec_selectable_capabilities(
  self : BluetoothLeAudioCodecStatus,
) -> @JavaUtil.List[BluetoothLeAudioCodecConfig] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__output_codec_selectable_capabilities.invoke_obj_0(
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
pub fn BluetoothLeAudioCodecStatus::output_codec_selectable_capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#toString()>
pub fn BluetoothLeAudioCodecStatus::to_string_(
  self : BluetoothLeAudioCodecStatus,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_status__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecStatus::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_status__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecStatus", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecStatus#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothLeAudioCodecStatus::write_to_parcel(
  self : BluetoothLeAudioCodecStatus,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_bluetooth_le_audio_codec_status__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn BluetoothLeAudioCodecStatus::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothLeAudioCodecStatus::cast(
  obj : T,
) -> BluetoothLeAudioCodecStatus? {
  @JniRuntime.cast(obj.as_jobject())
}
