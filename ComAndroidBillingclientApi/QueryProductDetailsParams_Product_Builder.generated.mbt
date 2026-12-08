///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Product.Builder>
/// java: com.android.billingclient.api.QueryProductDetailsParams$Product$Builder
pub struct QueryProductDetailsParams_Product_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Product_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Product_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Product_Builder with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/QueryProductDetailsParams$Product$Builder",
  )
}

///|
pub impl Eq for QueryProductDetailsParams_Product_Builder with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for QueryProductDetailsParams_Product_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for QueryProductDetailsParams_Product_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend QueryProductDetailsParams_Product_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend QueryProductDetailsParams_Product_Builder with Eq::{equal, not_equal}

///|
pub extend QueryProductDetailsParams_Product_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend QueryProductDetailsParams_Product_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for QueryProductDetailsParams_Product_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "QueryProductDetailsParams_Product_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend QueryProductDetailsParams_Product_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsQueryProductDetailsParams_Product_Builder {
  fn as_query_product_details_params_product_builder(Self) -> QueryProductDetailsParams_Product_Builder
}

///|
pub impl IsQueryProductDetailsParams_Product_Builder for QueryProductDetailsParams_Product_Builder with fn as_query_product_details_params_product_builder(
  self,
) {
  self
}

///|
pub extend QueryProductDetailsParams_Product_Builder with IsQueryProductDetailsParams_Product_Builder::{
  as_query_product_details_params_product_builder,
}

///|
pub impl @JavaLang.IsObject for QueryProductDetailsParams_Product_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend QueryProductDetailsParams_Product_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_query_product_details_params_product_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams$Product$Builder", b"build",
  b"()Lcom/android/billingclient/api/QueryProductDetailsParams$Product;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Product.Builder#build()>
pub fn QueryProductDetailsParams_Product_Builder::build(
  self : QueryProductDetailsParams_Product_Builder,
) -> QueryProductDetailsParams_Product {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_product_details_params_product_builder_build.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryProductDetailsParams_Product::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => QueryProductDetailsParams_Product::from_jobject(obj)
  }
}

///|
let m_query_product_details_params_product_builder_set_product_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams$Product$Builder", b"setProductId",
  b"(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Product.Builder#setProductId(java.lang.String)>
pub fn QueryProductDetailsParams_Product_Builder::set_product_id(
  self : QueryProductDetailsParams_Product_Builder,
  product_id : String,
) -> QueryProductDetailsParams_Product_Builder {
  let args = m_query_product_details_params_product_builder_set_product_id.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(product_id) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_query_product_details_params_product_builder_set_product_id.invoke_obj(
    self.obj,
    args,
  )
  m_query_product_details_params_product_builder_set_product_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryProductDetailsParams_Product_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => QueryProductDetailsParams_Product_Builder::from_jobject(obj)
  }
}

///|
let m_query_product_details_params_product_builder_set_product_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams$Product$Builder", b"setProductType",
  b"(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Product.Builder#setProductType(java.lang.String)>
pub fn QueryProductDetailsParams_Product_Builder::set_product_type(
  self : QueryProductDetailsParams_Product_Builder,
  product_type : String,
) -> QueryProductDetailsParams_Product_Builder {
  let args = m_query_product_details_params_product_builder_set_product_type.borrow_args(
    1,
  )
  let held0 = match @JniRuntime.jstring(product_type) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_query_product_details_params_product_builder_set_product_type.invoke_obj(
    self.obj,
    args,
  )
  m_query_product_details_params_product_builder_set_product_type.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      QueryProductDetailsParams_Product_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => QueryProductDetailsParams_Product_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] QueryProductDetailsParams_Product_Builder::cast(
  obj : T,
) -> QueryProductDetailsParams_Product_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
