///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CarrierId>
/// java: android.provider.Telephony$CarrierId
pub struct Telephony_CarrierId(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_CarrierId with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_CarrierId with fn from_jobject(
  obj,
) {
  Telephony_CarrierId(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_CarrierId with fn static_class_name() {
  Some(b"android/provider/Telephony$CarrierId")
}

///|
pub impl Eq for Telephony_CarrierId with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_CarrierId with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_CarrierId with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_CarrierId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_CarrierId with Eq::{equal, not_equal}

///|
pub extend Telephony_CarrierId with Hash::{hash_combine, hash}

///|
pub extend Telephony_CarrierId with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_CarrierId with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_CarrierId",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_CarrierId with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_CarrierId {
  fn as_telephony_carrier_id(Self) -> Telephony_CarrierId
}

///|
pub impl IsTelephony_CarrierId for Telephony_CarrierId with fn as_telephony_carrier_id(
  self,
) {
  self
}

///|
pub extend Telephony_CarrierId with IsTelephony_CarrierId::{
  as_telephony_carrier_id,
}

///|
pub impl IsBaseColumns for Telephony_CarrierId with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_CarrierId with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for Telephony_CarrierId with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_CarrierId with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CarrierId#CARRIER_ID>
pub const Telephony_CarrierId_CARRIER_ID : String = "carrier_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CarrierId#CARRIER_NAME>
pub const Telephony_CarrierId_CARRIER_NAME : String = "carrier_name"

///|
let f_telephony_carrier_id__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$CarrierId", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CarrierId#CONTENT_URI>
pub fn Telephony_CarrierId::get_content_uri() -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_telephony_carrier_id__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn Telephony_CarrierId::content_uri_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CarrierId#SPECIFIC_CARRIER_ID>
pub const Telephony_CarrierId_SPECIFIC_CARRIER_ID : String = "specific_carrier_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CarrierId#SPECIFIC_CARRIER_ID_NAME>
pub const Telephony_CarrierId_SPECIFIC_CARRIER_ID_NAME : String = "specific_carrier_id_name"

///|
let m_telephony_carrier_id__get_specific_carrier_id_uri_for_subscription_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$CarrierId", b"getSpecificCarrierIdUriForSubscriptionId",
  b"(I)Landroid/net/Uri;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CarrierId#getSpecificCarrierIdUriForSubscriptionId(int)>
pub fn Telephony_CarrierId::get_specific_carrier_id_uri_for_subscription_id(
  subscription_id : Int32,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_telephony_carrier_id__get_specific_carrier_id_uri_for_subscription_id.invoke_static_obj_i32(
    subscription_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn Telephony_CarrierId::get_specific_carrier_id_uri_for_subscription_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_telephony_carrier_id__get_uri_for_subscription_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$CarrierId", b"getUriForSubscriptionId", b"(I)Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.CarrierId#getUriForSubscriptionId(int)>
pub fn Telephony_CarrierId::get_uri_for_subscription_id(
  subscription_id : Int32,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_telephony_carrier_id__get_uri_for_subscription_id.invoke_static_obj_i32(
    subscription_id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn Telephony_CarrierId::get_uri_for_subscription_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_CarrierId::cast(
  obj : T,
) -> Telephony_CarrierId? {
  @JniRuntime.cast(obj.as_jobject())
}
