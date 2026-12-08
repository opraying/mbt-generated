///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.SkuType>
/// java: com.android.billingclient.api.BillingClient$SkuType
pub struct BillingClient_SkuType {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_SkuType with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_SkuType with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_SkuType with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingClient$SkuType")
}

///|
pub impl Eq for BillingClient_SkuType with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingClient_SkuType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingClient_SkuType with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingClient_SkuType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingClient_SkuType with Eq::{equal, not_equal}

///|
pub extend BillingClient_SkuType with Hash::{hash_combine, hash}

///|
pub extend BillingClient_SkuType with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingClient_SkuType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingClient_SkuType",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingClient_SkuType with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingClient_SkuType {
  fn as_billing_client_sku_type(Self) -> BillingClient_SkuType
}

///|
pub impl IsBillingClient_SkuType for BillingClient_SkuType with fn as_billing_client_sku_type(
  self,
) {
  self
}

///|
pub extend BillingClient_SkuType with IsBillingClient_SkuType::{
  as_billing_client_sku_type,
}

///|
pub impl @JavaLang.IsObject for BillingClient_SkuType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingClient_SkuType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BillingClient_SkuType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend BillingClient_SkuType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.SkuType#INAPP>
pub const BillingClient_SkuType_INAPP : String = "inapp"

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.SkuType#SUBS>
pub const BillingClient_SkuType_SUBS : String = "subs"

///|
pub fn[T : @JniRuntime.JavaObject] BillingClient_SkuType::cast(
  obj : T,
) -> BillingClient_SkuType? {
  @JniRuntime.cast(obj.as_jobject())
}
