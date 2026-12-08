///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams.Builder>
/// java: com.android.billingclient.api.SkuDetailsParams$Builder
pub struct SkuDetailsParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/SkuDetailsParams$Builder")
}

///|
pub impl Eq for SkuDetailsParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for SkuDetailsParams_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for SkuDetailsParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend SkuDetailsParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend SkuDetailsParams_Builder with Eq::{equal, not_equal}

///|
pub extend SkuDetailsParams_Builder with Hash::{hash_combine, hash}

///|
pub extend SkuDetailsParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SkuDetailsParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SkuDetailsParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend SkuDetailsParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSkuDetailsParams_Builder {
  fn as_sku_details_params_builder(Self) -> SkuDetailsParams_Builder
}

///|
pub impl IsSkuDetailsParams_Builder for SkuDetailsParams_Builder with fn as_sku_details_params_builder(
  self,
) {
  self
}

///|
pub extend SkuDetailsParams_Builder with IsSkuDetailsParams_Builder::{
  as_sku_details_params_builder,
}

///|
pub impl @JavaLang.IsObject for SkuDetailsParams_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend SkuDetailsParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_sku_details_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetailsParams$Builder", b"build", b"()Lcom/android/billingclient/api/SkuDetailsParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams.Builder#build()>
pub fn SkuDetailsParams_Builder::build(
  self : SkuDetailsParams_Builder,
) -> SkuDetailsParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_params_builder_build.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      SkuDetailsParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SkuDetailsParams::from_jobject(obj)
  }
}

///|
let m_sku_details_params_builder_set_skus_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetailsParams$Builder", b"setSkusList", b"(Ljava/util/List;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams.Builder#setSkusList(java.util.List)>
pub fn[T : @JavaUtil.IsList] SkuDetailsParams_Builder::set_skus_list(
  self : SkuDetailsParams_Builder,
  skus_list : T,
) -> SkuDetailsParams_Builder {
  let args = m_sku_details_params_builder_set_skus_list.borrow_args(1)
  let held0 = skus_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let value = m_sku_details_params_builder_set_skus_list.invoke_obj(
    self.obj,
    args,
  )
  m_sku_details_params_builder_set_skus_list.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SkuDetailsParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SkuDetailsParams_Builder::from_jobject(obj)
  }
}

///|
let m_sku_details_params_builder_set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetailsParams$Builder", b"setType", b"(Ljava/lang/String;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams.Builder#setType(java.lang.String)>
pub fn SkuDetailsParams_Builder::set_type(
  self : SkuDetailsParams_Builder,
  type_ : String,
) -> SkuDetailsParams_Builder {
  let args = m_sku_details_params_builder_set_type.borrow_args(1)
  let held0 = match @JniRuntime.jstring(type_) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let value = m_sku_details_params_builder_set_type.invoke_obj(self.obj, args)
  m_sku_details_params_builder_set_type.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SkuDetailsParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SkuDetailsParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SkuDetailsParams_Builder::cast(
  obj : T,
) -> SkuDetailsParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
