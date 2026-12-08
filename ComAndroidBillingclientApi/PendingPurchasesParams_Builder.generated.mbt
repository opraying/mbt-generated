///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PendingPurchasesParams.Builder>
/// java: com.android.billingclient.api.PendingPurchasesParams$Builder
pub struct PendingPurchasesParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for PendingPurchasesParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for PendingPurchasesParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for PendingPurchasesParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/PendingPurchasesParams$Builder")
}

///|
pub impl Eq for PendingPurchasesParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for PendingPurchasesParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for PendingPurchasesParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend PendingPurchasesParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend PendingPurchasesParams_Builder with Eq::{equal, not_equal}

///|
pub extend PendingPurchasesParams_Builder with Hash::{hash_combine, hash}

///|
pub extend PendingPurchasesParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PendingPurchasesParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PendingPurchasesParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend PendingPurchasesParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPendingPurchasesParams_Builder {
  fn as_pending_purchases_params_builder(Self) -> PendingPurchasesParams_Builder
}

///|
pub impl IsPendingPurchasesParams_Builder for PendingPurchasesParams_Builder with fn as_pending_purchases_params_builder(
  self,
) {
  self
}

///|
pub extend PendingPurchasesParams_Builder with IsPendingPurchasesParams_Builder::{
  as_pending_purchases_params_builder,
}

///|
pub impl @JavaLang.IsObject for PendingPurchasesParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend PendingPurchasesParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_pending_purchases_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PendingPurchasesParams$Builder", b"build", b"()Lcom/android/billingclient/api/PendingPurchasesParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PendingPurchasesParams.Builder#build()>
pub fn PendingPurchasesParams_Builder::build(
  self : PendingPurchasesParams_Builder,
) -> PendingPurchasesParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_pending_purchases_params_builder_build.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PendingPurchasesParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PendingPurchasesParams::from_jobject(obj)
  }
}

///|
let m_pending_purchases_params_builder_enable_one_time_products : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PendingPurchasesParams$Builder", b"enableOneTimeProducts",
  b"()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PendingPurchasesParams.Builder#enableOneTimeProducts()>
pub fn PendingPurchasesParams_Builder::enable_one_time_products(
  self : PendingPurchasesParams_Builder,
) -> PendingPurchasesParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_pending_purchases_params_builder_enable_one_time_products.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PendingPurchasesParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PendingPurchasesParams_Builder::from_jobject(obj)
  }
}

///|
let m_pending_purchases_params_builder_enable_prepaid_plans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PendingPurchasesParams$Builder", b"enablePrepaidPlans",
  b"()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PendingPurchasesParams.Builder#enablePrepaidPlans()>
pub fn PendingPurchasesParams_Builder::enable_prepaid_plans(
  self : PendingPurchasesParams_Builder,
) -> PendingPurchasesParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_pending_purchases_params_builder_enable_prepaid_plans.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PendingPurchasesParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PendingPurchasesParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PendingPurchasesParams_Builder::cast(
  obj : T,
) -> PendingPurchasesParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
