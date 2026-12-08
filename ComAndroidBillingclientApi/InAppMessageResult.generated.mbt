///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResult>
/// java: com.android.billingclient.api.InAppMessageResult
pub struct InAppMessageResult {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResult with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResult with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResult with fn static_class_name() {
  Some(b"com/android/billingclient/api/InAppMessageResult")
}

///|
pub impl Eq for InAppMessageResult with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for InAppMessageResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for InAppMessageResult with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend InAppMessageResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend InAppMessageResult with Eq::{equal, not_equal}

///|
pub extend InAppMessageResult with Hash::{hash_combine, hash}

///|
pub extend InAppMessageResult with Show::{output, to_string}

///|
pub impl @debug.Debug for InAppMessageResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InAppMessageResult",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend InAppMessageResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsInAppMessageResult {
  fn as_in_app_message_result(Self) -> InAppMessageResult
}

///|
pub impl IsInAppMessageResult for InAppMessageResult with fn as_in_app_message_result(
  self,
) {
  self
}

///|
pub extend InAppMessageResult with IsInAppMessageResult::{
  as_in_app_message_result,
}

///|
pub impl @JavaLang.IsObject for InAppMessageResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend InAppMessageResult with @JavaLang.IsObject::{as_object}

///|
let m_in_app_message_result_get_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageResult", b"getPurchaseToken", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResult#getPurchaseToken()>
pub fn InAppMessageResult::get_purchase_token(
  self : InAppMessageResult,
) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_in_app_message_result_get_purchase_token.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_in_app_message_result_get_response_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageResult", b"getResponseCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResult#getResponseCode()>
pub fn InAppMessageResult::get_response_code(
  self : InAppMessageResult,
) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_in_app_message_result_get_response_code.invoke_i32(
    self.obj,
    args,
  )
  value
}

///|
let m_in_app_message_result_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageResult", b"<init>", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResult#InAppMessageResult(int,%20java.lang.String)>
pub fn InAppMessageResult::new(
  arg0 : Int32,
  arg1 : String?,
) -> InAppMessageResult {
  let args = m_in_app_message_result_new.borrow_args(2)
  args.set_i32(0, arg0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  args.set_obj(1, held1)
  let made = m_in_app_message_result_new.invoke_new(args)
  m_in_app_message_result_new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InAppMessageResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InAppMessageResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InAppMessageResult::cast(
  obj : T,
) -> InAppMessageResult? {
  @JniRuntime.cast(obj.as_jobject())
}
