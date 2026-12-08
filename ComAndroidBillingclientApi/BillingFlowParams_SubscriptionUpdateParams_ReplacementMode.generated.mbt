///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.ReplacementMode>
/// java: com.android.billingclient.api.BillingFlowParams$SubscriptionUpdateParams$ReplacementMode
pub struct BillingFlowParams_SubscriptionUpdateParams_ReplacementMode {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$ReplacementMode",
  )
}

///|
pub impl Eq for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with Eq::{
  equal,
  not_equal,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BillingFlowParams_SubscriptionUpdateParams_ReplacementMode",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBillingFlowParams_SubscriptionUpdateParams_ReplacementMode {
  fn as_billing_flow_params_subscription_update_params_replacement_mode(Self) -> BillingFlowParams_SubscriptionUpdateParams_ReplacementMode
}

///|
pub impl IsBillingFlowParams_SubscriptionUpdateParams_ReplacementMode for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn as_billing_flow_params_subscription_update_params_replacement_mode(
  self,
) {
  self
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with IsBillingFlowParams_SubscriptionUpdateParams_ReplacementMode::{
  as_billing_flow_params_subscription_update_params_replacement_mode,
}

///|
pub impl @JavaLang.IsObject for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_ReplacementMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.ReplacementMode#CHARGE_FULL_PRICE>
pub const BillingFlowParams_SubscriptionUpdateParams_ReplacementMode_CHARGE_FULL_PRICE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.ReplacementMode#CHARGE_PRORATED_PRICE>
pub const BillingFlowParams_SubscriptionUpdateParams_ReplacementMode_CHARGE_PRORATED_PRICE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.ReplacementMode#DEFERRED>
pub const BillingFlowParams_SubscriptionUpdateParams_ReplacementMode_DEFERRED : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.ReplacementMode#UNKNOWN_REPLACEMENT_MODE>
pub const BillingFlowParams_SubscriptionUpdateParams_ReplacementMode_UNKNOWN_REPLACEMENT_MODE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.ReplacementMode#WITHOUT_PRORATION>
pub const BillingFlowParams_SubscriptionUpdateParams_ReplacementMode_WITHOUT_PRORATION : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.ReplacementMode#WITH_TIME_PRORATION>
pub const BillingFlowParams_SubscriptionUpdateParams_ReplacementMode_WITH_TIME_PRORATION : Int32 = 1

///|
pub fn[T : @JniRuntime.JavaObject] BillingFlowParams_SubscriptionUpdateParams_ReplacementMode::cast(
  obj : T,
) -> BillingFlowParams_SubscriptionUpdateParams_ReplacementMode? {
  @JniRuntime.cast(obj.as_jobject())
}
