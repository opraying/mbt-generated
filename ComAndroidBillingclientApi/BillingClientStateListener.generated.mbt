///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClientStateListener>
/// java: com.android.billingclient.api.BillingClientStateListener
pub struct BillingClientStateListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingClientStateListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingClientStateListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingClientStateListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingClientStateListener")
}

///|
pub impl Eq for BillingClientStateListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingClientStateListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingClientStateListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingClientStateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingClientStateListener with Eq::{equal, not_equal}

///|
pub extend BillingClientStateListener with Hash::{hash_combine, hash}

///|
pub extend BillingClientStateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingClientStateListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingClientStateListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingClientStateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingClientStateListener {
  fn as_billing_client_state_listener(Self) -> BillingClientStateListener
}

///|
pub impl IsBillingClientStateListener for BillingClientStateListener with fn as_billing_client_state_listener(
  self,
) {
  self
}

///|
pub extend BillingClientStateListener with IsBillingClientStateListener::{
  as_billing_client_state_listener,
}

///|
pub impl @JavaLang.IsObject for BillingClientStateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingClientStateListener with @JavaLang.IsObject::{as_object}

///|
let m_billing_client_state_listener_on_billing_service_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClientStateListener", b"onBillingServiceDisconnected",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClientStateListener#onBillingServiceDisconnected()>
pub fn BillingClientStateListener::on_billing_service_disconnected(
  self : BillingClientStateListener,
) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_billing_client_state_listener_on_billing_service_disconnected.invoke_void(
    self.obj,
    args,
  )
}

///|
let m_billing_client_state_listener_on_billing_setup_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingClientStateListener", b"onBillingSetupFinished",
  b"(Lcom/android/billingclient/api/BillingResult;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClientStateListener#onBillingSetupFinished(com.android.billingclient.api.BillingResult)>
pub fn[T : IsBillingResult] BillingClientStateListener::on_billing_setup_finished(
  self : BillingClientStateListener,
  arg0 : T,
) -> Unit {
  let args = m_billing_client_state_listener_on_billing_setup_finished.borrow_args(
    1,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  m_billing_client_state_listener_on_billing_setup_finished.invoke_void(
    self.obj,
    args,
  )
  m_billing_client_state_listener_on_billing_setup_finished.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingClientStateListener::cast(
  obj : T,
) -> BillingClientStateListener? {
  @JniRuntime.cast(obj.as_jobject())
}
