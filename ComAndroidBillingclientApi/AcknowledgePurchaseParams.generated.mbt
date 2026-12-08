///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AcknowledgePurchaseParams>
/// java: com.android.billingclient.api.AcknowledgePurchaseParams
pub struct AcknowledgePurchaseParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseParams with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseParams with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for AcknowledgePurchaseParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/AcknowledgePurchaseParams")
}

///|
pub impl Eq for AcknowledgePurchaseParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for AcknowledgePurchaseParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for AcknowledgePurchaseParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend AcknowledgePurchaseParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend AcknowledgePurchaseParams with Eq::{equal, not_equal}

///|
pub extend AcknowledgePurchaseParams with Hash::{hash_combine, hash}

///|
pub extend AcknowledgePurchaseParams with Show::{output, to_string}

///|
pub impl @debug.Debug for AcknowledgePurchaseParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AcknowledgePurchaseParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend AcknowledgePurchaseParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsAcknowledgePurchaseParams {
  fn as_acknowledge_purchase_params(Self) -> AcknowledgePurchaseParams
}

///|
pub impl IsAcknowledgePurchaseParams for AcknowledgePurchaseParams with fn as_acknowledge_purchase_params(
  self,
) {
  self
}

///|
pub extend AcknowledgePurchaseParams with IsAcknowledgePurchaseParams::{
  as_acknowledge_purchase_params,
}

///|
pub impl @JavaLang.IsObject for AcknowledgePurchaseParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend AcknowledgePurchaseParams with @JavaLang.IsObject::{as_object}

///|
let m_acknowledge_purchase_params_get_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AcknowledgePurchaseParams", b"getPurchaseToken",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AcknowledgePurchaseParams#getPurchaseToken()>
pub fn AcknowledgePurchaseParams::get_purchase_token(
  self : AcknowledgePurchaseParams,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_acknowledge_purchase_params_get_purchase_token.invoke_obj(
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
let m_acknowledge_purchase_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AcknowledgePurchaseParams", b"newBuilder", b"()Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AcknowledgePurchaseParams#newBuilder()>
pub fn AcknowledgePurchaseParams::new_builder() -> AcknowledgePurchaseParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_acknowledge_purchase_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      AcknowledgePurchaseParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AcknowledgePurchaseParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AcknowledgePurchaseParams::cast(
  obj : T,
) -> AcknowledgePurchaseParams? {
  @JniRuntime.cast(obj.as_jobject())
}
