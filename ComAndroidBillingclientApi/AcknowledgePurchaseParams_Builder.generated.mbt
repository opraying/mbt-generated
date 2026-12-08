///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AcknowledgePurchaseParams.Builder>
/// java: com.android.billingclient.api.AcknowledgePurchaseParams$Builder
pub struct AcknowledgePurchaseParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/AcknowledgePurchaseParams$Builder")
}

///|
pub impl Eq for AcknowledgePurchaseParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for AcknowledgePurchaseParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for AcknowledgePurchaseParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend AcknowledgePurchaseParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend AcknowledgePurchaseParams_Builder with Eq::{equal, not_equal}

///|
pub extend AcknowledgePurchaseParams_Builder with Hash::{hash_combine, hash}

///|
pub extend AcknowledgePurchaseParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AcknowledgePurchaseParams_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AcknowledgePurchaseParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend AcknowledgePurchaseParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAcknowledgePurchaseParams_Builder {
  fn as_acknowledge_purchase_params_builder(Self) -> AcknowledgePurchaseParams_Builder
}

///|
pub impl IsAcknowledgePurchaseParams_Builder for AcknowledgePurchaseParams_Builder with fn as_acknowledge_purchase_params_builder(
  self,
) {
  self
}

///|
pub extend AcknowledgePurchaseParams_Builder with IsAcknowledgePurchaseParams_Builder::{
  as_acknowledge_purchase_params_builder,
}

///|
pub impl @JavaLang.IsObject for AcknowledgePurchaseParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend AcknowledgePurchaseParams_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_acknowledge_purchase_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AcknowledgePurchaseParams$Builder", b"build", b"()Lcom/android/billingclient/api/AcknowledgePurchaseParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AcknowledgePurchaseParams.Builder#build()>
pub fn AcknowledgePurchaseParams_Builder::build(
  self : AcknowledgePurchaseParams_Builder,
) -> AcknowledgePurchaseParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_acknowledge_purchase_params_builder_build.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AcknowledgePurchaseParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AcknowledgePurchaseParams::from_jobject(obj)
  }
}

///|
let m_acknowledge_purchase_params_builder_set_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AcknowledgePurchaseParams$Builder", b"setPurchaseToken",
  b"(Ljava/lang/String;)Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AcknowledgePurchaseParams.Builder#setPurchaseToken(java.lang.String)>
pub fn AcknowledgePurchaseParams_Builder::set_purchase_token(
  self : AcknowledgePurchaseParams_Builder,
  purchase_token : String,
) -> AcknowledgePurchaseParams_Builder {
  let args = m_acknowledge_purchase_params_builder_set_purchase_token.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(purchase_token) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_acknowledge_purchase_params_builder_set_purchase_token.invoke_obj(
    self.obj,
    args,
  )
  m_acknowledge_purchase_params_builder_set_purchase_token.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AcknowledgePurchaseParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AcknowledgePurchaseParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AcknowledgePurchaseParams_Builder::cast(
  obj : T,
) -> AcknowledgePurchaseParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
