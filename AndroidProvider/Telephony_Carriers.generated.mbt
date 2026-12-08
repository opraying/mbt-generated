///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers>
/// java: android.provider.Telephony$Carriers
pub struct Telephony_Carriers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Carriers with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Carriers with fn from_jobject(obj) {
  Telephony_Carriers(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Carriers with fn static_class_name() {
  Some(b"android/provider/Telephony$Carriers")
}

///|
pub impl Eq for Telephony_Carriers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Carriers with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Carriers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Carriers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Carriers with Eq::{equal, not_equal}

///|
pub extend Telephony_Carriers with Hash::{hash_combine, hash}

///|
pub extend Telephony_Carriers with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Carriers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Carriers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Carriers with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Carriers {
  fn as_telephony_carriers(Self) -> Telephony_Carriers
}

///|
pub impl IsTelephony_Carriers for Telephony_Carriers with fn as_telephony_carriers(
  self,
) {
  self
}

///|
pub extend Telephony_Carriers with IsTelephony_Carriers::{as_telephony_carriers}

///|
pub impl IsBaseColumns for Telephony_Carriers with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Carriers with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for Telephony_Carriers with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Carriers with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#ALWAYS_ON>
pub const Telephony_Carriers_ALWAYS_ON : String = "always_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#APN>
pub const Telephony_Carriers_APN : String = "apn"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#AUTH_TYPE>
pub const Telephony_Carriers_AUTH_TYPE : String = "authtype"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#BEARER>
pub const Telephony_Carriers_BEARER : String = "bearer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#CARRIER_ENABLED>
pub const Telephony_Carriers_CARRIER_ENABLED : String = "carrier_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#CARRIER_ID>
pub const Telephony_Carriers_CARRIER_ID : String = "carrier_id"

///|
let f_telephony_carriers__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Carriers", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#CONTENT_URI>
pub fn Telephony_Carriers::get_content_uri() -> @AndroidNet.Uri {
  match f_telephony_carriers__content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#CURRENT>
pub const Telephony_Carriers_CURRENT : String = "current"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#DEFAULT_SORT_ORDER>
pub const Telephony_Carriers_DEFAULT_SORT_ORDER : String = "name ASC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MCC>
pub const Telephony_Carriers_MCC : String = "mcc"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MMSC>
pub const Telephony_Carriers_MMSC : String = "mmsc"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MMSPORT>
pub const Telephony_Carriers_MMSPORT : String = "mmsport"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MMSPROXY>
pub const Telephony_Carriers_MMSPROXY : String = "mmsproxy"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MNC>
pub const Telephony_Carriers_MNC : String = "mnc"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MTU_V4>
pub const Telephony_Carriers_MTU_V4 : String = "mtu_v4"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MTU_V6>
pub const Telephony_Carriers_MTU_V6 : String = "mtu_v6"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MVNO_MATCH_DATA>
pub const Telephony_Carriers_MVNO_MATCH_DATA : String = "mvno_match_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#MVNO_TYPE>
pub const Telephony_Carriers_MVNO_TYPE : String = "mvno_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#NAME>
pub const Telephony_Carriers_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#NETWORK_TYPE_BITMASK>
pub const Telephony_Carriers_NETWORK_TYPE_BITMASK : String = "network_type_bitmask"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#NUMERIC>
pub const Telephony_Carriers_NUMERIC : String = "numeric"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#PASSWORD>
pub const Telephony_Carriers_PASSWORD : String = "password"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#PORT>
pub const Telephony_Carriers_PORT : String = "port"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#PROTOCOL>
pub const Telephony_Carriers_PROTOCOL : String = "protocol"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#PROXY>
pub const Telephony_Carriers_PROXY : String = "proxy"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#ROAMING_PROTOCOL>
pub const Telephony_Carriers_ROAMING_PROTOCOL : String = "roaming_protocol"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#SERVER>
pub const Telephony_Carriers_SERVER : String = "server"

///|
let f_telephony_carriers__sim_apn_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Carriers", b"SIM_APN_URI", b"Landroid/net/Uri;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#SIM_APN_URI>
pub fn Telephony_Carriers::get_sim_apn_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_telephony_carriers__sim_apn_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn Telephony_Carriers::sim_apn_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#SUBSCRIPTION_ID>
pub const Telephony_Carriers_SUBSCRIPTION_ID : String = "sub_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#TYPE>
pub const Telephony_Carriers_TYPE : String = "type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#USER>
pub const Telephony_Carriers_USER : String = "user"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#USER_EDITABLE>
pub const Telephony_Carriers_USER_EDITABLE : String = "user_editable"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Carriers#USER_VISIBLE>
pub const Telephony_Carriers_USER_VISIBLE : String = "user_visible"

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Carriers::cast(
  obj : T,
) -> Telephony_Carriers? {
  @JniRuntime.cast(obj.as_jobject())
}
