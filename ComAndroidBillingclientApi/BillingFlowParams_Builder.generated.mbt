///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.Builder>
/// java: com.android.billingclient.api.BillingFlowParams$Builder
pub struct BillingFlowParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingFlowParams$Builder")
}

///|
pub impl Eq for BillingFlowParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingFlowParams_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingFlowParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingFlowParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingFlowParams_Builder with Eq::{equal, not_equal}

///|
pub extend BillingFlowParams_Builder with Hash::{hash_combine, hash}

///|
pub extend BillingFlowParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingFlowParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingFlowParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingFlowParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingFlowParams_Builder {
  fn as_billing_flow_params_builder(Self) -> BillingFlowParams_Builder
}

///|
pub impl IsBillingFlowParams_Builder for BillingFlowParams_Builder with fn as_billing_flow_params_builder(
  self,
) {
  self
}

///|
pub extend BillingFlowParams_Builder with IsBillingFlowParams_Builder::{
  as_billing_flow_params_builder,
}

///|
pub impl @JavaLang.IsObject for BillingFlowParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingFlowParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_billing_flow_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$Builder", b"build", b"()Lcom/android/billingclient/api/BillingFlowParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.Builder#build()>
pub fn BillingFlowParams_Builder::build(
  self : BillingFlowParams_Builder,
) -> BillingFlowParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_builder_build.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingFlowParams::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_builder_set_is_offer_personalized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$Builder", b"setIsOfferPersonalized",
  b"(Z)Lcom/android/billingclient/api/BillingFlowParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.Builder#setIsOfferPersonalized(boolean)>
pub fn BillingFlowParams_Builder::set_is_offer_personalized(
  self : BillingFlowParams_Builder,
  is_offer_personalized : Bool,
) -> BillingFlowParams_Builder {
  let args = m_billing_flow_params_builder_set_is_offer_personalized.borrow_args(
    1,
  )
  args.set_bool(0, is_offer_personalized)
  let value = m_billing_flow_params_builder_set_is_offer_personalized.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_builder_set_is_offer_personalized.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingFlowParams_Builder::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_builder_set_obfuscated_account_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$Builder", b"setObfuscatedAccountId",
  b"(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.Builder#setObfuscatedAccountId(java.lang.String)>
pub fn BillingFlowParams_Builder::set_obfuscated_account_id(
  self : BillingFlowParams_Builder,
  obfuscated_accountid : String,
) -> BillingFlowParams_Builder {
  let args = m_billing_flow_params_builder_set_obfuscated_account_id.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(obfuscated_accountid) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_billing_flow_params_builder_set_obfuscated_account_id.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_builder_set_obfuscated_account_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingFlowParams_Builder::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_builder_set_obfuscated_profile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$Builder", b"setObfuscatedProfileId",
  b"(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.Builder#setObfuscatedProfileId(java.lang.String)>
pub fn BillingFlowParams_Builder::set_obfuscated_profile_id(
  self : BillingFlowParams_Builder,
  obfuscated_profile_id : String,
) -> BillingFlowParams_Builder {
  let args = m_billing_flow_params_builder_set_obfuscated_profile_id.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(obfuscated_profile_id) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_billing_flow_params_builder_set_obfuscated_profile_id.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_builder_set_obfuscated_profile_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingFlowParams_Builder::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_builder_set_product_details_params_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$Builder", b"setProductDetailsParamsList",
  b"(Ljava/util/List;)Lcom/android/billingclient/api/BillingFlowParams$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;>;)Lcom/android/billingclient/api/BillingFlowParams$Builder;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.Builder#setProductDetailsParamsList(java.util.List)>
pub fn[T : @JavaUtil.IsList] BillingFlowParams_Builder::set_product_details_params_list(
  self : BillingFlowParams_Builder,
  product_details_params_list : T,
) -> BillingFlowParams_Builder {
  let args = m_billing_flow_params_builder_set_product_details_params_list.borrow_args(
    1,
  )
  let held0 = product_details_params_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let value = m_billing_flow_params_builder_set_product_details_params_list.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_builder_set_product_details_params_list.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingFlowParams_Builder::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_builder_set_sku_details : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$Builder", b"setSkuDetails", b"(Lcom/android/billingclient/api/SkuDetails;)Lcom/android/billingclient/api/BillingFlowParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.Builder#setSkuDetails(com.android.billingclient.api.SkuDetails)>
pub fn[T : IsSkuDetails] BillingFlowParams_Builder::set_sku_details(
  self : BillingFlowParams_Builder,
  sku_details : T,
) -> BillingFlowParams_Builder {
  let args = m_billing_flow_params_builder_set_sku_details.borrow_args(1)
  let held0 = sku_details.as_sku_details().as_jobject()
  args.set_obj(0, held0)
  let value = m_billing_flow_params_builder_set_sku_details.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_builder_set_sku_details.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingFlowParams_Builder::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_builder_set_subscription_update_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$Builder", b"setSubscriptionUpdateParams",
  b"(Lcom/android/billingclient/api/BillingFlowParams$SubscriptionUpdateParams;)Lcom/android/billingclient/api/BillingFlowParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.Builder#setSubscriptionUpdateParams(com.android.billingclient.api.BillingFlowParams.SubscriptionUpdateParams)>
pub fn[T : IsBillingFlowParams_SubscriptionUpdateParams] BillingFlowParams_Builder::set_subscription_update_params(
  self : BillingFlowParams_Builder,
  subscription_update_params : T,
) -> BillingFlowParams_Builder {
  let args = m_billing_flow_params_builder_set_subscription_update_params.borrow_args(
    1,
  )
  let held0 = subscription_update_params
    .as_billing_flow_params_subscription_update_params()
    .as_jobject()
  args.set_obj(0, held0)
  let value = m_billing_flow_params_builder_set_subscription_update_params.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_builder_set_subscription_update_params.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingFlowParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingFlowParams_Builder::cast(
  obj : T,
) -> BillingFlowParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
