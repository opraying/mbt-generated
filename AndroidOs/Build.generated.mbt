///|
/// Information about the current build, extracted from system properties.
/// Docs: <https://developer.android.com/reference/android/os/Build>
/// java: android.os.Build
pub struct Build(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Build with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Build with fn from_jobject(obj) {
  Build(obj)
}

///|
pub impl @JniRuntime.JavaObject for Build with fn static_class_name() {
  Some(b"android/os/Build")
}

///|
pub impl Eq for Build with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Build with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Build with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Build with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Build with Eq::{equal, not_equal}

///|
pub extend Build with Hash::{hash_combine, hash}

///|
pub extend Build with Show::{output, to_string}

///|
pub impl @debug.Debug for Build with fn to_repr(self) {
  @debug.Repr::opaque_("Build", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Build with @debug.Debug::{to_repr}

///|
pub(open) trait IsBuild {
  fn as_build(Self) -> Build
}

///|
pub impl IsBuild for Build with fn as_build(self) {
  self
}

///|
pub extend Build with IsBuild::{as_build}

///|
pub impl @JavaLang.IsObject for Build with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Build with @JavaLang.IsObject::{as_object}

///|
let f_build__board : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"BOARD", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#BOARD>
pub fn Build::get_board() -> String? {
  match f_build__board.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__bootloader : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"BOOTLOADER", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#BOOTLOADER>
pub fn Build::get_bootloader() -> String? {
  match f_build__bootloader.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__brand : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"BRAND", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#BRAND>
pub fn Build::get_brand() -> String? {
  match f_build__brand.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__cpu_abi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"CPU_ABI", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#CPU_ABI>
pub fn Build::get_cpu_abi() -> String? {
  match f_build__cpu_abi.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__cpu_abi2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"CPU_ABI2", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#CPU_ABI2>
pub fn Build::get_cpu_abi2() -> String? {
  match f_build__cpu_abi2.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__device : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"DEVICE", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#DEVICE>
pub fn Build::get_device() -> String? {
  match f_build__device.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__display : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"DISPLAY", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#DISPLAY>
pub fn Build::get_display() -> String? {
  match f_build__display.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__fingerprint : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"FINGERPRINT", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#FINGERPRINT>
pub fn Build::get_fingerprint() -> String? {
  match f_build__fingerprint.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__hardware : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"HARDWARE", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#HARDWARE>
pub fn Build::get_hardware() -> String? {
  match f_build__hardware.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__host : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"HOST", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#HOST>
pub fn Build::get_host() -> String? {
  match f_build__host.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"ID", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#ID>
pub fn Build::get_id() -> String? {
  match f_build__id.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__manufacturer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"MANUFACTURER", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#MANUFACTURER>
pub fn Build::get_manufacturer() -> String? {
  match f_build__manufacturer.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__model : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"MODEL", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#MODEL>
pub fn Build::get_model() -> String? {
  match f_build__model.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__odm_sku : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"ODM_SKU", b"Ljava/lang/String;", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build#ODM_SKU>
pub fn Build::get_odm_sku() -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_build__odm_sku.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn Build::odm_sku_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_build__product : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"PRODUCT", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#PRODUCT>
pub fn Build::get_product() -> String? {
  match f_build__product.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__radio : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"RADIO", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#RADIO>
pub fn Build::get_radio() -> String? {
  match f_build__radio.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__serial : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"SERIAL", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#SERIAL>
pub fn Build::get_serial() -> String? {
  match f_build__serial.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__sku : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"SKU", b"Ljava/lang/String;", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build#SKU>
pub fn Build::get_sku() -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_build__sku.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn Build::sku_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_build__soc_manufacturer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"SOC_MANUFACTURER", b"Ljava/lang/String;", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build#SOC_MANUFACTURER>
pub fn Build::get_soc_manufacturer() -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_build__soc_manufacturer.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn Build::soc_manufacturer_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_build__soc_model : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"SOC_MODEL", b"Ljava/lang/String;", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build#SOC_MODEL>
pub fn Build::get_soc_model() -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_build__soc_model.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn Build::soc_model_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_build__supported_32_bit_abis : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"SUPPORTED_32_BIT_ABIS", b"[Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#SUPPORTED_32_BIT_ABIS>
pub fn Build::get_supported_32_bit_abis() -> @JniRuntime.JObjectArray[
  @JavaLang.JString,
]? {
  match f_build__supported_32_bit_abis.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let f_build__supported_64_bit_abis : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"SUPPORTED_64_BIT_ABIS", b"[Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#SUPPORTED_64_BIT_ABIS>
pub fn Build::get_supported_64_bit_abis() -> @JniRuntime.JObjectArray[
  @JavaLang.JString,
]? {
  match f_build__supported_64_bit_abis.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let f_build__supported_abis : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"SUPPORTED_ABIS", b"[Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#SUPPORTED_ABIS>
pub fn Build::get_supported_abis() -> @JniRuntime.JObjectArray[
  @JavaLang.JString,
]? {
  match f_build__supported_abis.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let f_build__tags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"TAGS", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#TAGS>
pub fn Build::get_tags() -> String? {
  match f_build__tags.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_build__time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"TIME", b"J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#TIME>
pub fn Build::get_time() -> Int64 {
  f_build__time.get_static_i64()
}

///|
let f_build__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"TYPE", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#TYPE>
pub fn Build::get_type() -> String? {
  match f_build__type.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#UNKNOWN>
pub const Build_UNKNOWN : String = "unknown"

///|
let f_build__user : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Build", b"USER", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#USER>
pub fn Build::get_user() -> String? {
  match f_build__user.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_build__fingerprinted_partitions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build", b"getFingerprintedPartitions", b"()Ljava/util/List;", true,
)

///|
/// Get build information about partitions that have a separate fingerprint defined.
/// signature: ()Ljava/util/List<Landroid/os/Build$Partition;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build#getFingerprintedPartitions()>
pub fn Build::fingerprinted_partitions() -> @JavaUtil.List[Build_Partition] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_build__fingerprinted_partitions.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn Build::fingerprinted_partitions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_build__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build#Build()>
pub fn Build::new() -> Build {
  let made = m_build__new.invoke_new_0()
  match made {
    Some(obj) => Build::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Build::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_build__radio_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build", b"getRadioVersion", b"()Ljava/lang/String;", true,
)

///|
/// Returns the version string for the radio firmware.
/// Docs: <https://developer.android.com/reference/android/os/Build#getRadioVersion()>
pub fn Build::radio_version() -> String? {
  let value = m_build__radio_version.invoke_static_string_0()
  value
}

///|
let m_build__serial : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build", b"getSerial", b"()Ljava/lang/String;", true,
)

///|
/// Gets the hardware serial number, if available.
/// Docs: <https://developer.android.com/reference/android/os/Build#getSerial()>
pub fn Build::serial() -> String? {
  let value = m_build__serial.invoke_static_string_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Build::cast(obj : T) -> Build? {
  @JniRuntime.cast(obj.as_jobject())
}
