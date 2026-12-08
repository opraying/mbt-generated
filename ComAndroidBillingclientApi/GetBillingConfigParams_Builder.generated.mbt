///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/GetBillingConfigParams.Builder>
/// java: com.android.billingclient.api.GetBillingConfigParams$Builder
pub struct GetBillingConfigParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for GetBillingConfigParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for GetBillingConfigParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for GetBillingConfigParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/GetBillingConfigParams$Builder")
}

///|
pub impl Eq for GetBillingConfigParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for GetBillingConfigParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for GetBillingConfigParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend GetBillingConfigParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend GetBillingConfigParams_Builder with Eq::{equal, not_equal}

///|
pub extend GetBillingConfigParams_Builder with Hash::{hash_combine, hash}

///|
pub extend GetBillingConfigParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for GetBillingConfigParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GetBillingConfigParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend GetBillingConfigParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGetBillingConfigParams_Builder {
  fn as_get_billing_config_params_builder(Self) -> GetBillingConfigParams_Builder
}

///|
pub impl IsGetBillingConfigParams_Builder for GetBillingConfigParams_Builder with fn as_get_billing_config_params_builder(
  self,
) {
  self
}

///|
pub extend GetBillingConfigParams_Builder with IsGetBillingConfigParams_Builder::{
  as_get_billing_config_params_builder,
}

///|
pub impl @JavaLang.IsObject for GetBillingConfigParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend GetBillingConfigParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_get_billing_config_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/GetBillingConfigParams$Builder", b"build", b"()Lcom/android/billingclient/api/GetBillingConfigParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/GetBillingConfigParams.Builder#build()>
pub fn GetBillingConfigParams_Builder::build(
  self : GetBillingConfigParams_Builder,
) -> GetBillingConfigParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_get_billing_config_params_builder_build.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GetBillingConfigParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GetBillingConfigParams::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GetBillingConfigParams_Builder::cast(
  obj : T,
) -> GetBillingConfigParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
