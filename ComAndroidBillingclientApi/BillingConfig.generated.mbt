///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingConfig>
/// java: com.android.billingclient.api.BillingConfig
pub struct BillingConfig {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingConfig with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingConfig with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingConfig with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingConfig")
}

///|
pub impl Eq for BillingConfig with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingConfig with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingConfig with Eq::{equal, not_equal}

///|
pub extend BillingConfig with Hash::{hash_combine, hash}

///|
pub extend BillingConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingConfig",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingConfig {
  fn as_billing_config(Self) -> BillingConfig
}

///|
pub impl IsBillingConfig for BillingConfig with fn as_billing_config(self) {
  self
}

///|
pub extend BillingConfig with IsBillingConfig::{as_billing_config}

///|
pub impl @JavaLang.IsObject for BillingConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingConfig with @JavaLang.IsObject::{as_object}

///|
let m_billing_config_get_country_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingConfig", b"getCountryCode", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingConfig#getCountryCode()>
pub fn BillingConfig::get_country_code(self : BillingConfig) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_config_get_country_code.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingConfig::cast(
  obj : T,
) -> BillingConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
