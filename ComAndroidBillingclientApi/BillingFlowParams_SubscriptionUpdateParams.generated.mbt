///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams>
/// java: com.android.billingclient.api.BillingFlowParams$SubscriptionUpdateParams
pub struct BillingFlowParams_SubscriptionUpdateParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams",
  )
}

///|
pub impl Eq for BillingFlowParams_SubscriptionUpdateParams with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingFlowParams_SubscriptionUpdateParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingFlowParams_SubscriptionUpdateParams with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams with Eq::{
  equal,
  not_equal,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BillingFlowParams_SubscriptionUpdateParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BillingFlowParams_SubscriptionUpdateParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBillingFlowParams_SubscriptionUpdateParams {
  fn as_billing_flow_params_subscription_update_params(Self) -> BillingFlowParams_SubscriptionUpdateParams
}

///|
pub impl IsBillingFlowParams_SubscriptionUpdateParams for BillingFlowParams_SubscriptionUpdateParams with fn as_billing_flow_params_subscription_update_params(
  self,
) {
  self
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams with IsBillingFlowParams_SubscriptionUpdateParams::{
  as_billing_flow_params_subscription_update_params,
}

///|
pub impl @JavaLang.IsObject for BillingFlowParams_SubscriptionUpdateParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams with @JavaLang.IsObject::{
  as_object,
}

///|
let m_billing_flow_params_subscription_update_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams", b"newBuilder",
  b"()Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams#newBuilder()>
pub fn BillingFlowParams_SubscriptionUpdateParams::new_builder() -> BillingFlowParams_SubscriptionUpdateParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_subscription_update_params_new_builder.invoke_static_obj(
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_SubscriptionUpdateParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      BillingFlowParams_SubscriptionUpdateParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingFlowParams_SubscriptionUpdateParams::cast(
  obj : T,
) -> BillingFlowParams_SubscriptionUpdateParams? {
  @JniRuntime.cast(obj.as_jobject())
}
