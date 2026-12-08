///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.ProductDetailsParams>
/// java: com.android.billingclient.api.BillingFlowParams$ProductDetailsParams
pub struct BillingFlowParams_ProductDetailsParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_ProductDetailsParams with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_ProductDetailsParams with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams_ProductDetailsParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingFlowParams$ProductDetailsParams")
}

///|
pub impl Eq for BillingFlowParams_ProductDetailsParams with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingFlowParams_ProductDetailsParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingFlowParams_ProductDetailsParams with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingFlowParams_ProductDetailsParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingFlowParams_ProductDetailsParams with Eq::{equal, not_equal}

///|
pub extend BillingFlowParams_ProductDetailsParams with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BillingFlowParams_ProductDetailsParams with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingFlowParams_ProductDetailsParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BillingFlowParams_ProductDetailsParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingFlowParams_ProductDetailsParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingFlowParams_ProductDetailsParams {
  fn as_billing_flow_params_product_details_params(Self) -> BillingFlowParams_ProductDetailsParams
}

///|
pub impl IsBillingFlowParams_ProductDetailsParams for BillingFlowParams_ProductDetailsParams with fn as_billing_flow_params_product_details_params(
  self,
) {
  self
}

///|
pub extend BillingFlowParams_ProductDetailsParams with IsBillingFlowParams_ProductDetailsParams::{
  as_billing_flow_params_product_details_params,
}

///|
pub impl @JavaLang.IsObject for BillingFlowParams_ProductDetailsParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingFlowParams_ProductDetailsParams with @JavaLang.IsObject::{
  as_object,
}

///|
let m_billing_flow_params_product_details_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$ProductDetailsParams", b"newBuilder",
  b"()Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.ProductDetailsParams#newBuilder()>
pub fn BillingFlowParams_ProductDetailsParams::new_builder() -> BillingFlowParams_ProductDetailsParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_product_details_params_new_builder.invoke_static_obj(
    args,
  )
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
let m_billing_flow_params_product_details_params_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$ProductDetailsParams", b"zza",
  b"()Lcom/android/billingclient/api/ProductDetails;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.ProductDetailsParams#zza()>
pub fn BillingFlowParams_ProductDetailsParams::zza(
  self : BillingFlowParams_ProductDetailsParams,
) -> ProductDetails {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_product_details_params_zza.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProductDetails::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProductDetails::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_product_details_params_zzb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams$ProductDetailsParams", b"zzb",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams.ProductDetailsParams#zzb()>
pub fn BillingFlowParams_ProductDetailsParams::zzb(
  self : BillingFlowParams_ProductDetailsParams,
) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_product_details_params_zzb.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingFlowParams_ProductDetailsParams::cast(
  obj : T,
) -> BillingFlowParams_ProductDetailsParams? {
  @JniRuntime.cast(obj.as_jobject())
}
