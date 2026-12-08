///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.ProductType>
/// java: com.android.billingclient.api.BillingClient$ProductType
pub struct BillingClient_ProductType {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_ProductType with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_ProductType with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_ProductType with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingClient$ProductType")
}

///|
pub impl Eq for BillingClient_ProductType with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingClient_ProductType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingClient_ProductType with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingClient_ProductType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingClient_ProductType with Eq::{equal, not_equal}

///|
pub extend BillingClient_ProductType with Hash::{hash_combine, hash}

///|
pub extend BillingClient_ProductType with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingClient_ProductType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingClient_ProductType",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingClient_ProductType with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingClient_ProductType {
  fn as_billing_client_product_type(Self) -> BillingClient_ProductType
}

///|
pub impl IsBillingClient_ProductType for BillingClient_ProductType with fn as_billing_client_product_type(
  self,
) {
  self
}

///|
pub extend BillingClient_ProductType with IsBillingClient_ProductType::{
  as_billing_client_product_type,
}

///|
pub impl @JavaLang.IsObject for BillingClient_ProductType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingClient_ProductType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BillingClient_ProductType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend BillingClient_ProductType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.ProductType#INAPP>
pub const BillingClient_ProductType_INAPP : String = "inapp"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.ProductType#SUBS>
pub const BillingClient_ProductType_SUBS : String = "subs"

///|
pub fn[T : @JniRuntime.JavaObject] BillingClient_ProductType::cast(
  obj : T,
) -> BillingClient_ProductType? {
  @JniRuntime.cast(obj.as_jobject())
}
