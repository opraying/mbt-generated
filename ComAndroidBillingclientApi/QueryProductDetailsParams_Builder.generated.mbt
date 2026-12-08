///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Builder>
/// java: com.android.billingclient.api.QueryProductDetailsParams$Builder
pub struct QueryProductDetailsParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/QueryProductDetailsParams$Builder")
}

///|
pub impl Eq for QueryProductDetailsParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for QueryProductDetailsParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for QueryProductDetailsParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend QueryProductDetailsParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend QueryProductDetailsParams_Builder with Eq::{equal, not_equal}

///|
pub extend QueryProductDetailsParams_Builder with Hash::{hash_combine, hash}

///|
pub extend QueryProductDetailsParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for QueryProductDetailsParams_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "QueryProductDetailsParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend QueryProductDetailsParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsQueryProductDetailsParams_Builder {
  fn as_query_product_details_params_builder(Self) -> QueryProductDetailsParams_Builder
}

///|
pub impl IsQueryProductDetailsParams_Builder for QueryProductDetailsParams_Builder with fn as_query_product_details_params_builder(
  self,
) {
  self
}

///|
pub extend QueryProductDetailsParams_Builder with IsQueryProductDetailsParams_Builder::{
  as_query_product_details_params_builder,
}

///|
pub impl @JavaLang.IsObject for QueryProductDetailsParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend QueryProductDetailsParams_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_query_product_details_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams$Builder", b"build", b"()Lcom/android/billingclient/api/QueryProductDetailsParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Builder#build()>
pub fn QueryProductDetailsParams_Builder::build(
  self : QueryProductDetailsParams_Builder,
) -> QueryProductDetailsParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_product_details_params_builder_build.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryProductDetailsParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => QueryProductDetailsParams::from_jobject(obj)
  }
}

///|
let m_query_product_details_params_builder_set_product_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams$Builder", b"setProductList",
  b"(Ljava/util/List;)Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Lcom/android/billingclient/api/QueryProductDetailsParams$Product;>;)Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Builder#setProductList(java.util.List)>
pub fn[T : @JavaUtil.IsList] QueryProductDetailsParams_Builder::set_product_list(
  self : QueryProductDetailsParams_Builder,
  product_list : T,
) -> QueryProductDetailsParams_Builder {
  let args = m_query_product_details_params_builder_set_product_list.borrow_args(
    1,
  )
  let held0 = product_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let value = m_query_product_details_params_builder_set_product_list.invoke_obj(
    self.obj,
    args,
  )
  m_query_product_details_params_builder_set_product_list.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryProductDetailsParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => QueryProductDetailsParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] QueryProductDetailsParams_Builder::cast(
  obj : T,
) -> QueryProductDetailsParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
