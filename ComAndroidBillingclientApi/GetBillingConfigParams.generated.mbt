///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/GetBillingConfigParams>
/// java: com.android.billingclient.api.GetBillingConfigParams
pub struct GetBillingConfigParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for GetBillingConfigParams with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for GetBillingConfigParams with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for GetBillingConfigParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/GetBillingConfigParams")
}

///|
pub impl Eq for GetBillingConfigParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for GetBillingConfigParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for GetBillingConfigParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend GetBillingConfigParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend GetBillingConfigParams with Eq::{equal, not_equal}

///|
pub extend GetBillingConfigParams with Hash::{hash_combine, hash}

///|
pub extend GetBillingConfigParams with Show::{output, to_string}

///|
pub impl @debug.Debug for GetBillingConfigParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GetBillingConfigParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend GetBillingConfigParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsGetBillingConfigParams {
  fn as_get_billing_config_params(Self) -> GetBillingConfigParams
}

///|
pub impl IsGetBillingConfigParams for GetBillingConfigParams with fn as_get_billing_config_params(
  self,
) {
  self
}

///|
pub extend GetBillingConfigParams with IsGetBillingConfigParams::{
  as_get_billing_config_params,
}

///|
pub impl @JavaLang.IsObject for GetBillingConfigParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend GetBillingConfigParams with @JavaLang.IsObject::{as_object}

///|
let m_get_billing_config_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/GetBillingConfigParams", b"newBuilder", b"()Lcom/android/billingclient/api/GetBillingConfigParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/GetBillingConfigParams#newBuilder()>
pub fn GetBillingConfigParams::new_builder() -> GetBillingConfigParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_get_billing_config_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      GetBillingConfigParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GetBillingConfigParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GetBillingConfigParams::cast(
  obj : T,
) -> GetBillingConfigParams? {
  @JniRuntime.cast(obj.as_jobject())
}
