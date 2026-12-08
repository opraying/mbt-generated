///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ConsumeResponseListener>
/// java: com.android.billingclient.api.ConsumeResponseListener
pub struct ConsumeResponseListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ConsumeResponseListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ConsumeResponseListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ConsumeResponseListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/ConsumeResponseListener")
}

///|
pub impl Eq for ConsumeResponseListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ConsumeResponseListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ConsumeResponseListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ConsumeResponseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ConsumeResponseListener with Eq::{equal, not_equal}

///|
pub extend ConsumeResponseListener with Hash::{hash_combine, hash}

///|
pub extend ConsumeResponseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ConsumeResponseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConsumeResponseListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ConsumeResponseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsConsumeResponseListener {
  fn as_consume_response_listener(Self) -> ConsumeResponseListener
}

///|
pub impl IsConsumeResponseListener for ConsumeResponseListener with fn as_consume_response_listener(
  self,
) {
  self
}

///|
pub extend ConsumeResponseListener with IsConsumeResponseListener::{
  as_consume_response_listener,
}

///|
pub impl @JavaLang.IsObject for ConsumeResponseListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ConsumeResponseListener with @JavaLang.IsObject::{as_object}

///|
let m_consume_response_listener_on_consume_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ConsumeResponseListener", b"onConsumeResponse",
  b"(Lcom/android/billingclient/api/BillingResult;Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ConsumeResponseListener#onConsumeResponse(com.android.billingclient.api.BillingResult,%20java.lang.String)>
pub fn[T : IsBillingResult] ConsumeResponseListener::on_consume_response(
  self : ConsumeResponseListener,
  arg0 : T,
  arg1 : String,
) -> Unit {
  let args = m_consume_response_listener_on_consume_response.borrow_args(2)
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = match @JniRuntime.jstring(arg1) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(1, held1)
  m_consume_response_listener_on_consume_response.invoke_void(self.obj, args)
  m_consume_response_listener_on_consume_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConsumeResponseListener::cast(
  obj : T,
) -> ConsumeResponseListener? {
  @JniRuntime.cast(obj.as_jobject())
}
