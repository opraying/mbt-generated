///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchasesParams>
/// java: com.android.billingclient.api.QueryPurchasesParams
pub struct QueryPurchasesParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchasesParams with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchasesParams with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchasesParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/QueryPurchasesParams")
}

///|
pub impl Eq for QueryPurchasesParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for QueryPurchasesParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for QueryPurchasesParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend QueryPurchasesParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend QueryPurchasesParams with Eq::{equal, not_equal}

///|
pub extend QueryPurchasesParams with Hash::{hash_combine, hash}

///|
pub extend QueryPurchasesParams with Show::{output, to_string}

///|
pub impl @debug.Debug for QueryPurchasesParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "QueryPurchasesParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend QueryPurchasesParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsQueryPurchasesParams {
  fn as_query_purchases_params(Self) -> QueryPurchasesParams
}

///|
pub impl IsQueryPurchasesParams for QueryPurchasesParams with fn as_query_purchases_params(
  self,
) {
  self
}

///|
pub extend QueryPurchasesParams with IsQueryPurchasesParams::{
  as_query_purchases_params,
}

///|
pub impl @JavaLang.IsObject for QueryPurchasesParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend QueryPurchasesParams with @JavaLang.IsObject::{as_object}

///|
let m_query_purchases_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryPurchasesParams", b"newBuilder", b"()Lcom/android/billingclient/api/QueryPurchasesParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchasesParams#newBuilder()>
pub fn QueryPurchasesParams::new_builder() -> QueryPurchasesParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_purchases_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryPurchasesParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => QueryPurchasesParams_Builder::from_jobject(obj)
  }
}

///|
let m_query_purchases_params_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryPurchasesParams", b"zza", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchasesParams#zza()>
pub fn QueryPurchasesParams::zza(self : QueryPurchasesParams) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_purchases_params_zza.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] QueryPurchasesParams::cast(
  obj : T,
) -> QueryPurchasesParams? {
  @JniRuntime.cast(obj.as_jobject())
}
