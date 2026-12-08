///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase.PendingPurchaseUpdate>
/// java: com.android.billingclient.api.Purchase$PendingPurchaseUpdate
pub struct Purchase_PendingPurchaseUpdate {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Purchase_PendingPurchaseUpdate with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Purchase_PendingPurchaseUpdate with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Purchase_PendingPurchaseUpdate with fn static_class_name() {
  Some(b"com/android/billingclient/api/Purchase$PendingPurchaseUpdate")
}

///|
pub impl Eq for Purchase_PendingPurchaseUpdate with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Purchase_PendingPurchaseUpdate with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Purchase_PendingPurchaseUpdate with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Purchase_PendingPurchaseUpdate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Purchase_PendingPurchaseUpdate with Eq::{equal, not_equal}

///|
pub extend Purchase_PendingPurchaseUpdate with Hash::{hash_combine, hash}

///|
pub extend Purchase_PendingPurchaseUpdate with Show::{output, to_string}

///|
pub impl @debug.Debug for Purchase_PendingPurchaseUpdate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Purchase_PendingPurchaseUpdate",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend Purchase_PendingPurchaseUpdate with @debug.Debug::{to_repr}

///|
pub(open) trait IsPurchase_PendingPurchaseUpdate {
  fn as_purchase_pending_purchase_update(Self) -> Purchase_PendingPurchaseUpdate
}

///|
pub impl IsPurchase_PendingPurchaseUpdate for Purchase_PendingPurchaseUpdate with fn as_purchase_pending_purchase_update(
  self,
) {
  self
}

///|
pub extend Purchase_PendingPurchaseUpdate with IsPurchase_PendingPurchaseUpdate::{
  as_purchase_pending_purchase_update,
}

///|
pub impl @JavaLang.IsObject for Purchase_PendingPurchaseUpdate with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Purchase_PendingPurchaseUpdate with @JavaLang.IsObject::{as_object}

///|
let m_purchase_pending_purchase_update_get_products : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase$PendingPurchaseUpdate", b"getProducts",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase.PendingPurchaseUpdate#getProducts()>
pub fn Purchase_PendingPurchaseUpdate::get_products(
  self : Purchase_PendingPurchaseUpdate,
) -> @JavaUtil.List[@JavaLang.JString] {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_pending_purchase_update_get_products.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_purchase_pending_purchase_update_get_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase$PendingPurchaseUpdate", b"getPurchaseToken",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase.PendingPurchaseUpdate#getPurchaseToken()>
pub fn Purchase_PendingPurchaseUpdate::get_purchase_token(
  self : Purchase_PendingPurchaseUpdate,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_pending_purchase_update_get_purchase_token.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Purchase_PendingPurchaseUpdate::cast(
  obj : T,
) -> Purchase_PendingPurchaseUpdate? {
  @JniRuntime.cast(obj.as_jobject())
}
