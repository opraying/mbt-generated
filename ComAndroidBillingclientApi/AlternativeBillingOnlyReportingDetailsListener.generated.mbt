///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AlternativeBillingOnlyReportingDetailsListener>
/// java: com.android.billingclient.api.AlternativeBillingOnlyReportingDetailsListener
pub struct AlternativeBillingOnlyReportingDetailsListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyReportingDetailsListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyReportingDetailsListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyReportingDetailsListener with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/AlternativeBillingOnlyReportingDetailsListener",
  )
}

///|
pub impl Eq for AlternativeBillingOnlyReportingDetailsListener with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for AlternativeBillingOnlyReportingDetailsListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for AlternativeBillingOnlyReportingDetailsListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend AlternativeBillingOnlyReportingDetailsListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend AlternativeBillingOnlyReportingDetailsListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AlternativeBillingOnlyReportingDetailsListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlternativeBillingOnlyReportingDetailsListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlternativeBillingOnlyReportingDetailsListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlternativeBillingOnlyReportingDetailsListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend AlternativeBillingOnlyReportingDetailsListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlternativeBillingOnlyReportingDetailsListener {
  fn as_alternative_billing_only_reporting_details_listener(Self) -> AlternativeBillingOnlyReportingDetailsListener
}

///|
pub impl IsAlternativeBillingOnlyReportingDetailsListener for AlternativeBillingOnlyReportingDetailsListener with fn as_alternative_billing_only_reporting_details_listener(
  self,
) {
  self
}

///|
pub extend AlternativeBillingOnlyReportingDetailsListener with IsAlternativeBillingOnlyReportingDetailsListener::{
  as_alternative_billing_only_reporting_details_listener,
}

///|
pub impl @JavaLang.IsObject for AlternativeBillingOnlyReportingDetailsListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend AlternativeBillingOnlyReportingDetailsListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_alternative_billing_only_reporting_details_listener_on_alternative_billing_only_token_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AlternativeBillingOnlyReportingDetailsListener",
  b"onAlternativeBillingOnlyTokenResponse", b"(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/AlternativeBillingOnlyReportingDetails;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AlternativeBillingOnlyReportingDetailsListener#onAlternativeBillingOnlyTokenResponse(com.android.billingclient.api.BillingResult,%20com.android.billingclient.api.AlternativeBillingOnlyReportingDetails)>
pub fn[T0 : IsBillingResult, T1 : IsAlternativeBillingOnlyReportingDetails] AlternativeBillingOnlyReportingDetailsListener::on_alternative_billing_only_token_response(
  self : AlternativeBillingOnlyReportingDetailsListener,
  arg0 : T0,
  arg1 : T1?,
) -> Unit {
  let args = m_alternative_billing_only_reporting_details_listener_on_alternative_billing_only_token_response.borrow_args(
    2,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_alternative_billing_only_reporting_details().as_jobject()
  }
  args.set_obj(1, held1)
  m_alternative_billing_only_reporting_details_listener_on_alternative_billing_only_token_response.invoke_void(
    self.obj,
    args,
  )
  m_alternative_billing_only_reporting_details_listener_on_alternative_billing_only_token_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlternativeBillingOnlyReportingDetailsListener::cast(
  obj : T,
) -> AlternativeBillingOnlyReportingDetailsListener? {
  @JniRuntime.cast(obj.as_jobject())
}
