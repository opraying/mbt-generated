///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingConfigResponseListener>
/// java: com.android.billingclient.api.BillingConfigResponseListener
pub struct BillingConfigResponseListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingConfigResponseListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingConfigResponseListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingConfigResponseListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingConfigResponseListener")
}

///|
pub impl Eq for BillingConfigResponseListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingConfigResponseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingConfigResponseListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingConfigResponseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingConfigResponseListener with Eq::{equal, not_equal}

///|
pub extend BillingConfigResponseListener with Hash::{hash_combine, hash}

///|
pub extend BillingConfigResponseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingConfigResponseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingConfigResponseListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingConfigResponseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingConfigResponseListener {
  fn as_billing_config_response_listener(Self) -> BillingConfigResponseListener
}

///|
pub impl IsBillingConfigResponseListener for BillingConfigResponseListener with fn as_billing_config_response_listener(
  self,
) {
  self
}

///|
pub extend BillingConfigResponseListener with IsBillingConfigResponseListener::{
  as_billing_config_response_listener,
}

///|
pub impl @JavaLang.IsObject for BillingConfigResponseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingConfigResponseListener with @JavaLang.IsObject::{as_object}

///|
let m_billing_config_response_listener_on_billing_config_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingConfigResponseListener", b"onBillingConfigResponse",
  b"(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/BillingConfig;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingConfigResponseListener#onBillingConfigResponse(com.android.billingclient.api.BillingResult,%20com.android.billingclient.api.BillingConfig)>
pub fn[T0 : IsBillingResult, T1 : IsBillingConfig] BillingConfigResponseListener::on_billing_config_response(
  self : BillingConfigResponseListener,
  arg0 : T0,
  arg1 : T1?,
) -> Unit {
  let args = m_billing_config_response_listener_on_billing_config_response.borrow_args(
    2,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_billing_config().as_jobject()
  }
  args.set_obj(1, held1)
  m_billing_config_response_listener_on_billing_config_response.invoke_void(
    self.obj,
    args,
  )
  m_billing_config_response_listener_on_billing_config_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingConfigResponseListener::cast(
  obj : T,
) -> BillingConfigResponseListener? {
  @JniRuntime.cast(obj.as_jobject())
}
