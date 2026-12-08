///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.ProductDetailsParams.Builder>
/// java: com.android.billingclient.api.BillingFlowParams$ProductDetailsParams$Builder
pub struct BillingFlowParams_ProductDetailsParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_ProductDetailsParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_ProductDetailsParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_ProductDetailsParams_Builder with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder",
  )
}

///|
pub impl Eq for BillingFlowParams_ProductDetailsParams_Builder with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingFlowParams_ProductDetailsParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingFlowParams_ProductDetailsParams_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingFlowParams_ProductDetailsParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingFlowParams_ProductDetailsParams_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend BillingFlowParams_ProductDetailsParams_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BillingFlowParams_ProductDetailsParams_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BillingFlowParams_ProductDetailsParams_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BillingFlowParams_ProductDetailsParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingFlowParams_ProductDetailsParams_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBillingFlowParams_ProductDetailsParams_Builder {
  fn as_billing_flow_params_product_details_params_builder(Self) -> BillingFlowParams_ProductDetailsParams_Builder
}

///|
pub impl IsBillingFlowParams_ProductDetailsParams_Builder for BillingFlowParams_ProductDetailsParams_Builder with fn as_billing_flow_params_product_details_params_builder(
  self,
) {
  self
}

///|
pub extend BillingFlowParams_ProductDetailsParams_Builder with IsBillingFlowParams_ProductDetailsParams_Builder::{
  as_billing_flow_params_product_details_params_builder,
}

///|
pub impl @JavaLang.IsObject for BillingFlowParams_ProductDetailsParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingFlowParams_ProductDetailsParams_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_billing_flow_params_product_details_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder",
  b"build", b"()Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.ProductDetailsParams.Builder#build()>
pub fn BillingFlowParams_ProductDetailsParams_Builder::build(
  self : BillingFlowParams_ProductDetailsParams_Builder,
) -> BillingFlowParams_ProductDetailsParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_product_details_params_builder_build.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_ProductDetailsParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BillingFlowParams_ProductDetailsParams::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_product_details_params_builder_set_offer_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder",
  b"setOfferToken", b"(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.ProductDetailsParams.Builder#setOfferToken(java.lang.String)>
pub fn BillingFlowParams_ProductDetailsParams_Builder::set_offer_token(
  self : BillingFlowParams_ProductDetailsParams_Builder,
  offer_token : String,
) -> BillingFlowParams_ProductDetailsParams_Builder {
  let args = m_billing_flow_params_product_details_params_builder_set_offer_token.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(offer_token) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_billing_flow_params_product_details_params_builder_set_offer_token.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_product_details_params_builder_set_offer_token.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_ProductDetailsParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      BillingFlowParams_ProductDetailsParams_Builder::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_product_details_params_builder_set_product_details : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder",
  b"setProductDetails", b"(Lcom/android/billingclient/api/ProductDetails;)Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.ProductDetailsParams.Builder#setProductDetails(com.android.billingclient.api.ProductDetails)>
pub fn[T : IsProductDetails] BillingFlowParams_ProductDetailsParams_Builder::set_product_details(
  self : BillingFlowParams_ProductDetailsParams_Builder,
  product_details : T,
) -> BillingFlowParams_ProductDetailsParams_Builder {
  let args = m_billing_flow_params_product_details_params_builder_set_product_details.borrow_args(
    1,
  )
  let held0 = product_details.as_product_details().as_jobject()
  args.set_obj(0, held0)
  let value = m_billing_flow_params_product_details_params_builder_set_product_details.invoke_obj(
    self.obj,
    args,
  )
  m_billing_flow_params_product_details_params_builder_set_product_details.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_ProductDetailsParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      BillingFlowParams_ProductDetailsParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingFlowParams_ProductDetailsParams_Builder::cast(
  obj : T,
) -> BillingFlowParams_ProductDetailsParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
