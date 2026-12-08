///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchasesUpdatedListener>
/// java: com.android.billingclient.api.PurchasesUpdatedListener
pub struct PurchasesUpdatedListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for PurchasesUpdatedListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for PurchasesUpdatedListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for PurchasesUpdatedListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/PurchasesUpdatedListener")
}

///|
pub impl Eq for PurchasesUpdatedListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for PurchasesUpdatedListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for PurchasesUpdatedListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend PurchasesUpdatedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend PurchasesUpdatedListener with Eq::{equal, not_equal}

///|
pub extend PurchasesUpdatedListener with Hash::{hash_combine, hash}

///|
pub extend PurchasesUpdatedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for PurchasesUpdatedListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PurchasesUpdatedListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend PurchasesUpdatedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPurchasesUpdatedListener {
  fn as_purchases_updated_listener(Self) -> PurchasesUpdatedListener
}

///|
pub impl IsPurchasesUpdatedListener for PurchasesUpdatedListener with fn as_purchases_updated_listener(
  self,
) {
  self
}

///|
pub extend PurchasesUpdatedListener with IsPurchasesUpdatedListener::{
  as_purchases_updated_listener,
}

///|
pub impl @JavaLang.IsObject for PurchasesUpdatedListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend PurchasesUpdatedListener with @JavaLang.IsObject::{as_object}

///|
let m_purchases_updated_listener_on_purchases_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchasesUpdatedListener", b"onPurchasesUpdated",
  b"(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V", false,
)

///|
/// signature: (Lcom/android/billingclient/api/BillingResult;Ljava/util/List<Lcom/android/billingclient/api/Purchase;>;)V
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchasesUpdatedListener#onPurchasesUpdated(com.android.billingclient.api.BillingResult,%20java.util.List)>
pub fn[T0 : IsBillingResult, T1 : @JavaUtil.IsList] PurchasesUpdatedListener::on_purchases_updated(
  self : PurchasesUpdatedListener,
  arg0 : T0,
  arg1 : T1?,
) -> Unit {
  let args = m_purchases_updated_listener_on_purchases_updated.borrow_args(2)
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_purchases_updated_listener_on_purchases_updated.invoke_void(self.obj, args)
  m_purchases_updated_listener_on_purchases_updated.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] PurchasesUpdatedListener::cast(
  obj : T,
) -> PurchasesUpdatedListener? {
  @JniRuntime.cast(obj.as_jobject())
}
