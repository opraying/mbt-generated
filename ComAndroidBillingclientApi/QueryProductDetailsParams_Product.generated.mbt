///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Product>
/// java: com.android.billingclient.api.QueryProductDetailsParams$Product
pub struct QueryProductDetailsParams_Product {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Product with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Product with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for QueryProductDetailsParams_Product with fn static_class_name() {
  Some(b"com/android/billingclient/api/QueryProductDetailsParams$Product")
}

///|
pub impl Eq for QueryProductDetailsParams_Product with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for QueryProductDetailsParams_Product with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for QueryProductDetailsParams_Product with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend QueryProductDetailsParams_Product with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend QueryProductDetailsParams_Product with Eq::{equal, not_equal}

///|
pub extend QueryProductDetailsParams_Product with Hash::{hash_combine, hash}

///|
pub extend QueryProductDetailsParams_Product with Show::{output, to_string}

///|
pub impl @debug.Debug for QueryProductDetailsParams_Product with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "QueryProductDetailsParams_Product",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend QueryProductDetailsParams_Product with @debug.Debug::{to_repr}

///|
pub(open) trait IsQueryProductDetailsParams_Product {
  fn as_query_product_details_params_product(Self) -> QueryProductDetailsParams_Product
}

///|
pub impl IsQueryProductDetailsParams_Product for QueryProductDetailsParams_Product with fn as_query_product_details_params_product(
  self,
) {
  self
}

///|
pub extend QueryProductDetailsParams_Product with IsQueryProductDetailsParams_Product::{
  as_query_product_details_params_product,
}

///|
pub impl @JavaLang.IsObject for QueryProductDetailsParams_Product with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend QueryProductDetailsParams_Product with @JavaLang.IsObject::{
  as_object,
}

///|
let m_query_product_details_params_product_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams$Product", b"newBuilder",
  b"()Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Product#newBuilder()>
pub fn QueryProductDetailsParams_Product::new_builder() -> QueryProductDetailsParams_Product_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_product_details_params_product_new_builder.invoke_static_obj(
    args,
  )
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
let m_query_product_details_params_product_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams$Product", b"zza", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Product#zza()>
pub fn QueryProductDetailsParams_Product::zza(
  self : QueryProductDetailsParams_Product,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_product_details_params_product_zza.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_query_product_details_params_product_zzb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/QueryProductDetailsParams$Product", b"zzb", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/QueryProductDetailsParams.Product#zzb()>
pub fn QueryProductDetailsParams_Product::zzb(
  self : QueryProductDetailsParams_Product,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_query_product_details_params_product_zzb.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] QueryProductDetailsParams_Product::cast(
  obj : T,
) -> QueryProductDetailsParams_Product? {
  @JniRuntime.cast(obj.as_jobject())
}
