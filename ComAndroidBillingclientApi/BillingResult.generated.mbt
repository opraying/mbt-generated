///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult>
/// java: com.android.billingclient.api.BillingResult
pub struct BillingResult {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingResult with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingResult with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingResult with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingResult")
}

///|
pub impl Eq for BillingResult with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingResult with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingResult with Eq::{equal, not_equal}

///|
pub extend BillingResult with Hash::{hash_combine, hash}

///|
pub extend BillingResult with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingResult",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingResult {
  fn as_billing_result(Self) -> BillingResult
}

///|
pub impl IsBillingResult for BillingResult with fn as_billing_result(self) {
  self
}

///|
pub extend BillingResult with IsBillingResult::{as_billing_result}

///|
pub impl @JavaLang.IsObject for BillingResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingResult with @JavaLang.IsObject::{as_object}

///|
let m_billing_result_get_debug_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingResult", b"getDebugMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult#getDebugMessage()>
pub fn BillingResult::get_debug_message(self : BillingResult) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_result_get_debug_message.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_billing_result_get_response_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingResult", b"getResponseCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult#getResponseCode()>
pub fn BillingResult::get_response_code(self : BillingResult) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_result_get_response_code.invoke_i32(self.obj, args)
  value
}

///|
let m_billing_result_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingResult", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult#BillingResult()>
pub fn BillingResult::new() -> BillingResult {
  let args = @JniRuntime.Args::make(0)
  let made = m_billing_result_new.invoke_new(args)
  match made {
    Some(obj) => BillingResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BillingResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_billing_result_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingResult", b"newBuilder", b"()Lcom/android/billingclient/api/BillingResult$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult#newBuilder()>
pub fn BillingResult::new_builder() -> BillingResult_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_result_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult_Builder::from_jobject(obj)
  }
}

///|
let m_billing_result_to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingResult", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult#toString()>
pub fn BillingResult::to_string_(self : BillingResult) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_result_to_string_.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingResult::cast(
  obj : T,
) -> BillingResult? {
  @JniRuntime.cast(obj.as_jobject())
}
