///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams>
/// java: com.android.billingclient.api.QueryProductDetailsParams
pub struct QueryProductDetailsParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/QueryProductDetailsParams")
}

///|
pub impl Eq for QueryProductDetailsParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for QueryProductDetailsParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for QueryProductDetailsParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend QueryProductDetailsParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend QueryProductDetailsParams with Eq::{equal, not_equal}

///|
pub extend QueryProductDetailsParams with Hash::{hash_combine, hash}

///|
pub extend QueryProductDetailsParams with Show::{output, to_string}

///|
pub impl @debug.Debug for QueryProductDetailsParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "QueryProductDetailsParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend QueryProductDetailsParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsQueryProductDetailsParams {
  fn as_query_product_details_params(Self) -> QueryProductDetailsParams
}

///|
pub impl IsQueryProductDetailsParams for QueryProductDetailsParams with fn as_query_product_details_params(
  self,
) {
  self
}

///|
pub extend QueryProductDetailsParams with IsQueryProductDetailsParams::{
  as_query_product_details_params,
}

///|
pub impl @JavaLang.IsObject for QueryProductDetailsParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend QueryProductDetailsParams with @JavaLang.IsObject::{as_object}

///|
let m_query_product_details_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams", b"newBuilder", b"()Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams#newBuilder()>
pub fn QueryProductDetailsParams::new_builder() -> QueryProductDetailsParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_product_details_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryProductDetailsParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => QueryProductDetailsParams_Builder::from_jobject(obj)
  }
}

///|
let m_query_product_details_params_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams", b"zza", b"()Lcom/google/android/gms/internal/play_billing/zzco;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams#zza()>
pub fn QueryProductDetailsParams::zza(
  self : QueryProductDetailsParams,
) -> @ComGoogleAndroidGmsInternalPlay_billing.Zzco? {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_product_details_params_zza.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) =>
      Some(@ComGoogleAndroidGmsInternalPlay_billing.Zzco::from_jobject(obj))
  }
}

///|
let m_query_product_details_params_zzb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams", b"zzb", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams#zzb()>
pub fn QueryProductDetailsParams::zzb(
  self : QueryProductDetailsParams,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_product_details_params_zzb.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] QueryProductDetailsParams::cast(
  obj : T,
) -> QueryProductDetailsParams? {
  @JniRuntime.cast(obj.as_jobject())
}
