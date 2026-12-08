///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ConsumeParams>
/// java: com.android.billingclient.api.ConsumeParams
pub struct ConsumeParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ConsumeParams with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ConsumeParams with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ConsumeParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/ConsumeParams")
}

///|
pub impl Eq for ConsumeParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ConsumeParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ConsumeParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ConsumeParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ConsumeParams with Eq::{equal, not_equal}

///|
pub extend ConsumeParams with Hash::{hash_combine, hash}

///|
pub extend ConsumeParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ConsumeParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConsumeParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ConsumeParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsConsumeParams {
  fn as_consume_params(Self) -> ConsumeParams
}

///|
pub impl IsConsumeParams for ConsumeParams with fn as_consume_params(self) {
  self
}

///|
pub extend ConsumeParams with IsConsumeParams::{as_consume_params}

///|
pub impl @JavaLang.IsObject for ConsumeParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ConsumeParams with @JavaLang.IsObject::{as_object}

///|
let m_consume_params_get_purchase_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ConsumeParams", b"getPurchaseToken", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ConsumeParams#getPurchaseToken()>
pub fn ConsumeParams::get_purchase_token(self : ConsumeParams) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_consume_params_get_purchase_token.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_consume_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ConsumeParams", b"newBuilder", b"()Lcom/android/billingclient/api/ConsumeParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ConsumeParams#newBuilder()>
pub fn ConsumeParams::new_builder() -> ConsumeParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_consume_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ConsumeParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConsumeParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConsumeParams::cast(
  obj : T,
) -> ConsumeParams? {
  @JniRuntime.cast(obj.as_jobject())
}
