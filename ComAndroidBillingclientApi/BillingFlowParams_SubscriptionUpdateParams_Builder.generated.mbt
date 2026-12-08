///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.Builder>
/// java: com.android.billingclient.api.BillingFlowParams$SubscriptionUpdateParams$Builder
pub struct BillingFlowParams_SubscriptionUpdateParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_SubscriptionUpdateParams_Builder with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder",
  )
}

///|
pub impl Eq for BillingFlowParams_SubscriptionUpdateParams_Builder with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingFlowParams_SubscriptionUpdateParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingFlowParams_SubscriptionUpdateParams_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BillingFlowParams_SubscriptionUpdateParams_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BillingFlowParams_SubscriptionUpdateParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBillingFlowParams_SubscriptionUpdateParams_Builder {
  fn as_billing_flow_params_subscription_update_params_builder(Self) -> BillingFlowParams_SubscriptionUpdateParams_Builder
}

///|
pub impl IsBillingFlowParams_SubscriptionUpdateParams_Builder for BillingFlowParams_SubscriptionUpdateParams_Builder with fn as_billing_flow_params_subscription_update_params_builder(
  self,
) {
  self
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_Builder with IsBillingFlowParams_SubscriptionUpdateParams_Builder::{
  as_billing_flow_params_subscription_update_params_builder,
}

///|
pub impl @JavaLang.IsObject for BillingFlowParams_SubscriptionUpdateParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingFlowParams_SubscriptionUpdateParams_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_billing_flow_params_subscription_update_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder",
  b"build", b"()Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.Builder#build()>
pub fn BillingFlowParams_SubscriptionUpdateParams_Builder::build(
  self : BillingFlowParams_SubscriptionUpdateParams_Builder,
) -> BillingFlowParams_SubscriptionUpdateParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_subscription_update_params_builder_build.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_SubscriptionUpdateParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BillingFlowParams_SubscriptionUpdateParams::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_subscription_update_params_builder_set_old_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder",
  b"setOldPurchaseToken", b"(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.Builder#setOldPurchaseToken(java.lang.String)>
pub fn BillingFlowParams_SubscriptionUpdateParams_Builder::set_old_purchase_token(
  self : BillingFlowParams_SubscriptionUpdateParams_Builder,
  purchase_token : String,
) -> BillingFlowParams_SubscriptionUpdateParams_Builder {
  let args = m_billing_flow_params_subscription_update_params_builder_set_old_purchase_token.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(purchase_token) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_billing_flow_params_subscription_update_params_builder_set_old_purchase_token.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_subscription_update_params_builder_set_old_purchase_token.release_args()
  @JniRuntime.keepalive(held0)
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
let m_billing_flow_params_subscription_update_params_builder_set_original_external_transaction_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder",
  b"setOriginalExternalTransactionId", b"(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.Builder#setOriginalExternalTransactionId(java.lang.String)>
pub fn BillingFlowParams_SubscriptionUpdateParams_Builder::set_original_external_transaction_id(
  self : BillingFlowParams_SubscriptionUpdateParams_Builder,
  external_transaction_id : String,
) -> BillingFlowParams_SubscriptionUpdateParams_Builder {
  let args = m_billing_flow_params_subscription_update_params_builder_set_original_external_transaction_id.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(external_transaction_id) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_billing_flow_params_subscription_update_params_builder_set_original_external_transaction_id.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_subscription_update_params_builder_set_original_external_transaction_id.release_args()
  @JniRuntime.keepalive(held0)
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
let m_billing_flow_params_subscription_update_params_builder_set_subscription_replacement_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder",
  b"setSubscriptionReplacementMode", b"(I)Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.Builder#setSubscriptionReplacementMode(int)>
pub fn BillingFlowParams_SubscriptionUpdateParams_Builder::set_subscription_replacement_mode(
  self : BillingFlowParams_SubscriptionUpdateParams_Builder,
  subscription_replacement_mode : Int32,
) -> BillingFlowParams_SubscriptionUpdateParams_Builder {
  let args = m_billing_flow_params_subscription_update_params_builder_set_subscription_replacement_mode.borrow_args(
    1,
  )
  args.set_i32(0, subscription_replacement_mode)
  let value = m_billing_flow_params_subscription_update_params_builder_set_subscription_replacement_mode.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_subscription_update_params_builder_set_subscription_replacement_mode.release_args()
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
let m_billing_flow_params_subscription_update_params_builder_zzb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder",
  b"zzb", b"(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.SubscriptionUpdateParams.Builder#zzb(java.lang.String)>
pub fn BillingFlowParams_SubscriptionUpdateParams_Builder::zzb(
  self : BillingFlowParams_SubscriptionUpdateParams_Builder,
  arg0 : String,
) -> BillingFlowParams_SubscriptionUpdateParams_Builder {
  let args = m_billing_flow_params_subscription_update_params_builder_zzb.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(arg0) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_billing_flow_params_subscription_update_params_builder_zzb.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_subscription_update_params_builder_zzb.release_args()
  @JniRuntime.keepalive(held0)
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
pub fn[T : @JniRuntime.JavaObject] BillingFlowParams_SubscriptionUpdateParams_Builder::cast(
  obj : T,
) -> BillingFlowParams_SubscriptionUpdateParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
