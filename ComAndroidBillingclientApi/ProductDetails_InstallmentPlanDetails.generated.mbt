///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.InstallmentPlanDetails>
/// java: com.android.billingclient.api.ProductDetails$InstallmentPlanDetails
pub struct ProductDetails_InstallmentPlanDetails {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_InstallmentPlanDetails with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_InstallmentPlanDetails with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_InstallmentPlanDetails with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProductDetails$InstallmentPlanDetails")
}

///|
pub impl Eq for ProductDetails_InstallmentPlanDetails with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ProductDetails_InstallmentPlanDetails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProductDetails_InstallmentPlanDetails with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProductDetails_InstallmentPlanDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProductDetails_InstallmentPlanDetails with Eq::{equal, not_equal}

///|
pub extend ProductDetails_InstallmentPlanDetails with Hash::{hash_combine, hash}

///|
pub extend ProductDetails_InstallmentPlanDetails with Show::{output, to_string}

///|
pub impl @debug.Debug for ProductDetails_InstallmentPlanDetails with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ProductDetails_InstallmentPlanDetails",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProductDetails_InstallmentPlanDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsProductDetails_InstallmentPlanDetails {
  fn as_product_details_installment_plan_details(Self) -> ProductDetails_InstallmentPlanDetails
}

///|
pub impl IsProductDetails_InstallmentPlanDetails for ProductDetails_InstallmentPlanDetails with fn as_product_details_installment_plan_details(
  self,
) {
  self
}

///|
pub extend ProductDetails_InstallmentPlanDetails with IsProductDetails_InstallmentPlanDetails::{
  as_product_details_installment_plan_details,
}

///|
pub impl @JavaLang.IsObject for ProductDetails_InstallmentPlanDetails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProductDetails_InstallmentPlanDetails with @JavaLang.IsObject::{
  as_object,
}

///|
let m_product_details_installment_plan_details_get_installment_plan_commitment_payments_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$InstallmentPlanDetails", b"getInstallmentPlanCommitmentPaymentsCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.InstallmentPlanDetails#getInstallmentPlanCommitmentPaymentsCount()>
pub fn ProductDetails_InstallmentPlanDetails::get_installment_plan_commitment_payments_count(
  self : ProductDetails_InstallmentPlanDetails,
) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_installment_plan_details_get_installment_plan_commitment_payments_count.invoke_i32(
    self.obj,
    args,
  )
  value
}

///|
let m_product_details_installment_plan_details_get_subsequent_installment_plan_commitment_payments_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$InstallmentPlanDetails", b"getSubsequentInstallmentPlanCommitmentPaymentsCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.InstallmentPlanDetails#getSubsequentInstallmentPlanCommitmentPaymentsCount()>
pub fn ProductDetails_InstallmentPlanDetails::get_subsequent_installment_plan_commitment_payments_count(
  self : ProductDetails_InstallmentPlanDetails,
) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_installment_plan_details_get_subsequent_installment_plan_commitment_payments_count.invoke_i32(
    self.obj,
    args,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ProductDetails_InstallmentPlanDetails::cast(
  obj : T,
) -> ProductDetails_InstallmentPlanDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
