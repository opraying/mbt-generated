///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult.Builder>
/// java: com.android.billingclient.api.BillingResult$Builder
pub struct BillingResult_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingResult_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingResult_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingResult_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingResult$Builder")
}

///|
pub impl Eq for BillingResult_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingResult_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingResult_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingResult_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingResult_Builder with Eq::{equal, not_equal}

///|
pub extend BillingResult_Builder with Hash::{hash_combine, hash}

///|
pub extend BillingResult_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingResult_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingResult_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingResult_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingResult_Builder {
  fn as_billing_result_builder(Self) -> BillingResult_Builder
}

///|
pub impl IsBillingResult_Builder for BillingResult_Builder with fn as_billing_result_builder(
  self,
) {
  self
}

///|
pub extend BillingResult_Builder with IsBillingResult_Builder::{
  as_billing_result_builder,
}

///|
pub impl @JavaLang.IsObject for BillingResult_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingResult_Builder with @JavaLang.IsObject::{as_object}

///|
let m_billing_result_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingResult$Builder", b"build", b"()Lcom/android/billingclient/api/BillingResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult.Builder#build()>
pub fn BillingResult_Builder::build(
  self : BillingResult_Builder,
) -> BillingResult {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_result_builder_build.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult::from_jobject(obj)
  }
}

///|
let m_billing_result_builder_set_debug_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingResult$Builder", b"setDebugMessage", b"(Ljava/lang/String;)Lcom/android/billingclient/api/BillingResult$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult.Builder#setDebugMessage(java.lang.String)>
pub fn BillingResult_Builder::set_debug_message(
  self : BillingResult_Builder,
  debug_message : String,
) -> BillingResult_Builder {
  let args = m_billing_result_builder_set_debug_message.borrow_args(1)
  let held0 = match @JniRuntime.jstring(debug_message) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_billing_result_builder_set_debug_message.invoke_obj(
    self.obj,
    args,
  )
  m_billing_result_builder_set_debug_message.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult_Builder::from_jobject(obj)
  }
}

///|
let m_billing_result_builder_set_response_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingResult$Builder", b"setResponseCode", b"(I)Lcom/android/billingclient/api/BillingResult$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingResult.Builder#setResponseCode(int)>
pub fn BillingResult_Builder::set_response_code(
  self : BillingResult_Builder,
  response_code : Int32,
) -> BillingResult_Builder {
  let args = m_billing_result_builder_set_response_code.borrow_args(1)
  args.set_i32(0, response_code)
  let value = m_billing_result_builder_set_response_code.invoke_obj(
    self.obj,
    args,
  )
  m_billing_result_builder_set_response_code.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingResult_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingResult_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingResult_Builder::cast(
  obj : T,
) -> BillingResult_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
