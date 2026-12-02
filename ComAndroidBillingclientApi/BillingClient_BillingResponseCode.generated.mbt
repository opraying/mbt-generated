/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode>
/// java: com.android.billingclient.api.BillingClient$BillingResponseCode
pub struct BillingClient_BillingResponseCode {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for BillingClient_BillingResponseCode with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for BillingClient_BillingResponseCode with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for BillingClient_BillingResponseCode with static_class_name() {
  Some(b"com/android/billingclient/api/BillingClient$BillingResponseCode")
}

pub impl Eq for BillingClient_BillingResponseCode with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for BillingClient_BillingResponseCode with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for BillingClient_BillingResponseCode with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend BillingClient_BillingResponseCode with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend BillingClient_BillingResponseCode with Eq::{equal, not_equal}

pub extend BillingClient_BillingResponseCode with Hash::{hash_combine, hash}

pub extend BillingClient_BillingResponseCode with Show::{output, to_string}

pub impl @debug.Debug for BillingClient_BillingResponseCode with to_repr(self) {
  @debug.Repr::opaque_("BillingClient_BillingResponseCode", @debug.Repr::literal(self.obj.to_string()))
}

pub extend BillingClient_BillingResponseCode with @debug.Debug::{to_repr}

pub(open) trait IsBillingClient_BillingResponseCode {
  as_billing_client_billing_response_code(Self) -> BillingClient_BillingResponseCode
}

pub impl IsBillingClient_BillingResponseCode for BillingClient_BillingResponseCode with as_billing_client_billing_response_code(self) {
  self
}

pub extend BillingClient_BillingResponseCode with IsBillingClient_BillingResponseCode::{as_billing_client_billing_response_code}

pub impl @JavaLang.IsObject for BillingClient_BillingResponseCode with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend BillingClient_BillingResponseCode with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for BillingClient_BillingResponseCode with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

pub extend BillingClient_BillingResponseCode with @JavaLangAnnotation.IsAnnotation::{as_annotation}

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#BILLING_UNAVAILABLE>
pub const BillingClient_BillingResponseCode_BILLING_UNAVAILABLE : Int = 3

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#DEVELOPER_ERROR>
pub const BillingClient_BillingResponseCode_DEVELOPER_ERROR : Int = 5

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#ERROR>
pub const BillingClient_BillingResponseCode_ERROR : Int = 6

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#FEATURE_NOT_SUPPORTED>
pub const BillingClient_BillingResponseCode_FEATURE_NOT_SUPPORTED : Int = -2

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#ITEM_ALREADY_OWNED>
pub const BillingClient_BillingResponseCode_ITEM_ALREADY_OWNED : Int = 7

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#ITEM_NOT_OWNED>
pub const BillingClient_BillingResponseCode_ITEM_NOT_OWNED : Int = 8

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#ITEM_UNAVAILABLE>
pub const BillingClient_BillingResponseCode_ITEM_UNAVAILABLE : Int = 4

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#NETWORK_ERROR>
pub const BillingClient_BillingResponseCode_NETWORK_ERROR : Int = 12

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#OK>
pub const BillingClient_BillingResponseCode_OK : Int = 0

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#SERVICE_DISCONNECTED>
pub const BillingClient_BillingResponseCode_SERVICE_DISCONNECTED : Int = -1

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#SERVICE_TIMEOUT>
pub const BillingClient_BillingResponseCode_SERVICE_TIMEOUT : Int = -3

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#SERVICE_UNAVAILABLE>
pub const BillingClient_BillingResponseCode_SERVICE_UNAVAILABLE : Int = 2

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.BillingResponseCode#USER_CANCELED>
pub const BillingClient_BillingResponseCode_USER_CANCELED : Int = 1

pub fn[T : @JniRuntime.JavaObject] BillingClient_BillingResponseCode::cast(obj : T) -> BillingClient_BillingResponseCode? {
  @JniRuntime.cast(obj.as_jobject())
}

