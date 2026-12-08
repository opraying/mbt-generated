///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams>
/// java: com.android.billingclient.api.SkuDetailsParams
pub struct SkuDetailsParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsParams with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsParams with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for SkuDetailsParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/SkuDetailsParams")
}

///|
pub impl Eq for SkuDetailsParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for SkuDetailsParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for SkuDetailsParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend SkuDetailsParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend SkuDetailsParams with Eq::{equal, not_equal}

///|
pub extend SkuDetailsParams with Hash::{hash_combine, hash}

///|
pub extend SkuDetailsParams with Show::{output, to_string}

///|
pub impl @debug.Debug for SkuDetailsParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SkuDetailsParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend SkuDetailsParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsSkuDetailsParams {
  fn as_sku_details_params(Self) -> SkuDetailsParams
}

///|
pub impl IsSkuDetailsParams for SkuDetailsParams with fn as_sku_details_params(
  self,
) {
  self
}

///|
pub extend SkuDetailsParams with IsSkuDetailsParams::{as_sku_details_params}

///|
pub impl @JavaLang.IsObject for SkuDetailsParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend SkuDetailsParams with @JavaLang.IsObject::{as_object}

///|
let m_sku_details_params_get_sku_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetailsParams", b"getSkuType", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams#getSkuType()>
pub fn SkuDetailsParams::get_sku_type(self : SkuDetailsParams) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_params_get_sku_type.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_params_get_skus_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetailsParams", b"getSkusList", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams#getSkusList()>
pub fn SkuDetailsParams::get_skus_list(
  self : SkuDetailsParams,
) -> @JavaUtil.List[@JavaLang.JString] {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_params_get_skus_list.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_sku_details_params_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetailsParams", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams#SkuDetailsParams()>
pub fn SkuDetailsParams::new() -> SkuDetailsParams {
  let args = @JniRuntime.Args::make(0)
  let made = m_sku_details_params_new.invoke_new(args)
  match made {
    Some(obj) => SkuDetailsParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SkuDetailsParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sku_details_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetailsParams", b"newBuilder", b"()Lcom/android/billingclient/api/SkuDetailsParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetailsParams#newBuilder()>
pub fn SkuDetailsParams::new_builder() -> SkuDetailsParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      SkuDetailsParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SkuDetailsParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SkuDetailsParams::cast(
  obj : T,
) -> SkuDetailsParams? {
  @JniRuntime.cast(obj.as_jobject())
}
