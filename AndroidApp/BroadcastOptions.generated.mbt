///|
/// Helper class for building an options Bundle that can be used with `android.content.Context#sendBroadcast(android.content.Intent)` Context.sendBroadcast(Intent)} and related methods.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions>
/// java: android.app.BroadcastOptions
pub struct BroadcastOptions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BroadcastOptions with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BroadcastOptions with fn from_jobject(obj) {
  BroadcastOptions(obj)
}

///|
pub impl @JniRuntime.JavaObject for BroadcastOptions with fn static_class_name() {
  Some(b"android/app/BroadcastOptions")
}

///|
pub impl Eq for BroadcastOptions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BroadcastOptions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BroadcastOptions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BroadcastOptions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BroadcastOptions with Eq::{equal, not_equal}

///|
pub extend BroadcastOptions with Hash::{hash_combine, hash}

///|
pub extend BroadcastOptions with Show::{output, to_string}

///|
pub impl @debug.Debug for BroadcastOptions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BroadcastOptions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BroadcastOptions with @debug.Debug::{to_repr}

///|
pub(open) trait IsBroadcastOptions {
  fn as_broadcast_options(Self) -> BroadcastOptions
}

///|
pub impl IsBroadcastOptions for BroadcastOptions with fn as_broadcast_options(
  self,
) {
  self
}

///|
pub extend BroadcastOptions with IsBroadcastOptions::{as_broadcast_options}

///|
pub impl @JavaLang.IsObject for BroadcastOptions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BroadcastOptions with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#DEFERRAL_POLICY_DEFAULT>
pub const BroadcastOptions_DEFERRAL_POLICY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#DEFERRAL_POLICY_NONE>
pub const BroadcastOptions_DEFERRAL_POLICY_NONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#DEFERRAL_POLICY_UNTIL_ACTIVE>
pub const BroadcastOptions_DEFERRAL_POLICY_UNTIL_ACTIVE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#DELIVERY_GROUP_POLICY_ALL>
pub const BroadcastOptions_DELIVERY_GROUP_POLICY_ALL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#DELIVERY_GROUP_POLICY_MOST_RECENT>
pub const BroadcastOptions_DELIVERY_GROUP_POLICY_MOST_RECENT : Int32 = 1

///|
let m_broadcast_options__clear_deferral_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"clearDeferralPolicy", b"()V", false,
)

///|
/// Clears any deferral policy for this broadcast that specifies how this broadcast can be deferred for delivery at some future point.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#clearDeferralPolicy()>
pub fn BroadcastOptions::clear_deferral_policy(
  self : BroadcastOptions,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_broadcast_options__clear_deferral_policy.invoke_void_0(self.0)
}

///|
pub fn BroadcastOptions::clear_deferral_policy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__clear_delivery_group_matching_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"clearDeliveryGroupMatchingKey", b"()V", false,
)

///|
/// Clears the namespace and key that was previously set using `#setDeliveryGroupMatchingKey(String, String)`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#clearDeliveryGroupMatchingKey()>
pub fn BroadcastOptions::clear_delivery_group_matching_key(
  self : BroadcastOptions,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_broadcast_options__clear_delivery_group_matching_key.invoke_void_0(self.0)
}

///|
pub fn BroadcastOptions::clear_delivery_group_matching_key_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__clear_delivery_group_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"clearDeliveryGroupPolicy", b"()V", false,
)

///|
/// Clears any previously set delivery group policies using `#setDeliveryGroupMatchingKey(String, String)` and resets the delivery group policy to the default value (`#DELIVERY_GROUP_POLICY_ALL`).
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#clearDeliveryGroupPolicy()>
pub fn BroadcastOptions::clear_delivery_group_policy(
  self : BroadcastOptions,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_broadcast_options__clear_delivery_group_policy.invoke_void_0(self.0)
}

///|
pub fn BroadcastOptions::clear_delivery_group_policy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__deferral_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"getDeferralPolicy", b"()I", false,
)

///|
/// Gets deferral policy for this broadcast that specifies how this broadcast can be deferred for delivery at some future point.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#getDeferralPolicy()>
pub fn BroadcastOptions::deferral_policy(
  self : BroadcastOptions,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__deferral_policy.invoke_i32_0(self.0)
  value
}

///|
pub fn BroadcastOptions::deferral_policy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__delivery_group_matching_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"getDeliveryGroupMatchingKey", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the namespace and key that is used to identify the delivery group that this broadcast belongs to.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#getDeliveryGroupMatchingKey()>
pub fn BroadcastOptions::delivery_group_matching_key(
  self : BroadcastOptions,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__delivery_group_matching_key.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn BroadcastOptions::delivery_group_matching_key_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__delivery_group_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"getDeliveryGroupPolicy", b"()I", false,
)

///|
/// Get the delivery group policy for this broadcast that specifies how multiple broadcasts belonging to the same delivery group has to be handled.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#getDeliveryGroupPolicy()>
pub fn BroadcastOptions::delivery_group_policy(
  self : BroadcastOptions,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__delivery_group_policy.invoke_i32_0(self.0)
  value
}

///|
pub fn BroadcastOptions::delivery_group_policy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__from_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"fromBundle", b"(Landroid/os/Bundle;)Landroid/app/BroadcastOptions;",
  true,
)

///|
/// Returns a `BroadcastOptions` parsed from the given `Bundle`, typically generated from `#toBundle()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#fromBundle(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BroadcastOptions::from_bundle(
  options : T,
) -> BroadcastOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__from_bundle.invoke_static_obj_obj(
    options.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BroadcastOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BroadcastOptions::from_jobject(obj)
  }
}

///|
pub fn BroadcastOptions::from_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__is_share_identity_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"isShareIdentityEnabled", b"()Z", false,
)

///|
/// Returns whether the broadcasting app has opted-in to sharing its identity with the receiver.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#isShareIdentityEnabled()>
pub fn BroadcastOptions::is_share_identity_enabled(
  self : BroadcastOptions,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__is_share_identity_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn BroadcastOptions::is_share_identity_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__make_basic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"makeBasic", b"()Landroid/app/BroadcastOptions;",
  true,
)

///|
/// Creates a basic `BroadcastOptions` with no options initially set.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#makeBasic()>
pub fn BroadcastOptions::make_basic() -> BroadcastOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__make_basic.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      BroadcastOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BroadcastOptions::from_jobject(obj)
  }
}

///|
pub fn BroadcastOptions::make_basic_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__set_deferral_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"setDeferralPolicy", b"(I)Landroid/app/BroadcastOptions;",
  false,
)

///|
/// Sets deferral policy for this broadcast that specifies how this broadcast can be deferred for delivery at some future point.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#setDeferralPolicy(int)>
pub fn BroadcastOptions::set_deferral_policy(
  self : BroadcastOptions,
  deferral_policy : Int32,
) -> BroadcastOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__set_deferral_policy.invoke_obj_i32(
    self.0,
    deferral_policy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BroadcastOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BroadcastOptions::from_jobject(obj)
  }
}

///|
pub fn BroadcastOptions::set_deferral_policy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__set_delivery_group_matching_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"setDeliveryGroupMatchingKey", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/app/BroadcastOptions;",
  false,
)

///|
/// Set namespace and key to identify the delivery group that this broadcast belongs to.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#setDeliveryGroupMatchingKey(java.lang.String,%20java.lang.String)>
pub fn BroadcastOptions::set_delivery_group_matching_key(
  self : BroadcastOptions,
  namespace_ : String,
  key : String,
) -> BroadcastOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_broadcast_options__set_delivery_group_matching_key.borrow_args(2)
  args.set_string(0, namespace_)
  args.set_string(1, key)
  let value = m_broadcast_options__set_delivery_group_matching_key.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_broadcast_options__set_delivery_group_matching_key.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BroadcastOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BroadcastOptions::from_jobject(obj)
  }
}

///|
pub fn BroadcastOptions::set_delivery_group_matching_key_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__set_delivery_group_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"setDeliveryGroupPolicy", b"(I)Landroid/app/BroadcastOptions;",
  false,
)

///|
/// Set delivery group policy for this broadcast to specify how multiple broadcasts belonging to the same delivery group has to be handled.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#setDeliveryGroupPolicy(int)>
pub fn BroadcastOptions::set_delivery_group_policy(
  self : BroadcastOptions,
  policy : Int32,
) -> BroadcastOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__set_delivery_group_policy.invoke_obj_i32(
    self.0,
    policy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BroadcastOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BroadcastOptions::from_jobject(obj)
  }
}

///|
pub fn BroadcastOptions::set_delivery_group_policy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__set_share_identity_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"setShareIdentityEnabled", b"(Z)Landroid/app/BroadcastOptions;",
  false,
)

///|
/// Sets whether the identity of the broadcasting app should be shared with all receivers that will receive this broadcast.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#setShareIdentityEnabled(boolean)>
pub fn BroadcastOptions::set_share_identity_enabled(
  self : BroadcastOptions,
  share_identity_enabled : Bool,
) -> BroadcastOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_broadcast_options__set_share_identity_enabled.borrow_args(1)
  args.set_bool(0, share_identity_enabled)
  let value = m_broadcast_options__set_share_identity_enabled.invoke_obj(
    self.0,
    args,
  )
  m_broadcast_options__set_share_identity_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BroadcastOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BroadcastOptions::from_jobject(obj)
  }
}

///|
pub fn BroadcastOptions::set_share_identity_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_options__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BroadcastOptions", b"toBundle", b"()Landroid/os/Bundle;", false,
)

///|
/// Returns the created options as a Bundle, which can be passed to `android.content.Context#sendBroadcast(android.content.Intent)` Context.sendBroadcast(Intent)} and related methods.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BroadcastOptions#toBundle()>
pub fn BroadcastOptions::to_bundle(
  self : BroadcastOptions,
) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_options__to_bundle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn BroadcastOptions::to_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] BroadcastOptions::cast(
  obj : T,
) -> BroadcastOptions? {
  @JniRuntime.cast(obj.as_jobject())
}
