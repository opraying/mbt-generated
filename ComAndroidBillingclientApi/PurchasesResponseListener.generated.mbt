///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchasesResponseListener>
/// java: com.android.billingclient.api.PurchasesResponseListener
pub struct PurchasesResponseListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for PurchasesResponseListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for PurchasesResponseListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for PurchasesResponseListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/PurchasesResponseListener")
}

///|
pub impl Eq for PurchasesResponseListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for PurchasesResponseListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for PurchasesResponseListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend PurchasesResponseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend PurchasesResponseListener with Eq::{equal, not_equal}

///|
pub extend PurchasesResponseListener with Hash::{hash_combine, hash}

///|
pub extend PurchasesResponseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for PurchasesResponseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PurchasesResponseListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend PurchasesResponseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPurchasesResponseListener {
  fn as_purchases_response_listener(Self) -> PurchasesResponseListener
}

///|
pub impl IsPurchasesResponseListener for PurchasesResponseListener with fn as_purchases_response_listener(
  self,
) {
  self
}

///|
pub extend PurchasesResponseListener with IsPurchasesResponseListener::{
  as_purchases_response_listener,
}

///|
pub impl @JavaLang.IsObject for PurchasesResponseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend PurchasesResponseListener with @JavaLang.IsObject::{as_object}

///|
let m_purchases_response_listener_on_query_purchases_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchasesResponseListener", b"onQueryPurchasesResponse",
  b"(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V", false,
)

///|
/// signature: (Lcom/android/billingclient/api/BillingResult;Ljava/util/List<Lcom/android/billingclient/api/Purchase;>;)V
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchasesResponseListener#onQueryPurchasesResponse(com.android.billingclient.api.BillingResult,%20java.util.List)>
pub fn[T0 : IsBillingResult, T1 : @JavaUtil.IsList] PurchasesResponseListener::on_query_purchases_response(
  self : PurchasesResponseListener,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_purchases_response_listener_on_query_purchases_response.borrow_args(
    2,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_list().as_jobject()
  args.set_obj(1, held1)
  m_purchases_response_listener_on_query_purchases_response.invoke_void(
    self.obj,
    args,
  )
  m_purchases_response_listener_on_query_purchases_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] PurchasesResponseListener::cast(
  obj : T,
) -> PurchasesResponseListener? {
  @JniRuntime.cast(obj.as_jobject())
}
