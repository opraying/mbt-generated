///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsResponseListener>
/// java: com.android.billingclient.api.SkuDetailsResponseListener
pub struct SkuDetailsResponseListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsResponseListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsResponseListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsResponseListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/SkuDetailsResponseListener")
}

///|
pub impl Eq for SkuDetailsResponseListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for SkuDetailsResponseListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for SkuDetailsResponseListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend SkuDetailsResponseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend SkuDetailsResponseListener with Eq::{equal, not_equal}

///|
pub extend SkuDetailsResponseListener with Hash::{hash_combine, hash}

///|
pub extend SkuDetailsResponseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SkuDetailsResponseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SkuDetailsResponseListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend SkuDetailsResponseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSkuDetailsResponseListener {
  fn as_sku_details_response_listener(Self) -> SkuDetailsResponseListener
}

///|
pub impl IsSkuDetailsResponseListener for SkuDetailsResponseListener with fn as_sku_details_response_listener(
  self,
) {
  self
}

///|
pub extend SkuDetailsResponseListener with IsSkuDetailsResponseListener::{
  as_sku_details_response_listener,
}

///|
pub impl @JavaLang.IsObject for SkuDetailsResponseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend SkuDetailsResponseListener with @JavaLang.IsObject::{as_object}

///|
let m_sku_details_response_listener_on_sku_details_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetailsResponseListener", b"onSkuDetailsResponse",
  b"(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V", false,
)

///|
/// signature: (Lcom/android/billingclient/api/BillingResult;Ljava/util/List<Lcom/android/billingclient/api/SkuDetails;>;)V
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsResponseListener#onSkuDetailsResponse(com.android.billingclient.api.BillingResult,%20java.util.List)>
pub fn[T0 : IsBillingResult, T1 : @JavaUtil.IsList] SkuDetailsResponseListener::on_sku_details_response(
  self : SkuDetailsResponseListener,
  arg0 : T0,
  arg1 : T1?,
) -> Unit {
  let args = m_sku_details_response_listener_on_sku_details_response.borrow_args(
    2,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_sku_details_response_listener_on_sku_details_response.invoke_void(
    self.obj,
    args,
  )
  m_sku_details_response_listener_on_sku_details_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] SkuDetailsResponseListener::cast(
  obj : T,
) -> SkuDetailsResponseListener? {
  @JniRuntime.cast(obj.as_jobject())
}
