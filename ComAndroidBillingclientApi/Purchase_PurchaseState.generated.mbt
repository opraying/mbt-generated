///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase.PurchaseState>
/// java: com.android.billingclient.api.Purchase$PurchaseState
pub struct Purchase_PurchaseState {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Purchase_PurchaseState with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Purchase_PurchaseState with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Purchase_PurchaseState with fn static_class_name() {
  Some(b"com/android/billingclient/api/Purchase$PurchaseState")
}

///|
pub impl Eq for Purchase_PurchaseState with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Purchase_PurchaseState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Purchase_PurchaseState with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Purchase_PurchaseState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Purchase_PurchaseState with Eq::{equal, not_equal}

///|
pub extend Purchase_PurchaseState with Hash::{hash_combine, hash}

///|
pub extend Purchase_PurchaseState with Show::{output, to_string}

///|
pub impl @debug.Debug for Purchase_PurchaseState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Purchase_PurchaseState",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend Purchase_PurchaseState with @debug.Debug::{to_repr}

///|
pub(open) trait IsPurchase_PurchaseState {
  fn as_purchase_purchase_state(Self) -> Purchase_PurchaseState
}

///|
pub impl IsPurchase_PurchaseState for Purchase_PurchaseState with fn as_purchase_purchase_state(
  self,
) {
  self
}

///|
pub extend Purchase_PurchaseState with IsPurchase_PurchaseState::{
  as_purchase_purchase_state,
}

///|
pub impl @JavaLang.IsObject for Purchase_PurchaseState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Purchase_PurchaseState with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Purchase_PurchaseState with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend Purchase_PurchaseState with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase.PurchaseState#PENDING>
pub const Purchase_PurchaseState_PENDING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase.PurchaseState#PURCHASED>
pub const Purchase_PurchaseState_PURCHASED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/Purchase.PurchaseState#UNSPECIFIED_STATE>
pub const Purchase_PurchaseState_UNSPECIFIED_STATE : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] Purchase_PurchaseState::cast(
  obj : T,
) -> Purchase_PurchaseState? {
  @JniRuntime.cast(obj.as_jobject())
}
