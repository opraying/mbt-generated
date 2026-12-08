///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder>
/// java: android.bluetooth.BluetoothCodecConfig$Builder
pub struct BluetoothCodecConfig_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecConfig_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecConfig_Builder with fn from_jobject(
  obj,
) {
  BluetoothCodecConfig_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecConfig_Builder with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothCodecConfig$Builder")
}

///|
pub impl Eq for BluetoothCodecConfig_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothCodecConfig_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothCodecConfig_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothCodecConfig_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothCodecConfig_Builder with Eq::{equal, not_equal}

///|
pub extend BluetoothCodecConfig_Builder with Hash::{hash_combine, hash}

///|
pub extend BluetoothCodecConfig_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothCodecConfig_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothCodecConfig_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothCodecConfig_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothCodecConfig_Builder {
  fn as_bluetooth_codec_config_builder(Self) -> BluetoothCodecConfig_Builder
}

///|
pub impl IsBluetoothCodecConfig_Builder for BluetoothCodecConfig_Builder with fn as_bluetooth_codec_config_builder(
  self,
) {
  self
}

///|
pub extend BluetoothCodecConfig_Builder with IsBluetoothCodecConfig_Builder::{
  as_bluetooth_codec_config_builder,
}

///|
pub impl @JavaLang.IsObject for BluetoothCodecConfig_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothCodecConfig_Builder with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_codec_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"build", b"()Landroid/bluetooth/BluetoothCodecConfig;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#build()>
pub fn BluetoothCodecConfig_Builder::build(
  self : BluetoothCodecConfig_Builder,
) -> BluetoothCodecConfig raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#Builder()>
pub fn BluetoothCodecConfig_Builder::new() -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_bluetooth_codec_config_builder__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BluetoothCodecConfig_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_bits_per_sample : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setBitsPerSample", b"(I)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setBitsPerSample(int)>
pub fn BluetoothCodecConfig_Builder::set_bits_per_sample(
  self : BluetoothCodecConfig_Builder,
  bits_per_sample : Int32,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_bits_per_sample.invoke_obj_i32(
    self.0,
    bits_per_sample,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_bits_per_sample_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_channel_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setChannelMode", b"(I)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setChannelMode(int)>
pub fn BluetoothCodecConfig_Builder::set_channel_mode(
  self : BluetoothCodecConfig_Builder,
  channel_mode : Int32,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_channel_mode.invoke_obj_i32(
    self.0,
    channel_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_channel_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_codec_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setCodecPriority", b"(I)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setCodecPriority(int)>
pub fn BluetoothCodecConfig_Builder::set_codec_priority(
  self : BluetoothCodecConfig_Builder,
  codec_priority : Int32,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_codec_priority.invoke_obj_i32(
    self.0,
    codec_priority,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_codec_priority_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_codec_specific1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setCodecSpecific1", b"(J)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setCodecSpecific1(long)>
pub fn BluetoothCodecConfig_Builder::set_codec_specific1(
  self : BluetoothCodecConfig_Builder,
  codec_specific1 : Int64,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_codec_specific1.invoke_obj_i64(
    self.0,
    codec_specific1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_codec_specific1_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_codec_specific2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setCodecSpecific2", b"(J)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setCodecSpecific2(long)>
pub fn BluetoothCodecConfig_Builder::set_codec_specific2(
  self : BluetoothCodecConfig_Builder,
  codec_specific2 : Int64,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_codec_specific2.invoke_obj_i64(
    self.0,
    codec_specific2,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_codec_specific2_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_codec_specific3 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setCodecSpecific3", b"(J)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setCodecSpecific3(long)>
pub fn BluetoothCodecConfig_Builder::set_codec_specific3(
  self : BluetoothCodecConfig_Builder,
  codec_specific3 : Int64,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_codec_specific3.invoke_obj_i64(
    self.0,
    codec_specific3,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_codec_specific3_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_codec_specific4 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setCodecSpecific4", b"(J)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setCodecSpecific4(long)>
pub fn BluetoothCodecConfig_Builder::set_codec_specific4(
  self : BluetoothCodecConfig_Builder,
  codec_specific4 : Int64,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_codec_specific4.invoke_obj_i64(
    self.0,
    codec_specific4,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_codec_specific4_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_codec_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setCodecType", b"(I)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setCodecType(int)>
pub fn BluetoothCodecConfig_Builder::set_codec_type(
  self : BluetoothCodecConfig_Builder,
  codec_type : Int32,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_codec_type.invoke_obj_i32(
    self.0,
    codec_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_codec_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config_builder__set_extended_codec_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setExtendedCodecType", b"(Landroid/bluetooth/BluetoothCodecType;)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setExtendedCodecType(android.bluetooth.BluetoothCodecType)>
pub fn[T : IsBluetoothCodecType] BluetoothCodecConfig_Builder::set_extended_codec_type(
  self : BluetoothCodecConfig_Builder,
  codec_type : T?,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match codec_type {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bluetooth_codec_type().as_jobject()
  }
  let value = m_bluetooth_codec_config_builder__set_extended_codec_type.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_extended_codec_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_config_builder__set_sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig$Builder", b"setSampleRate", b"(I)Landroid/bluetooth/BluetoothCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig.Builder#setSampleRate(int)>
pub fn BluetoothCodecConfig_Builder::set_sample_rate(
  self : BluetoothCodecConfig_Builder,
  sample_rate : Int32,
) -> BluetoothCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config_builder__set_sample_rate.invoke_obj_i32(
    self.0,
    sample_rate,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig_Builder::set_sample_rate_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothCodecConfig_Builder::cast(
  obj : T,
) -> BluetoothCodecConfig_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
