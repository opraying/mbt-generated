///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchaseHistoryParams.Builder>
/// java: com.android.billingclient.api.QueryPurchaseHistoryParams$Builder
pub struct QueryPurchaseHistoryParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchaseHistoryParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchaseHistoryParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchaseHistoryParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/QueryPurchaseHistoryParams$Builder")
}

///|
pub impl Eq for QueryPurchaseHistoryParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for QueryPurchaseHistoryParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for QueryPurchaseHistoryParams_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend QueryPurchaseHistoryParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend QueryPurchaseHistoryParams_Builder with Eq::{equal, not_equal}

///|
pub extend QueryPurchaseHistoryParams_Builder with Hash::{hash_combine, hash}

///|
pub extend QueryPurchaseHistoryParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for QueryPurchaseHistoryParams_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "QueryPurchaseHistoryParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend QueryPurchaseHistoryParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsQueryPurchaseHistoryParams_Builder {
  fn as_query_purchase_history_params_builder(Self) -> QueryPurchaseHistoryParams_Builder
}

///|
pub impl IsQueryPurchaseHistoryParams_Builder for QueryPurchaseHistoryParams_Builder with fn as_query_purchase_history_params_builder(
  self,
) {
  self
}

///|
pub extend QueryPurchaseHistoryParams_Builder with IsQueryPurchaseHistoryParams_Builder::{
  as_query_purchase_history_params_builder,
}

///|
pub impl @JavaLang.IsObject for QueryPurchaseHistoryParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend QueryPurchaseHistoryParams_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_query_purchase_history_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryPurchaseHistoryParams$Builder", b"build",
  b"()Lcom/android/billingclient/api/QueryPurchaseHistoryParams;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchaseHistoryParams.Builder#build()>
pub fn QueryPurchaseHistoryParams_Builder::build(
  self : QueryPurchaseHistoryParams_Builder,
) -> QueryPurchaseHistoryParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_purchase_history_params_builder_build.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryPurchaseHistoryParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => QueryPurchaseHistoryParams::from_jobject(obj)
  }
}

///|
let m_query_purchase_history_params_builder_set_product_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryPurchaseHistoryParams$Builder", b"setProductType",
  b"(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchaseHistoryParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchaseHistoryParams.Builder#setProductType(java.lang.String)>
pub fn QueryPurchaseHistoryParams_Builder::set_product_type(
  self : QueryPurchaseHistoryParams_Builder,
  product_type : String,
) -> QueryPurchaseHistoryParams_Builder {
  let args = m_query_purchase_history_params_builder_set_product_type.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(product_type) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_query_purchase_history_params_builder_set_product_type.invoke_obj(
    self.obj,
    args,
  )
  m_query_purchase_history_params_builder_set_product_type.release_args()
  @JniRuntime.keepalive(held0)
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
pub fn[T : @JniRuntime.JavaObject] QueryPurchaseHistoryParams_Builder::cast(
  obj : T,
) -> QueryPurchaseHistoryParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
