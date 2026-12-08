///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchasesParams.Builder>
/// java: com.android.billingclient.api.QueryPurchasesParams$Builder
pub struct QueryPurchasesParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchasesParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchasesParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for QueryPurchasesParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/QueryPurchasesParams$Builder")
}

///|
pub impl Eq for QueryPurchasesParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for QueryPurchasesParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for QueryPurchasesParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend QueryPurchasesParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend QueryPurchasesParams_Builder with Eq::{equal, not_equal}

///|
pub extend QueryPurchasesParams_Builder with Hash::{hash_combine, hash}

///|
pub extend QueryPurchasesParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for QueryPurchasesParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "QueryPurchasesParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend QueryPurchasesParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsQueryPurchasesParams_Builder {
  fn as_query_purchases_params_builder(Self) -> QueryPurchasesParams_Builder
}

///|
pub impl IsQueryPurchasesParams_Builder for QueryPurchasesParams_Builder with fn as_query_purchases_params_builder(
  self,
) {
  self
}

///|
pub extend QueryPurchasesParams_Builder with IsQueryPurchasesParams_Builder::{
  as_query_purchases_params_builder,
}

///|
pub impl @JavaLang.IsObject for QueryPurchasesParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend QueryPurchasesParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_query_purchases_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryPurchasesParams$Builder", b"build", b"()Lcom/android/billingclient/api/QueryPurchasesParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchasesParams.Builder#build()>
pub fn QueryPurchasesParams_Builder::build(
  self : QueryPurchasesParams_Builder,
) -> QueryPurchasesParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_purchases_params_builder_build.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryPurchasesParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => QueryPurchasesParams::from_jobject(obj)
  }
}

///|
let m_query_purchases_params_builder_set_product_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryPurchasesParams$Builder", b"setProductType",
  b"(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchasesParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryPurchasesParams.Builder#setProductType(java.lang.String)>
pub fn QueryPurchasesParams_Builder::set_product_type(
  self : QueryPurchasesParams_Builder,
  product_type : String,
) -> QueryPurchasesParams_Builder {
  let args = m_query_purchases_params_builder_set_product_type.borrow_args(1)
  let held0 = match @JniRuntime.jstring(product_type) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_query_purchases_params_builder_set_product_type.invoke_obj(
    self.obj,
    args,
  )
  m_query_purchases_params_builder_set_product_type.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryPurchasesParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => QueryPurchasesParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] QueryPurchasesParams_Builder::cast(
  obj : T,
) -> QueryPurchasesParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
