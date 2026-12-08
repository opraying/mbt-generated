///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder>
/// java: android.bluetooth.BluetoothLeAudioCodecConfig$Builder
pub struct BluetoothLeAudioCodecConfig_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecConfig_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecConfig_Builder with fn from_jobject(
  obj,
) {
  BluetoothLeAudioCodecConfig_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecConfig_Builder with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder")
}

///|
pub impl Eq for BluetoothLeAudioCodecConfig_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothLeAudioCodecConfig_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothLeAudioCodecConfig_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothLeAudioCodecConfig_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothLeAudioCodecConfig_Builder with Eq::{equal, not_equal}

///|
pub extend BluetoothLeAudioCodecConfig_Builder with Hash::{hash_combine, hash}

///|
pub extend BluetoothLeAudioCodecConfig_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothLeAudioCodecConfig_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BluetoothLeAudioCodecConfig_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothLeAudioCodecConfig_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothLeAudioCodecConfig_Builder {
  fn as_bluetooth_le_audio_codec_config_builder(Self) -> BluetoothLeAudioCodecConfig_Builder
}

///|
pub impl IsBluetoothLeAudioCodecConfig_Builder for BluetoothLeAudioCodecConfig_Builder with fn as_bluetooth_le_audio_codec_config_builder(
  self,
) {
  self
}

///|
pub extend BluetoothLeAudioCodecConfig_Builder with IsBluetoothLeAudioCodecConfig_Builder::{
  as_bluetooth_le_audio_codec_config_builder,
}

///|
pub impl @JavaLang.IsObject for BluetoothLeAudioCodecConfig_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothLeAudioCodecConfig_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_bluetooth_le_audio_codec_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"build", b"()Landroid/bluetooth/BluetoothLeAudioCodecConfig;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#build()>
pub fn BluetoothLeAudioCodecConfig_Builder::build(
  self : BluetoothLeAudioCodecConfig_Builder,
) -> BluetoothLeAudioCodecConfig raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothLeAudioCodecConfig::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#Builder()>
pub fn BluetoothLeAudioCodecConfig_Builder::new() -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_bluetooth_le_audio_codec_config_builder__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__new_bluetooth_le_audio_codec_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"<init>", b"(Landroid/bluetooth/BluetoothLeAudioCodecConfig;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#Builder(android.bluetooth.BluetoothLeAudioCodecConfig)>
pub fn[T : IsBluetoothLeAudioCodecConfig] BluetoothLeAudioCodecConfig_Builder::new_bluetooth_le_audio_codec_config(
  config : T,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_bluetooth_le_audio_codec_config_builder__new_bluetooth_le_audio_codec_config.invoke_new_obj(
    config.as_bluetooth_le_audio_codec_config().as_jobject(),
  )
  match made {
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::new_bluetooth_le_audio_codec_config_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_bits_per_sample : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setBitsPerSample",
  b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setBitsPerSample(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_bits_per_sample(
  self : BluetoothLeAudioCodecConfig_Builder,
  bits_per_sample : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_bits_per_sample.invoke_obj_i32(
    self.0,
    bits_per_sample,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_bits_per_sample_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_channel_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setChannelCount", b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setChannelCount(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_channel_count(
  self : BluetoothLeAudioCodecConfig_Builder,
  channel_count : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_channel_count.invoke_obj_i32(
    self.0,
    channel_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_channel_count_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_codec_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setCodecPriority",
  b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setCodecPriority(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_codec_priority(
  self : BluetoothLeAudioCodecConfig_Builder,
  codec_priority : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_codec_priority.invoke_obj_i32(
    self.0,
    codec_priority,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_codec_priority_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_codec_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setCodecType", b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setCodecType(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_codec_type(
  self : BluetoothLeAudioCodecConfig_Builder,
  codec_type : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_codec_type.invoke_obj_i32(
    self.0,
    codec_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_codec_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_frame_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setFrameDuration",
  b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setFrameDuration(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_frame_duration(
  self : BluetoothLeAudioCodecConfig_Builder,
  frame_duration : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_frame_duration.invoke_obj_i32(
    self.0,
    frame_duration,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_frame_duration_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_max_octets_per_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setMaxOctetsPerFrame",
  b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setMaxOctetsPerFrame(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_max_octets_per_frame(
  self : BluetoothLeAudioCodecConfig_Builder,
  max_octets_per_frame : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_max_octets_per_frame.invoke_obj_i32(
    self.0,
    max_octets_per_frame,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_max_octets_per_frame_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_min_octets_per_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setMinOctetsPerFrame",
  b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setMinOctetsPerFrame(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_min_octets_per_frame(
  self : BluetoothLeAudioCodecConfig_Builder,
  min_octets_per_frame : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_min_octets_per_frame.invoke_obj_i32(
    self.0,
    min_octets_per_frame,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_min_octets_per_frame_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_octets_per_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setOctetsPerFrame",
  b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setOctetsPerFrame(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_octets_per_frame(
  self : BluetoothLeAudioCodecConfig_Builder,
  octets_per_frame : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_octets_per_frame.invoke_obj_i32(
    self.0,
    octets_per_frame,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_octets_per_frame_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config_builder__set_sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig$Builder", b"setSampleRate", b"(I)Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig.Builder#setSampleRate(int)>
pub fn BluetoothLeAudioCodecConfig_Builder::set_sample_rate(
  self : BluetoothLeAudioCodecConfig_Builder,
  sample_rate : Int32,
) -> BluetoothLeAudioCodecConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config_builder__set_sample_rate.invoke_obj_i32(
    self.0,
    sample_rate,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothLeAudioCodecConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BluetoothLeAudioCodecConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig_Builder::set_sample_rate_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothLeAudioCodecConfig_Builder::cast(
  obj : T,
) -> BluetoothLeAudioCodecConfig_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
