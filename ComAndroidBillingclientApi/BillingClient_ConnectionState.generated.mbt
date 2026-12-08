///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.ConnectionState>
/// java: com.android.billingclient.api.BillingClient$ConnectionState
pub struct BillingClient_ConnectionState {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_ConnectionState with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_ConnectionState with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingClient_ConnectionState with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingClient$ConnectionState")
}

///|
pub impl Eq for BillingClient_ConnectionState with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingClient_ConnectionState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingClient_ConnectionState with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingClient_ConnectionState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingClient_ConnectionState with Eq::{equal, not_equal}

///|
pub extend BillingClient_ConnectionState with Hash::{hash_combine, hash}

///|
pub extend BillingClient_ConnectionState with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingClient_ConnectionState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingClient_ConnectionState",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingClient_ConnectionState with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingClient_ConnectionState {
  fn as_billing_client_connection_state(Self) -> BillingClient_ConnectionState
}

///|
pub impl IsBillingClient_ConnectionState for BillingClient_ConnectionState with fn as_billing_client_connection_state(
  self,
) {
  self
}

///|
pub extend BillingClient_ConnectionState with IsBillingClient_ConnectionState::{
  as_billing_client_connection_state,
}

///|
pub impl @JavaLang.IsObject for BillingClient_ConnectionState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingClient_ConnectionState with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BillingClient_ConnectionState with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend BillingClient_ConnectionState with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.ConnectionState#CLOSED>
pub const BillingClient_ConnectionState_CLOSED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.ConnectionState#CONNECTED>
pub const BillingClient_ConnectionState_CONNECTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.ConnectionState#CONNECTING>
pub const BillingClient_ConnectionState_CONNECTING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingClient.ConnectionState#DISCONNECTED>
pub const BillingClient_ConnectionState_DISCONNECTED : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] BillingClient_ConnectionState::cast(
  obj : T,
) -> BillingClient_ConnectionState? {
  @JniRuntime.cast(obj.as_jobject())
}
