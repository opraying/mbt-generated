///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus.Builder>
/// java: android.bluetooth.BluetoothCodecStatus$Builder
pub struct BluetoothCodecStatus_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecStatus_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecStatus_Builder with fn from_jobject(
  obj,
) {
  BluetoothCodecStatus_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecStatus_Builder with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothCodecStatus$Builder")
}

///|
pub impl Eq for BluetoothCodecStatus_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothCodecStatus_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothCodecStatus_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothCodecStatus_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothCodecStatus_Builder with Eq::{equal, not_equal}

///|
pub extend BluetoothCodecStatus_Builder with Hash::{hash_combine, hash}

///|
pub extend BluetoothCodecStatus_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothCodecStatus_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothCodecStatus_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothCodecStatus_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothCodecStatus_Builder {
  fn as_bluetooth_codec_status_builder(Self) -> BluetoothCodecStatus_Builder
}

///|
pub impl IsBluetoothCodecStatus_Builder for BluetoothCodecStatus_Builder with fn as_bluetooth_codec_status_builder(
  self,
) {
  self
}

///|
pub extend BluetoothCodecStatus_Builder with IsBluetoothCodecStatus_Builder::{
  as_bluetooth_codec_status_builder,
}

///|
pub impl @JavaLang.IsObject for BluetoothCodecStatus_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothCodecStatus_Builder with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_codec_status_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus$Builder", b"build", b"()Landroid/bluetooth/BluetoothCodecStatus;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus.Builder#build()>
pub fn BluetoothCodecStatus_Builder::build(
  self : BluetoothCodecStatus_Builder,
) -> BluetoothCodecStatus raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecStatus::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecStatus::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecStatus_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus.Builder#Builder()>
pub fn BluetoothCodecStatus_Builder::new() -> BluetoothCodecStatus_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_bluetooth_codec_status_builder__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothCodecStatus_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecStatus_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BluetoothCodecStatus_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status_builder__set_codec_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus$Builder", b"setCodecConfig", b"(Landroid/bluetooth/BluetoothCodecConfig;)Landroid/bluetooth/BluetoothCodecStatus$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus.Builder#setCodecConfig(android.bluetooth.BluetoothCodecConfig)>
pub fn[T : IsBluetoothCodecConfig] BluetoothCodecStatus_Builder::set_codec_config(
  self : BluetoothCodecStatus_Builder,
  codec_config : T,
) -> BluetoothCodecStatus_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status_builder__set_codec_config.invoke_obj_obj(
    self.0,
    codec_config.as_bluetooth_codec_config().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecStatus_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecStatus_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecStatus_Builder::set_codec_config_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status_builder__set_codecs_local_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus$Builder", b"setCodecsLocalCapabilities",
  b"(Ljava/util/List;)Landroid/bluetooth/BluetoothCodecStatus$Builder;", false,
)

///|
/// signature: (Ljava/util/List<Landroid/bluetooth/BluetoothCodecConfig;>;)Landroid/bluetooth/BluetoothCodecStatus$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus.Builder#setCodecsLocalCapabilities(java.util.List)>
pub fn[T : @JavaUtil.IsList] BluetoothCodecStatus_Builder::set_codecs_local_capabilities(
  self : BluetoothCodecStatus_Builder,
  codecs_local_capabilities : T,
) -> BluetoothCodecStatus_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status_builder__set_codecs_local_capabilities.invoke_obj_obj(
    self.0,
    codecs_local_capabilities.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecStatus_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecStatus_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecStatus_Builder::set_codecs_local_capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_status_builder__set_codecs_selectable_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecStatus$Builder", b"setCodecsSelectableCapabilities",
  b"(Ljava/util/List;)Landroid/bluetooth/BluetoothCodecStatus$Builder;", false,
)

///|
/// signature: (Ljava/util/List<Landroid/bluetooth/BluetoothCodecConfig;>;)Landroid/bluetooth/BluetoothCodecStatus$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecStatus.Builder#setCodecsSelectableCapabilities(java.util.List)>
pub fn[T : @JavaUtil.IsList] BluetoothCodecStatus_Builder::set_codecs_selectable_capabilities(
  self : BluetoothCodecStatus_Builder,
  codecs_selectable_capabilities : T,
) -> BluetoothCodecStatus_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_status_builder__set_codecs_selectable_capabilities.invoke_obj_obj(
    self.0,
    codecs_selectable_capabilities.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BluetoothCodecStatus_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BluetoothCodecStatus_Builder::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecStatus_Builder::set_codecs_selectable_capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothCodecStatus_Builder::cast(
  obj : T,
) -> BluetoothCodecStatus_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
