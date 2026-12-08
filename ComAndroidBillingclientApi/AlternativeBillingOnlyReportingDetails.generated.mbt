///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AlternativeBillingOnlyReportingDetails>
/// java: com.android.billingclient.api.AlternativeBillingOnlyReportingDetails
pub struct AlternativeBillingOnlyReportingDetails {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyReportingDetails with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyReportingDetails with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyReportingDetails with fn static_class_name() {
  Some(b"com/android/billingclient/api/AlternativeBillingOnlyReportingDetails")
}

///|
pub impl Eq for AlternativeBillingOnlyReportingDetails with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for AlternativeBillingOnlyReportingDetails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for AlternativeBillingOnlyReportingDetails with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend AlternativeBillingOnlyReportingDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend AlternativeBillingOnlyReportingDetails with Eq::{equal, not_equal}

///|
pub extend AlternativeBillingOnlyReportingDetails with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlternativeBillingOnlyReportingDetails with Show::{output, to_string}

///|
pub impl @debug.Debug for AlternativeBillingOnlyReportingDetails with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlternativeBillingOnlyReportingDetails",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend AlternativeBillingOnlyReportingDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlternativeBillingOnlyReportingDetails {
  fn as_alternative_billing_only_reporting_details(Self) -> AlternativeBillingOnlyReportingDetails
}

///|
pub impl IsAlternativeBillingOnlyReportingDetails for AlternativeBillingOnlyReportingDetails with fn as_alternative_billing_only_reporting_details(
  self,
) {
  self
}

///|
pub extend AlternativeBillingOnlyReportingDetails with IsAlternativeBillingOnlyReportingDetails::{
  as_alternative_billing_only_reporting_details,
}

///|
pub impl @JavaLang.IsObject for AlternativeBillingOnlyReportingDetails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend AlternativeBillingOnlyReportingDetails with @JavaLang.IsObject::{
  as_object,
}

///|
let m_alternative_billing_only_reporting_details_get_external_transaction_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AlternativeBillingOnlyReportingDetails", b"getExternalTransactionToken",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AlternativeBillingOnlyReportingDetails#getExternalTransactionToken()>
pub fn AlternativeBillingOnlyReportingDetails::get_external_transaction_token(
  self : AlternativeBillingOnlyReportingDetails,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_alternative_billing_only_reporting_details_get_external_transaction_token.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AlternativeBillingOnlyReportingDetails::cast(
  obj : T,
) -> AlternativeBillingOnlyReportingDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
