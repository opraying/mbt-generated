///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AcknowledgePurchaseResponseListener>
/// java: com.android.billingclient.api.AcknowledgePurchaseResponseListener
pub struct AcknowledgePurchaseResponseListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseResponseListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseResponseListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseResponseListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/AcknowledgePurchaseResponseListener")
}

///|
pub impl Eq for AcknowledgePurchaseResponseListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for AcknowledgePurchaseResponseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for AcknowledgePurchaseResponseListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend AcknowledgePurchaseResponseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend AcknowledgePurchaseResponseListener with Eq::{equal, not_equal}

///|
pub extend AcknowledgePurchaseResponseListener with Hash::{hash_combine, hash}

///|
pub extend AcknowledgePurchaseResponseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AcknowledgePurchaseResponseListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AcknowledgePurchaseResponseListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend AcknowledgePurchaseResponseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAcknowledgePurchaseResponseListener {
  fn as_acknowledge_purchase_response_listener(Self) -> AcknowledgePurchaseResponseListener
}

///|
pub impl IsAcknowledgePurchaseResponseListener for AcknowledgePurchaseResponseListener with fn as_acknowledge_purchase_response_listener(
  self,
) {
  self
}

///|
pub extend AcknowledgePurchaseResponseListener with IsAcknowledgePurchaseResponseListener::{
  as_acknowledge_purchase_response_listener,
}

///|
pub impl @JavaLang.IsObject for AcknowledgePurchaseResponseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend AcknowledgePurchaseResponseListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_acknowledge_purchase_response_listener_on_acknowledge_purchase_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AcknowledgePurchaseResponseListener", b"onAcknowledgePurchaseResponse",
  b"(Lcom/android/billingclient/api/BillingResult;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AcknowledgePurchaseResponseListener#onAcknowledgePurchaseResponse(com.android.billingclient.api.BillingResult)>
pub fn[T : IsBillingResult] AcknowledgePurchaseResponseListener::on_acknowledge_purchase_response(
  self : AcknowledgePurchaseResponseListener,
  arg0 : T,
) -> Unit {
  let args = m_acknowledge_purchase_response_listener_on_acknowledge_purchase_response.borrow_args(
    1,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  m_acknowledge_purchase_response_listener_on_acknowledge_purchase_response.invoke_void(
    self.obj,
    args,
  )
  m_acknowledge_purchase_response_listener_on_acknowledge_purchase_response.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] AcknowledgePurchaseResponseListener::cast(
  obj : T,
) -> AcknowledgePurchaseResponseListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
pub fn AcknowledgePurchaseResponseListener::implement(
  on_acknowledge_purchase_response : (BillingResult) -> Unit,
) -> AcknowledgePurchaseResponseListener raise @JniRuntime.JniError {
  let proxy = @JniRuntime.implement(
    [b"com/android/billingclient/api/AcknowledgePurchaseResponseListener"],
    fn(name, args) {
      if name == "onAcknowledgePurchaseResponse" && args.length() >= 1 {
        match args[0] {
          Some(obj) =>
            on_acknowledge_purchase_response(BillingResult::from_jobject(obj))
          None => ()
        }
      }
      None
    },
  )
  AcknowledgePurchaseResponseListener::from_jobject(proxy)
}
