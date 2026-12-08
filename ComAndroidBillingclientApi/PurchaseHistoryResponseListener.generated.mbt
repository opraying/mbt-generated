///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryResponseListener>
/// java: com.android.billingclient.api.PurchaseHistoryResponseListener
pub struct PurchaseHistoryResponseListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for PurchaseHistoryResponseListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for PurchaseHistoryResponseListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for PurchaseHistoryResponseListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/PurchaseHistoryResponseListener")
}

///|
pub impl Eq for PurchaseHistoryResponseListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for PurchaseHistoryResponseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for PurchaseHistoryResponseListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend PurchaseHistoryResponseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend PurchaseHistoryResponseListener with Eq::{equal, not_equal}

///|
pub extend PurchaseHistoryResponseListener with Hash::{hash_combine, hash}

///|
pub extend PurchaseHistoryResponseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for PurchaseHistoryResponseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PurchaseHistoryResponseListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend PurchaseHistoryResponseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPurchaseHistoryResponseListener {
  fn as_purchase_history_response_listener(Self) -> PurchaseHistoryResponseListener
}

///|
pub impl IsPurchaseHistoryResponseListener for PurchaseHistoryResponseListener with fn as_purchase_history_response_listener(
  self,
) {
  self
}

///|
pub extend PurchaseHistoryResponseListener with IsPurchaseHistoryResponseListener::{
  as_purchase_history_response_listener,
}

///|
pub impl @JavaLang.IsObject for PurchaseHistoryResponseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend PurchaseHistoryResponseListener with @JavaLang.IsObject::{as_object}

///|
let m_purchase_history_response_listener_on_purchase_history_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryResponseListener", b"onPurchaseHistoryResponse",
  b"(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V", false,
)

///|
/// signature: (Lcom/android/billingclient/api/BillingResult;Ljava/util/List<Lcom/android/billingclient/api/PurchaseHistoryRecord;>;)V
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryResponseListener#onPurchaseHistoryResponse(com.android.billingclient.api.BillingResult,%20java.util.List)>
pub fn[T0 : IsBillingResult, T1 : @JavaUtil.IsList] PurchaseHistoryResponseListener::on_purchase_history_response(
  self : PurchaseHistoryResponseListener,
  arg0 : T0,
  arg1 : T1?,
) -> Unit {
  let args = m_purchase_history_response_listener_on_purchase_history_response.borrow_args(
    2,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_purchase_history_response_listener_on_purchase_history_response.invoke_void(
    self.obj,
    args,
  )
  m_purchase_history_response_listener_on_purchase_history_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] PurchaseHistoryResponseListener::cast(
  obj : T,
) -> PurchaseHistoryResponseListener? {
  @JniRuntime.cast(obj.as_jobject())
}
