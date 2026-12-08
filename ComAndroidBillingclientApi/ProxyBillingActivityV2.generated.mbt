///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivityV2>
/// java: com.android.billingclient.api.ProxyBillingActivityV2
pub struct ProxyBillingActivityV2 {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProxyBillingActivityV2 with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProxyBillingActivityV2 with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProxyBillingActivityV2 with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProxyBillingActivityV2")
}

///|
pub impl Eq for ProxyBillingActivityV2 with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ProxyBillingActivityV2 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProxyBillingActivityV2 with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProxyBillingActivityV2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProxyBillingActivityV2 with Eq::{equal, not_equal}

///|
pub extend ProxyBillingActivityV2 with Hash::{hash_combine, hash}

///|
pub extend ProxyBillingActivityV2 with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyBillingActivityV2 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProxyBillingActivityV2",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProxyBillingActivityV2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyBillingActivityV2 {
  fn as_proxy_billing_activity_v2(Self) -> ProxyBillingActivityV2
}

///|
pub impl IsProxyBillingActivityV2 for ProxyBillingActivityV2 with fn as_proxy_billing_activity_v2(
  self,
) {
  self
}

///|
pub extend ProxyBillingActivityV2 with IsProxyBillingActivityV2::{
  as_proxy_billing_activity_v2,
}

///|
let m_proxy_billing_activity_v2_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProxyBillingActivityV2", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivityV2#ProxyBillingActivityV2()>
pub fn ProxyBillingActivityV2::new() -> ProxyBillingActivityV2 {
  let args = @JniRuntime.Args::make(0)
  let made = m_proxy_billing_activity_v2_new.invoke_new(args)
  match made {
    Some(obj) => ProxyBillingActivityV2::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyBillingActivityV2::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_billing_activity_v2_on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProxyBillingActivityV2", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivityV2#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ProxyBillingActivityV2::on_create(
  self : ProxyBillingActivityV2,
  arg0 : T?,
) -> Unit {
  let args = m_proxy_billing_activity_v2_on_create.borrow_args(1)
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(0, held0)
  m_proxy_billing_activity_v2_on_create.invoke_void(self.obj, args)
  m_proxy_billing_activity_v2_on_create.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_proxy_billing_activity_v2_on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProxyBillingActivityV2", b"onSaveInstanceState",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProxyBillingActivityV2#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ProxyBillingActivityV2::on_save_instance_state(
  self : ProxyBillingActivityV2,
  out_state : T,
) -> Unit {
  let args = m_proxy_billing_activity_v2_on_save_instance_state.borrow_args(1)
  let held0 = out_state.as_bundle().as_jobject()
  args.set_obj(0, held0)
  m_proxy_billing_activity_v2_on_save_instance_state.invoke_void(self.obj, args)
  m_proxy_billing_activity_v2_on_save_instance_state.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyBillingActivityV2::cast(
  obj : T,
) -> ProxyBillingActivityV2? {
  @JniRuntime.cast(obj.as_jobject())
}
