///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AlternativeBillingOnlyAvailabilityListener>
/// java: com.android.billingclient.api.AlternativeBillingOnlyAvailabilityListener
pub struct AlternativeBillingOnlyAvailabilityListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyAvailabilityListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyAvailabilityListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyAvailabilityListener with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/AlternativeBillingOnlyAvailabilityListener",
  )
}

///|
pub impl Eq for AlternativeBillingOnlyAvailabilityListener with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for AlternativeBillingOnlyAvailabilityListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for AlternativeBillingOnlyAvailabilityListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend AlternativeBillingOnlyAvailabilityListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend AlternativeBillingOnlyAvailabilityListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AlternativeBillingOnlyAvailabilityListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlternativeBillingOnlyAvailabilityListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlternativeBillingOnlyAvailabilityListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlternativeBillingOnlyAvailabilityListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend AlternativeBillingOnlyAvailabilityListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlternativeBillingOnlyAvailabilityListener {
  fn as_alternative_billing_only_availability_listener(Self) -> AlternativeBillingOnlyAvailabilityListener
}

///|
pub impl IsAlternativeBillingOnlyAvailabilityListener for AlternativeBillingOnlyAvailabilityListener with fn as_alternative_billing_only_availability_listener(
  self,
) {
  self
}

///|
pub extend AlternativeBillingOnlyAvailabilityListener with IsAlternativeBillingOnlyAvailabilityListener::{
  as_alternative_billing_only_availability_listener,
}

///|
pub impl @JavaLang.IsObject for AlternativeBillingOnlyAvailabilityListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend AlternativeBillingOnlyAvailabilityListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_alternative_billing_only_availability_listener_on_alternative_billing_only_availability_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AlternativeBillingOnlyAvailabilityListener", b"onAlternativeBillingOnlyAvailabilityResponse",
  b"(Lcom/android/billingclient/api/BillingResult;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AlternativeBillingOnlyAvailabilityListener#onAlternativeBillingOnlyAvailabilityResponse(com.android.billingclient.api.BillingResult)>
pub fn[T : IsBillingResult] AlternativeBillingOnlyAvailabilityListener::on_alternative_billing_only_availability_response(
  self : AlternativeBillingOnlyAvailabilityListener,
  arg0 : T,
) -> Unit {
  let args = m_alternative_billing_only_availability_listener_on_alternative_billing_only_availability_response.borrow_args(
    1,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  m_alternative_billing_only_availability_listener_on_alternative_billing_only_availability_response.invoke_void(
    self.obj,
    args,
  )
  m_alternative_billing_only_availability_listener_on_alternative_billing_only_availability_response.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlternativeBillingOnlyAvailabilityListener::cast(
  obj : T,
) -> AlternativeBillingOnlyAvailabilityListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
pub fn AlternativeBillingOnlyAvailabilityListener::implement(
  on_alternative_billing_only_availability_response : (BillingResult) -> Unit,
) -> AlternativeBillingOnlyAvailabilityListener raise @JniRuntime.JniError {
  let proxy = @JniRuntime.implement(
    [
      b"com/android/billingclient/api/AlternativeBillingOnlyAvailabilityListener",
    ],
    fn(name, args) {
      if name == "onAlternativeBillingOnlyAvailabilityResponse" &&
        args.length() >= 1 {
        match args[0] {
          Some(obj) =>
            on_alternative_billing_only_availability_response(
              BillingResult::from_jobject(obj),
            )
          None => ()
        }
      }
      None
    },
  )
  AlternativeBillingOnlyAvailabilityListener::from_jobject(proxy)
}
