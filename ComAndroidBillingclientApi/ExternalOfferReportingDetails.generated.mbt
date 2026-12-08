///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ExternalOfferReportingDetails>
/// java: com.android.billingclient.api.ExternalOfferReportingDetails
pub struct ExternalOfferReportingDetails {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferReportingDetails with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferReportingDetails with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferReportingDetails with fn static_class_name() {
  Some(b"com/android/billingclient/api/ExternalOfferReportingDetails")
}

///|
pub impl Eq for ExternalOfferReportingDetails with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ExternalOfferReportingDetails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ExternalOfferReportingDetails with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ExternalOfferReportingDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ExternalOfferReportingDetails with Eq::{equal, not_equal}

///|
pub extend ExternalOfferReportingDetails with Hash::{hash_combine, hash}

///|
pub extend ExternalOfferReportingDetails with Show::{output, to_string}

///|
pub impl @debug.Debug for ExternalOfferReportingDetails with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExternalOfferReportingDetails",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ExternalOfferReportingDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsExternalOfferReportingDetails {
  fn as_external_offer_reporting_details(Self) -> ExternalOfferReportingDetails
}

///|
pub impl IsExternalOfferReportingDetails for ExternalOfferReportingDetails with fn as_external_offer_reporting_details(
  self,
) {
  self
}

///|
pub extend ExternalOfferReportingDetails with IsExternalOfferReportingDetails::{
  as_external_offer_reporting_details,
}

///|
pub impl @JavaLang.IsObject for ExternalOfferReportingDetails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ExternalOfferReportingDetails with @JavaLang.IsObject::{as_object}

///|
let m_external_offer_reporting_details_get_external_transaction_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ExternalOfferReportingDetails", b"getExternalTransactionToken",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ExternalOfferReportingDetails#getExternalTransactionToken()>
pub fn ExternalOfferReportingDetails::get_external_transaction_token(
  self : ExternalOfferReportingDetails,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_external_offer_reporting_details_get_external_transaction_token.invoke_obj(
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
pub fn[T : @JniRuntime.JavaObject] ExternalOfferReportingDetails::cast(
  obj : T,
) -> ExternalOfferReportingDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
