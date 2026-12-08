///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase>
/// java: com.android.billingclient.api.Purchase
pub struct Purchase {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Purchase with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Purchase with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Purchase with fn static_class_name() {
  Some(b"com/android/billingclient/api/Purchase")
}

///|
pub impl Eq for Purchase with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Purchase with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Purchase with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Purchase with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Purchase with Eq::{equal, not_equal}

///|
pub extend Purchase with Hash::{hash_combine, hash}

///|
pub extend Purchase with Show::{output, to_string}

///|
pub impl @debug.Debug for Purchase with fn to_repr(self) {
  @debug.Repr::opaque_("Purchase", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Purchase with @debug.Debug::{to_repr}

///|
pub(open) trait IsPurchase {
  fn as_purchase(Self) -> Purchase
}

///|
pub impl IsPurchase for Purchase with fn as_purchase(self) {
  self
}

///|
pub extend Purchase with IsPurchase::{as_purchase}

///|
pub impl @JavaLang.IsObject for Purchase with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Purchase with @JavaLang.IsObject::{as_object}

///|
let m_purchase_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Purchase::equals(
  self : Purchase,
  o : T?,
) -> Bool {
  let args = m_purchase_equals.borrow_args(1)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_purchase_equals.invoke_bool(self.obj, args)
  m_purchase_equals.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_purchase_get_account_identifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getAccountIdentifiers", b"()Lcom/android/billingclient/api/AccountIdentifiers;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getAccountIdentifiers()>
pub fn Purchase::get_account_identifiers(
  self : Purchase,
) -> AccountIdentifiers? {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_account_identifiers.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(AccountIdentifiers::from_jobject(obj))
  }
}

///|
let m_purchase_get_developer_payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getDeveloperPayload", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getDeveloperPayload()>
pub fn Purchase::get_developer_payload(self : Purchase) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_developer_payload.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_purchase_get_order_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getOrderId", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getOrderId()>
pub fn Purchase::get_order_id(self : Purchase) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_order_id.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_purchase_get_original_json : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getOriginalJson", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getOriginalJson()>
pub fn Purchase::get_original_json(self : Purchase) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_original_json.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_purchase_get_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getPackageName()>
pub fn Purchase::get_package_name(self : Purchase) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_package_name.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_purchase_get_pending_purchase_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getPendingPurchaseUpdate", b"()Lcom/android/billingclient/api/Purchase$PendingPurchaseUpdate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getPendingPurchaseUpdate()>
pub fn Purchase::get_pending_purchase_update(
  self : Purchase,
) -> Purchase_PendingPurchaseUpdate? {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_pending_purchase_update.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(Purchase_PendingPurchaseUpdate::from_jobject(obj))
  }
}

///|
let m_purchase_get_products : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getProducts", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getProducts()>
pub fn Purchase::get_products(
  self : Purchase,
) -> @JavaUtil.List[@JavaLang.JString] {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_products.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_purchase_get_purchase_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getPurchaseState", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getPurchaseState()>
pub fn Purchase::get_purchase_state(self : Purchase) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_purchase_state.invoke_i32(self.obj, args)
  value
}

///|
let m_purchase_get_purchase_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getPurchaseTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getPurchaseTime()>
pub fn Purchase::get_purchase_time(self : Purchase) -> Int64 {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_purchase_time.invoke_i64(self.obj, args)
  value
}

///|
let m_purchase_get_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getPurchaseToken", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getPurchaseToken()>
pub fn Purchase::get_purchase_token(self : Purchase) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_purchase_token.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_purchase_get_quantity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getQuantity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getQuantity()>
pub fn Purchase::get_quantity(self : Purchase) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_quantity.invoke_i32(self.obj, args)
  value
}

///|
let m_purchase_get_signature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getSignature", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getSignature()>
pub fn Purchase::get_signature(self : Purchase) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_signature.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_purchase_get_skus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"getSkus", b"()Ljava/util/ArrayList;",
  false,
)

///|
/// signature: ()Ljava/util/ArrayList<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#getSkus()>
pub fn Purchase::get_skus(
  self : Purchase,
) -> @JavaUtil.ArrayList[@JavaLang.JString] {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_get_skus.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.ArrayList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.ArrayList::from_jobject(obj)
  }
}

///|
let m_purchase_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#hashCode()>
pub fn Purchase::hash_code(self : Purchase) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_hash_code.invoke_i32(self.obj, args)
  value
}

///|
let m_purchase_is_acknowledged : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"isAcknowledged", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#isAcknowledged()>
pub fn Purchase::is_acknowledged(self : Purchase) -> Bool {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_is_acknowledged.invoke_bool(self.obj, args)
  value
}

///|
let m_purchase_is_auto_renewing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"isAutoRenewing", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#isAutoRenewing()>
pub fn Purchase::is_auto_renewing(self : Purchase) -> Bool {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_is_auto_renewing.invoke_bool(self.obj, args)
  value
}

///|
let m_purchase_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#Purchase(java.lang.String,%20java.lang.String)>
pub fn Purchase::new(
  json_purchase_info : String,
  signature : String,
) -> Purchase raise @JniRuntime.JniError {
  let args = m_purchase_new.borrow_args(2)
  let held0 = match @JniRuntime.jstring(json_purchase_info) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let held1 = match @JniRuntime.jstring(signature) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(1, held1)
  let made = m_purchase_new.invoke_new(args)
  m_purchase_new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Purchase::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_purchase_to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/Purchase", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase#toString()>
pub fn Purchase::to_string_(self : Purchase) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_to_string_.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Purchase::cast(obj : T) -> Purchase? {
  @JniRuntime.cast(obj.as_jobject())
}
