///|
/// Builder to create `TelephonyNetworkSpecifier` object.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier.Builder>
/// java: android.net.TelephonyNetworkSpecifier$Builder
pub struct TelephonyNetworkSpecifier_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TelephonyNetworkSpecifier_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TelephonyNetworkSpecifier_Builder with fn from_jobject(
  obj,
) {
  TelephonyNetworkSpecifier_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TelephonyNetworkSpecifier_Builder with fn static_class_name() {
  Some(b"android/net/TelephonyNetworkSpecifier$Builder")
}

///|
pub impl Eq for TelephonyNetworkSpecifier_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TelephonyNetworkSpecifier_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TelephonyNetworkSpecifier_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TelephonyNetworkSpecifier_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TelephonyNetworkSpecifier_Builder with Eq::{equal, not_equal}

///|
pub extend TelephonyNetworkSpecifier_Builder with Hash::{hash_combine, hash}

///|
pub extend TelephonyNetworkSpecifier_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TelephonyNetworkSpecifier_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TelephonyNetworkSpecifier_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TelephonyNetworkSpecifier_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephonyNetworkSpecifier_Builder {
  fn as_telephony_network_specifier_builder(Self) -> TelephonyNetworkSpecifier_Builder
}

///|
pub impl IsTelephonyNetworkSpecifier_Builder for TelephonyNetworkSpecifier_Builder with fn as_telephony_network_specifier_builder(
  self,
) {
  self
}

///|
pub extend TelephonyNetworkSpecifier_Builder with IsTelephonyNetworkSpecifier_Builder::{
  as_telephony_network_specifier_builder,
}

///|
pub impl @JavaLang.IsObject for TelephonyNetworkSpecifier_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TelephonyNetworkSpecifier_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_telephony_network_specifier_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier$Builder", b"build", b"()Landroid/net/TelephonyNetworkSpecifier;",
  false,
)

///|
/// Create a NetworkSpecifier for the cellular network request.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier.Builder#build()>
pub fn TelephonyNetworkSpecifier_Builder::build(
  self : TelephonyNetworkSpecifier_Builder,
) -> TelephonyNetworkSpecifier raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_telephony_network_specifier_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TelephonyNetworkSpecifier::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TelephonyNetworkSpecifier::from_jobject(obj)
  }
}

///|
pub fn TelephonyNetworkSpecifier_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_telephony_network_specifier_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier.Builder#Builder()>
pub fn TelephonyNetworkSpecifier_Builder::new() -> TelephonyNetworkSpecifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_telephony_network_specifier_builder__new.invoke_new_0()
  match made {
    Some(obj) => TelephonyNetworkSpecifier_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TelephonyNetworkSpecifier_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TelephonyNetworkSpecifier_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_telephony_network_specifier_builder__set_subscription_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier$Builder", b"setSubscriptionId", b"(I)Landroid/net/TelephonyNetworkSpecifier$Builder;",
  false,
)

///|
/// Set the subscription id.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier.Builder#setSubscriptionId(int)>
pub fn TelephonyNetworkSpecifier_Builder::set_subscription_id(
  self : TelephonyNetworkSpecifier_Builder,
  sub_id : Int32,
) -> TelephonyNetworkSpecifier_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_telephony_network_specifier_builder__set_subscription_id.invoke_obj_i32(
    self.0,
    sub_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TelephonyNetworkSpecifier_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TelephonyNetworkSpecifier_Builder::from_jobject(obj)
  }
}

///|
pub fn TelephonyNetworkSpecifier_Builder::set_subscription_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] TelephonyNetworkSpecifier_Builder::cast(
  obj : T,
) -> TelephonyNetworkSpecifier_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
