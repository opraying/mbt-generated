///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchaseHistoryParams>
/// java: com.android.billingclient.api.QueryPurchaseHistoryParams
pub struct QueryPurchaseHistoryParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchaseHistoryParams with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchaseHistoryParams with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchaseHistoryParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/QueryPurchaseHistoryParams")
}

///|
pub impl Eq for QueryPurchaseHistoryParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for QueryPurchaseHistoryParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for QueryPurchaseHistoryParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend QueryPurchaseHistoryParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend QueryPurchaseHistoryParams with Eq::{equal, not_equal}

///|
pub extend QueryPurchaseHistoryParams with Hash::{hash_combine, hash}

///|
pub extend QueryPurchaseHistoryParams with Show::{output, to_string}

///|
pub impl @debug.Debug for QueryPurchaseHistoryParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "QueryPurchaseHistoryParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend QueryPurchaseHistoryParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsQueryPurchaseHistoryParams {
  fn as_query_purchase_history_params(Self) -> QueryPurchaseHistoryParams
}

///|
pub impl IsQueryPurchaseHistoryParams for QueryPurchaseHistoryParams with fn as_query_purchase_history_params(
  self,
) {
  self
}

///|
pub extend QueryPurchaseHistoryParams with IsQueryPurchaseHistoryParams::{
  as_query_purchase_history_params,
}

///|
pub impl @JavaLang.IsObject for QueryPurchaseHistoryParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend QueryPurchaseHistoryParams with @JavaLang.IsObject::{as_object}

///|
let m_query_purchase_history_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryPurchaseHistoryParams", b"newBuilder", b"()Lcom/android/billingclient/api/QueryPurchaseHistoryParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchaseHistoryParams#newBuilder()>
pub fn QueryPurchaseHistoryParams::new_builder() -> QueryPurchaseHistoryParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_purchase_history_params_new_builder.invoke_static_obj(
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryPurchaseHistoryParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => QueryPurchaseHistoryParams_Builder::from_jobject(obj)
  }
}

///|
let m_query_purchase_history_params_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryPurchaseHistoryParams", b"zza", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchaseHistoryParams#zza()>
pub fn QueryPurchaseHistoryParams::zza(
  self : QueryPurchaseHistoryParams,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_purchase_history_params_zza.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] QueryPurchaseHistoryParams::cast(
  obj : T,
) -> QueryPurchaseHistoryParams? {
  @JniRuntime.cast(obj.as_jobject())
}
