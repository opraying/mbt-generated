///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PendingPurchasesParams>
/// java: com.android.billingclient.api.PendingPurchasesParams
pub struct PendingPurchasesParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for PendingPurchasesParams with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for PendingPurchasesParams with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for PendingPurchasesParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/PendingPurchasesParams")
}

///|
pub impl Eq for PendingPurchasesParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for PendingPurchasesParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for PendingPurchasesParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend PendingPurchasesParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend PendingPurchasesParams with Eq::{equal, not_equal}

///|
pub extend PendingPurchasesParams with Hash::{hash_combine, hash}

///|
pub extend PendingPurchasesParams with Show::{output, to_string}

///|
pub impl @debug.Debug for PendingPurchasesParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PendingPurchasesParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend PendingPurchasesParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsPendingPurchasesParams {
  fn as_pending_purchases_params(Self) -> PendingPurchasesParams
}

///|
pub impl IsPendingPurchasesParams for PendingPurchasesParams with fn as_pending_purchases_params(
  self,
) {
  self
}

///|
pub extend PendingPurchasesParams with IsPendingPurchasesParams::{
  as_pending_purchases_params,
}

///|
pub impl @JavaLang.IsObject for PendingPurchasesParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend PendingPurchasesParams with @JavaLang.IsObject::{as_object}

///|
let m_pending_purchases_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/PendingPurchasesParams", b"newBuilder", b"()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/PendingPurchasesParams#newBuilder()>
pub fn PendingPurchasesParams::new_builder() -> PendingPurchasesParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_pending_purchases_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      PendingPurchasesParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PendingPurchasesParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PendingPurchasesParams::cast(
  obj : T,
) -> PendingPurchasesParams? {
  @JniRuntime.cast(obj.as_jobject())
}
