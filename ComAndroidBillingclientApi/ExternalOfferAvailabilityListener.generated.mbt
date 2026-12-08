///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ExternalOfferAvailabilityListener>
/// java: com.android.billingclient.api.ExternalOfferAvailabilityListener
pub struct ExternalOfferAvailabilityListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferAvailabilityListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferAvailabilityListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferAvailabilityListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/ExternalOfferAvailabilityListener")
}

///|
pub impl Eq for ExternalOfferAvailabilityListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ExternalOfferAvailabilityListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ExternalOfferAvailabilityListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ExternalOfferAvailabilityListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ExternalOfferAvailabilityListener with Eq::{equal, not_equal}

///|
pub extend ExternalOfferAvailabilityListener with Hash::{hash_combine, hash}

///|
pub extend ExternalOfferAvailabilityListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ExternalOfferAvailabilityListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExternalOfferAvailabilityListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ExternalOfferAvailabilityListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsExternalOfferAvailabilityListener {
  fn as_external_offer_availability_listener(Self) -> ExternalOfferAvailabilityListener
}

///|
pub impl IsExternalOfferAvailabilityListener for ExternalOfferAvailabilityListener with fn as_external_offer_availability_listener(
  self,
) {
  self
}

///|
pub extend ExternalOfferAvailabilityListener with IsExternalOfferAvailabilityListener::{
  as_external_offer_availability_listener,
}

///|
pub impl @JavaLang.IsObject for ExternalOfferAvailabilityListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ExternalOfferAvailabilityListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_external_offer_availability_listener_on_external_offer_availability_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ExternalOfferAvailabilityListener", b"onExternalOfferAvailabilityResponse",
  b"(Lcom/android/billingclient/api/BillingResult;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ExternalOfferAvailabilityListener#onExternalOfferAvailabilityResponse(com.android.billingclient.api.BillingResult)>
pub fn[T : IsBillingResult] ExternalOfferAvailabilityListener::on_external_offer_availability_response(
  self : ExternalOfferAvailabilityListener,
  arg0 : T,
) -> Unit {
  let args = m_external_offer_availability_listener_on_external_offer_availability_response.borrow_args(
    1,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  m_external_offer_availability_listener_on_external_offer_availability_response.invoke_void(
    self.obj,
    args,
  )
  m_external_offer_availability_listener_on_external_offer_availability_response.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ExternalOfferAvailabilityListener::cast(
  obj : T,
) -> ExternalOfferAvailabilityListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
pub fn ExternalOfferAvailabilityListener::implement(
  on_external_offer_availability_response : (BillingResult) -> Unit,
) -> ExternalOfferAvailabilityListener raise @JniRuntime.JniError {
  let proxy = @JniRuntime.implement(
    [b"com/android/billingclient/api/ExternalOfferAvailabilityListener"],
    fn(name, args) {
      if name == "onExternalOfferAvailabilityResponse" && args.length() >= 1 {
        match args[0] {
          Some(obj) =>
            on_external_offer_availability_response(
              BillingResult::from_jobject(obj),
            )
          None => ()
        }
      }
      None
    },
  )
  ExternalOfferAvailabilityListener::from_jobject(proxy)
}
