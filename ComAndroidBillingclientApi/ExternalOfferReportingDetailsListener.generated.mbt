///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ExternalOfferReportingDetailsListener>
/// java: com.android.billingclient.api.ExternalOfferReportingDetailsListener
pub struct ExternalOfferReportingDetailsListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferReportingDetailsListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferReportingDetailsListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferReportingDetailsListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/ExternalOfferReportingDetailsListener")
}

///|
pub impl Eq for ExternalOfferReportingDetailsListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ExternalOfferReportingDetailsListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ExternalOfferReportingDetailsListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ExternalOfferReportingDetailsListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ExternalOfferReportingDetailsListener with Eq::{equal, not_equal}

///|
pub extend ExternalOfferReportingDetailsListener with Hash::{hash_combine, hash}

///|
pub extend ExternalOfferReportingDetailsListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ExternalOfferReportingDetailsListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExternalOfferReportingDetailsListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ExternalOfferReportingDetailsListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsExternalOfferReportingDetailsListener {
  fn as_external_offer_reporting_details_listener(Self) -> ExternalOfferReportingDetailsListener
}

///|
pub impl IsExternalOfferReportingDetailsListener for ExternalOfferReportingDetailsListener with fn as_external_offer_reporting_details_listener(
  self,
) {
  self
}

///|
pub extend ExternalOfferReportingDetailsListener with IsExternalOfferReportingDetailsListener::{
  as_external_offer_reporting_details_listener,
}

///|
pub impl @JavaLang.IsObject for ExternalOfferReportingDetailsListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ExternalOfferReportingDetailsListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_external_offer_reporting_details_listener_on_external_offer_reporting_details_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ExternalOfferReportingDetailsListener", b"onExternalOfferReportingDetailsResponse",
  b"(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/ExternalOfferReportingDetails;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ExternalOfferReportingDetailsListener#onExternalOfferReportingDetailsResponse(com.android.billingclient.api.BillingResult,%20com.android.billingclient.api.ExternalOfferReportingDetails)>
pub fn[T0 : IsBillingResult, T1 : IsExternalOfferReportingDetails] ExternalOfferReportingDetailsListener::on_external_offer_reporting_details_response(
  self : ExternalOfferReportingDetailsListener,
  arg0 : T0,
  arg1 : T1?,
) -> Unit {
  let args = m_external_offer_reporting_details_listener_on_external_offer_reporting_details_response.borrow_args(
    2,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_external_offer_reporting_details().as_jobject()
  }
  args.set_obj(1, held1)
  m_external_offer_reporting_details_listener_on_external_offer_reporting_details_response.invoke_void(
    self.obj,
    args,
  )
  m_external_offer_reporting_details_listener_on_external_offer_reporting_details_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ExternalOfferReportingDetailsListener::cast(
  obj : T,
) -> ExternalOfferReportingDetailsListener? {
  @JniRuntime.cast(obj.as_jobject())
}
