///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType>
/// java: com.android.billingclient.api.BillingClient$FeatureType
pub struct BillingClient_FeatureType {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_FeatureType with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_FeatureType with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_FeatureType with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingClient$FeatureType")
}

///|
pub impl Eq for BillingClient_FeatureType with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingClient_FeatureType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingClient_FeatureType with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingClient_FeatureType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingClient_FeatureType with Eq::{equal, not_equal}

///|
pub extend BillingClient_FeatureType with Hash::{hash_combine, hash}

///|
pub extend BillingClient_FeatureType with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingClient_FeatureType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingClient_FeatureType",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingClient_FeatureType with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingClient_FeatureType {
  fn as_billing_client_feature_type(Self) -> BillingClient_FeatureType
}

///|
pub impl IsBillingClient_FeatureType for BillingClient_FeatureType with fn as_billing_client_feature_type(
  self,
) {
  self
}

///|
pub extend BillingClient_FeatureType with IsBillingClient_FeatureType::{
  as_billing_client_feature_type,
}

///|
pub impl @JavaLang.IsObject for BillingClient_FeatureType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingClient_FeatureType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BillingClient_FeatureType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend BillingClient_FeatureType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType#ALTERNATIVE_BILLING_ONLY>
pub const BillingClient_FeatureType_ALTERNATIVE_BILLING_ONLY : String = "jjj"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType#BILLING_CONFIG>
pub const BillingClient_FeatureType_BILLING_CONFIG : String = "ggg"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType#EXTERNAL_OFFER>
pub const BillingClient_FeatureType_EXTERNAL_OFFER : String = "kkk"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType#IN_APP_MESSAGING>
pub const BillingClient_FeatureType_IN_APP_MESSAGING : String = "bbb"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType#PRICE_CHANGE_CONFIRMATION>
pub const BillingClient_FeatureType_PRICE_CHANGE_CONFIRMATION : String = "priceChangeConfirmation"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType#PRODUCT_DETAILS>
pub const BillingClient_FeatureType_PRODUCT_DETAILS : String = "fff"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType#SUBSCRIPTIONS>
pub const BillingClient_FeatureType_SUBSCRIPTIONS : String = "subscriptions"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.FeatureType#SUBSCRIPTIONS_UPDATE>
pub const BillingClient_FeatureType_SUBSCRIPTIONS_UPDATE : String = "subscriptionsUpdate"

///|
pub fn[T : @JniRuntime.JavaObject] BillingClient_FeatureType::cast(
  obj : T,
) -> BillingClient_FeatureType? {
  @JniRuntime.cast(obj.as_jobject())
}
