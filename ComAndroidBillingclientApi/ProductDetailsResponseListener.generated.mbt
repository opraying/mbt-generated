///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetailsResponseListener>
/// java: com.android.billingclient.api.ProductDetailsResponseListener
pub struct ProductDetailsResponseListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProductDetailsResponseListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProductDetailsResponseListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProductDetailsResponseListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProductDetailsResponseListener")
}

///|
pub impl Eq for ProductDetailsResponseListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ProductDetailsResponseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProductDetailsResponseListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProductDetailsResponseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProductDetailsResponseListener with Eq::{equal, not_equal}

///|
pub extend ProductDetailsResponseListener with Hash::{hash_combine, hash}

///|
pub extend ProductDetailsResponseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ProductDetailsResponseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProductDetailsResponseListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProductDetailsResponseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsProductDetailsResponseListener {
  fn as_product_details_response_listener(Self) -> ProductDetailsResponseListener
}

///|
pub impl IsProductDetailsResponseListener for ProductDetailsResponseListener with fn as_product_details_response_listener(
  self,
) {
  self
}

///|
pub extend ProductDetailsResponseListener with IsProductDetailsResponseListener::{
  as_product_details_response_listener,
}

///|
pub impl @JavaLang.IsObject for ProductDetailsResponseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProductDetailsResponseListener with @JavaLang.IsObject::{as_object}

///|
let m_product_details_response_listener_on_product_details_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetailsResponseListener", b"onProductDetailsResponse",
  b"(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V", false,
)

///|
/// signature: (Lcom/android/billingclient/api/BillingResult;Ljava/util/List<Lcom/android/billingclient/api/ProductDetails;>;)V
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetailsResponseListener#onProductDetailsResponse(com.android.billingclient.api.BillingResult,%20java.util.List)>
pub fn[T0 : IsBillingResult, T1 : @JavaUtil.IsList] ProductDetailsResponseListener::on_product_details_response(
  self : ProductDetailsResponseListener,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  let args = m_product_details_response_listener_on_product_details_response.borrow_args(
    2,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_list().as_jobject()
  args.set_obj(1, held1)
  m_product_details_response_listener_on_product_details_response.invoke_void(
    self.obj,
    args,
  )
  m_product_details_response_listener_on_product_details_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ProductDetailsResponseListener::cast(
  obj : T,
) -> ProductDetailsResponseListener? {
  @JniRuntime.cast(obj.as_jobject())
}
