///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode>
/// java: com.android.billingclient.api.BillingClient$BillingResponseCode
pub struct BillingClient_BillingResponseCode {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_BillingResponseCode with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_BillingResponseCode with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_BillingResponseCode with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingClient$BillingResponseCode")
}

///|
pub impl Eq for BillingClient_BillingResponseCode with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingClient_BillingResponseCode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingClient_BillingResponseCode with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingClient_BillingResponseCode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingClient_BillingResponseCode with Eq::{equal, not_equal}

///|
pub extend BillingClient_BillingResponseCode with Hash::{hash_combine, hash}

///|
pub extend BillingClient_BillingResponseCode with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingClient_BillingResponseCode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BillingClient_BillingResponseCode",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingClient_BillingResponseCode with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingClient_BillingResponseCode {
  fn as_billing_client_billing_response_code(Self) -> BillingClient_BillingResponseCode
}

///|
pub impl IsBillingClient_BillingResponseCode for BillingClient_BillingResponseCode with fn as_billing_client_billing_response_code(
  self,
) {
  self
}

///|
pub extend BillingClient_BillingResponseCode with IsBillingClient_BillingResponseCode::{
  as_billing_client_billing_response_code,
}

///|
pub impl @JavaLang.IsObject for BillingClient_BillingResponseCode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingClient_BillingResponseCode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BillingClient_BillingResponseCode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend BillingClient_BillingResponseCode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#BILLING_UNAVAILABLE>
pub const BillingClient_BillingResponseCode_BILLING_UNAVAILABLE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#DEVELOPER_ERROR>
pub const BillingClient_BillingResponseCode_DEVELOPER_ERROR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#ERROR>
pub const BillingClient_BillingResponseCode_ERROR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#FEATURE_NOT_SUPPORTED>
pub const BillingClient_BillingResponseCode_FEATURE_NOT_SUPPORTED : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#ITEM_ALREADY_OWNED>
pub const BillingClient_BillingResponseCode_ITEM_ALREADY_OWNED : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#ITEM_NOT_OWNED>
pub const BillingClient_BillingResponseCode_ITEM_NOT_OWNED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#ITEM_UNAVAILABLE>
pub const BillingClient_BillingResponseCode_ITEM_UNAVAILABLE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#NETWORK_ERROR>
pub const BillingClient_BillingResponseCode_NETWORK_ERROR : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#OK>
pub const BillingClient_BillingResponseCode_OK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#SERVICE_DISCONNECTED>
pub const BillingClient_BillingResponseCode_SERVICE_DISCONNECTED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#SERVICE_TIMEOUT>
pub const BillingClient_BillingResponseCode_SERVICE_TIMEOUT : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#SERVICE_UNAVAILABLE>
pub const BillingClient_BillingResponseCode_SERVICE_UNAVAILABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#USER_CANCELED>
pub const BillingClient_BillingResponseCode_USER_CANCELED : Int32 = 1

///|
pub fn[T : @JniRuntime.JavaObject] BillingClient_BillingResponseCode::cast(
  obj : T,
) -> BillingClient_BillingResponseCode? {
  @JniRuntime.cast(obj.as_jobject())
}
