///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord>
/// java: com.android.billingclient.api.PurchaseHistoryRecord
pub struct PurchaseHistoryRecord {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for PurchaseHistoryRecord with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for PurchaseHistoryRecord with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for PurchaseHistoryRecord with fn static_class_name() {
  Some(b"com/android/billingclient/api/PurchaseHistoryRecord")
}

///|
pub impl Eq for PurchaseHistoryRecord with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for PurchaseHistoryRecord with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for PurchaseHistoryRecord with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend PurchaseHistoryRecord with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend PurchaseHistoryRecord with Eq::{equal, not_equal}

///|
pub extend PurchaseHistoryRecord with Hash::{hash_combine, hash}

///|
pub extend PurchaseHistoryRecord with Show::{output, to_string}

///|
pub impl @debug.Debug for PurchaseHistoryRecord with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PurchaseHistoryRecord",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend PurchaseHistoryRecord with @debug.Debug::{to_repr}

///|
pub(open) trait IsPurchaseHistoryRecord {
  fn as_purchase_history_record(Self) -> PurchaseHistoryRecord
}

///|
pub impl IsPurchaseHistoryRecord for PurchaseHistoryRecord with fn as_purchase_history_record(
  self,
) {
  self
}

///|
pub extend PurchaseHistoryRecord with IsPurchaseHistoryRecord::{
  as_purchase_history_record,
}

///|
pub impl @JavaLang.IsObject for PurchaseHistoryRecord with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend PurchaseHistoryRecord with @JavaLang.IsObject::{as_object}

///|
let m_purchase_history_record_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PurchaseHistoryRecord::equals(
  self : PurchaseHistoryRecord,
  o : T?,
) -> Bool {
  let args = m_purchase_history_record_equals.borrow_args(1)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_purchase_history_record_equals.invoke_bool(self.obj, args)
  m_purchase_history_record_equals.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_purchase_history_record_get_developer_payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"getDeveloperPayload",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#getDeveloperPayload()>
pub fn PurchaseHistoryRecord::get_developer_payload(
  self : PurchaseHistoryRecord,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_get_developer_payload.invoke_obj(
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
let m_purchase_history_record_get_original_json : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"getOriginalJson", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#getOriginalJson()>
pub fn PurchaseHistoryRecord::get_original_json(
  self : PurchaseHistoryRecord,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_get_original_json.invoke_obj(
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
let m_purchase_history_record_get_products : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"getProducts", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#getProducts()>
pub fn PurchaseHistoryRecord::get_products(
  self : PurchaseHistoryRecord,
) -> @JavaUtil.List[@JavaLang.JString] {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_get_products.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_purchase_history_record_get_purchase_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"getPurchaseTime", b"()J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#getPurchaseTime()>
pub fn PurchaseHistoryRecord::get_purchase_time(
  self : PurchaseHistoryRecord,
) -> Int64 {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_get_purchase_time.invoke_i64(
    self.obj,
    args,
  )
  value
}

///|
let m_purchase_history_record_get_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"getPurchaseToken", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#getPurchaseToken()>
pub fn PurchaseHistoryRecord::get_purchase_token(
  self : PurchaseHistoryRecord,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_get_purchase_token.invoke_obj(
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
let m_purchase_history_record_get_quantity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"getQuantity", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#getQuantity()>
pub fn PurchaseHistoryRecord::get_quantity(
  self : PurchaseHistoryRecord,
) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_get_quantity.invoke_i32(self.obj, args)
  value
}

///|
let m_purchase_history_record_get_signature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"getSignature", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#getSignature()>
pub fn PurchaseHistoryRecord::get_signature(
  self : PurchaseHistoryRecord,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_get_signature.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_purchase_history_record_get_skus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"getSkus", b"()Ljava/util/ArrayList;",
  false,
)

///|
/// signature: ()Ljava/util/ArrayList<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#getSkus()>
pub fn PurchaseHistoryRecord::get_skus(
  self : PurchaseHistoryRecord,
) -> @JavaUtil.ArrayList[@JavaLang.JString] {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_get_skus.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.ArrayList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.ArrayList::from_jobject(obj)
  }
}

///|
let m_purchase_history_record_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#hashCode()>
pub fn PurchaseHistoryRecord::hash_code(self : PurchaseHistoryRecord) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_hash_code.invoke_i32(self.obj, args)
  value
}

///|
let m_purchase_history_record_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#PurchaseHistoryRecord(java.lang.String,%20java.lang.String)>
pub fn PurchaseHistoryRecord::new(
  json_purchase_info : String,
  signature : String,
) -> PurchaseHistoryRecord raise @JniRuntime.JniError {
  let args = m_purchase_history_record_new.borrow_args(2)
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
  let made = m_purchase_history_record_new.invoke_new(args)
  m_purchase_history_record_new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PurchaseHistoryRecord::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_purchase_history_record_to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PurchaseHistoryRecord", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PurchaseHistoryRecord#toString()>
pub fn PurchaseHistoryRecord::to_string_(
  self : PurchaseHistoryRecord,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_purchase_history_record_to_string_.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PurchaseHistoryRecord::cast(
  obj : T,
) -> PurchaseHistoryRecord? {
  @JniRuntime.cast(obj.as_jobject())
}
