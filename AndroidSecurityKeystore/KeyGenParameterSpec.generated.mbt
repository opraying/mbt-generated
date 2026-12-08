///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec>
/// java: android.security.keystore.KeyGenParameterSpec
pub struct KeyGenParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyGenParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyGenParameterSpec with fn from_jobject(
  obj,
) {
  KeyGenParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyGenParameterSpec with fn static_class_name() {
  Some(b"android/security/keystore/KeyGenParameterSpec")
}

///|
pub impl Eq for KeyGenParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyGenParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyGenParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyGenParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyGenParameterSpec with Eq::{equal, not_equal}

///|
pub extend KeyGenParameterSpec with Hash::{hash_combine, hash}

///|
pub extend KeyGenParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyGenParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyGenParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyGenParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyGenParameterSpec {
  fn as_key_gen_parameter_spec(Self) -> KeyGenParameterSpec
}

///|
pub impl IsKeyGenParameterSpec for KeyGenParameterSpec with fn as_key_gen_parameter_spec(
  self,
) {
  self
}

///|
pub extend KeyGenParameterSpec with IsKeyGenParameterSpec::{
  as_key_gen_parameter_spec,
}

///|
pub impl @JavaLang.IsObject for KeyGenParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyGenParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for KeyGenParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend KeyGenParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_key_gen_parameter_spec__algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getAlgorithmParameterSpec",
  b"()Ljava/security/spec/AlgorithmParameterSpec;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getAlgorithmParameterSpec()>
pub fn KeyGenParameterSpec::algorithm_parameter_spec(
  self : KeyGenParameterSpec,
) -> @JavaSecuritySpec.AlgorithmParameterSpec? {
  let value = m_key_gen_parameter_spec__algorithm_parameter_spec.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(obj))
  }
}

///|
let m_key_gen_parameter_spec__attest_key_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getAttestKeyAlias", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getAttestKeyAlias()>
pub fn KeyGenParameterSpec::attest_key_alias(
  self : KeyGenParameterSpec,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_key_gen_parameter_spec__attest_key_alias.invoke_string_0(self.0)
  value
}

///|
pub fn KeyGenParameterSpec::attest_key_alias_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_gen_parameter_spec__attestation_challenge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getAttestationChallenge", b"()[B",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getAttestationChallenge()>
pub fn KeyGenParameterSpec::attestation_challenge(
  self : KeyGenParameterSpec,
) -> @JniRuntime.JByteArray? {
  let value = m_key_gen_parameter_spec__attestation_challenge.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_key_gen_parameter_spec__block_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getBlockModes", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getBlockModes()>
pub fn KeyGenParameterSpec::block_modes(
  self : KeyGenParameterSpec,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_gen_parameter_spec__block_modes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec__certificate_not_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getCertificateNotAfter", b"()Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getCertificateNotAfter()>
pub fn KeyGenParameterSpec::certificate_not_after(
  self : KeyGenParameterSpec,
) -> @JavaUtil.Date {
  let value = m_key_gen_parameter_spec__certificate_not_after.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Date::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Date::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec__certificate_not_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getCertificateNotBefore", b"()Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getCertificateNotBefore()>
pub fn KeyGenParameterSpec::certificate_not_before(
  self : KeyGenParameterSpec,
) -> @JavaUtil.Date {
  let value = m_key_gen_parameter_spec__certificate_not_before.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Date::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Date::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec__certificate_serial_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getCertificateSerialNumber",
  b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getCertificateSerialNumber()>
pub fn KeyGenParameterSpec::certificate_serial_number(
  self : KeyGenParameterSpec,
) -> @JavaMath.BigInteger {
  let value = m_key_gen_parameter_spec__certificate_serial_number.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaMath.BigInteger::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaMath.BigInteger::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec__certificate_subject : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getCertificateSubject", b"()Ljavax/security/auth/x500/X500Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getCertificateSubject()>
pub fn KeyGenParameterSpec::certificate_subject(
  self : KeyGenParameterSpec,
) -> @JavaxSecurityAuthX500.X500Principal {
  let value = m_key_gen_parameter_spec__certificate_subject.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaxSecurityAuthX500.X500Principal::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @JavaxSecurityAuthX500.X500Principal::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec__digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getDigests", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getDigests()>
pub fn KeyGenParameterSpec::digests(
  self : KeyGenParameterSpec,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_gen_parameter_spec__digests.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec__encryption_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getEncryptionPaddings", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getEncryptionPaddings()>
pub fn KeyGenParameterSpec::encryption_paddings(
  self : KeyGenParameterSpec,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_gen_parameter_spec__encryption_paddings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec__is_device_properties_attestation_included : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isDevicePropertiesAttestationIncluded",
  b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isDevicePropertiesAttestationIncluded()>
pub fn KeyGenParameterSpec::is_device_properties_attestation_included(
  self : KeyGenParameterSpec,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_key_gen_parameter_spec__is_device_properties_attestation_included.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyGenParameterSpec::is_device_properties_attestation_included_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_gen_parameter_spec__is_digests_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isDigestsSpecified", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isDigestsSpecified()>
pub fn KeyGenParameterSpec::is_digests_specified(
  self : KeyGenParameterSpec,
) -> Bool {
  let value = m_key_gen_parameter_spec__is_digests_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_gen_parameter_spec__is_invalidated_by_biometric_enrollment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isInvalidatedByBiometricEnrollment",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isInvalidatedByBiometricEnrollment()>
pub fn KeyGenParameterSpec::is_invalidated_by_biometric_enrollment(
  self : KeyGenParameterSpec,
) -> Bool {
  let value = m_key_gen_parameter_spec__is_invalidated_by_biometric_enrollment.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_gen_parameter_spec__is_mgf1digests_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isMgf1DigestsSpecified", b"()Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isMgf1DigestsSpecified()>
pub fn KeyGenParameterSpec::is_mgf1digests_specified(
  self : KeyGenParameterSpec,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_key_gen_parameter_spec__is_mgf1digests_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyGenParameterSpec::is_mgf1digests_specified_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_key_gen_parameter_spec__is_randomized_encryption_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isRandomizedEncryptionRequired",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isRandomizedEncryptionRequired()>
pub fn KeyGenParameterSpec::is_randomized_encryption_required(
  self : KeyGenParameterSpec,
) -> Bool {
  let value = m_key_gen_parameter_spec__is_randomized_encryption_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_gen_parameter_spec__is_strong_box_backed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isStrongBoxBacked", b"()Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isStrongBoxBacked()>
pub fn KeyGenParameterSpec::is_strong_box_backed(
  self : KeyGenParameterSpec,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_gen_parameter_spec__is_strong_box_backed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyGenParameterSpec::is_strong_box_backed_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_gen_parameter_spec__is_unlocked_device_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isUnlockedDeviceRequired",
  b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isUnlockedDeviceRequired()>
pub fn KeyGenParameterSpec::is_unlocked_device_required(
  self : KeyGenParameterSpec,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_gen_parameter_spec__is_unlocked_device_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyGenParameterSpec::is_unlocked_device_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_gen_parameter_spec__is_user_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isUserAuthenticationRequired",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isUserAuthenticationRequired()>
pub fn KeyGenParameterSpec::is_user_authentication_required(
  self : KeyGenParameterSpec,
) -> Bool {
  let value = m_key_gen_parameter_spec__is_user_authentication_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_gen_parameter_spec__is_user_authentication_valid_while_on_body : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isUserAuthenticationValidWhileOnBody",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isUserAuthenticationValidWhileOnBody()>
pub fn KeyGenParameterSpec::is_user_authentication_valid_while_on_body(
  self : KeyGenParameterSpec,
) -> Bool {
  let value = m_key_gen_parameter_spec__is_user_authentication_valid_while_on_body.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_gen_parameter_spec__is_user_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isUserConfirmationRequired",
  b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isUserConfirmationRequired()>
pub fn KeyGenParameterSpec::is_user_confirmation_required(
  self : KeyGenParameterSpec,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_gen_parameter_spec__is_user_confirmation_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyGenParameterSpec::is_user_confirmation_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_gen_parameter_spec__is_user_presence_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"isUserPresenceRequired", b"()Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#isUserPresenceRequired()>
pub fn KeyGenParameterSpec::is_user_presence_required(
  self : KeyGenParameterSpec,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_gen_parameter_spec__is_user_presence_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyGenParameterSpec::is_user_presence_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_gen_parameter_spec__key_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getKeySize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getKeySize()>
pub fn KeyGenParameterSpec::key_size(self : KeyGenParameterSpec) -> Int32 {
  let value = m_key_gen_parameter_spec__key_size.invoke_i32_0(self.0)
  value
}

///|
let m_key_gen_parameter_spec__key_validity_for_consumption_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getKeyValidityForConsumptionEnd",
  b"()Ljava/util/Date;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getKeyValidityForConsumptionEnd()>
pub fn KeyGenParameterSpec::key_validity_for_consumption_end(
  self : KeyGenParameterSpec,
) -> @JavaUtil.Date? {
  let value = m_key_gen_parameter_spec__key_validity_for_consumption_end.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_gen_parameter_spec__key_validity_for_origination_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getKeyValidityForOriginationEnd",
  b"()Ljava/util/Date;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getKeyValidityForOriginationEnd()>
pub fn KeyGenParameterSpec::key_validity_for_origination_end(
  self : KeyGenParameterSpec,
) -> @JavaUtil.Date? {
  let value = m_key_gen_parameter_spec__key_validity_for_origination_end.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_gen_parameter_spec__key_validity_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getKeyValidityStart", b"()Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getKeyValidityStart()>
pub fn KeyGenParameterSpec::key_validity_start(
  self : KeyGenParameterSpec,
) -> @JavaUtil.Date? {
  let value = m_key_gen_parameter_spec__key_validity_start.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_gen_parameter_spec__keystore_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getKeystoreAlias", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getKeystoreAlias()>
pub fn KeyGenParameterSpec::keystore_alias(
  self : KeyGenParameterSpec,
) -> String {
  let value = m_key_gen_parameter_spec__keystore_alias.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_key_gen_parameter_spec__max_usage_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getMaxUsageCount", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getMaxUsageCount()>
pub fn KeyGenParameterSpec::max_usage_count(
  self : KeyGenParameterSpec,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_key_gen_parameter_spec__max_usage_count.invoke_i32_0(self.0)
  value
}

///|
pub fn KeyGenParameterSpec::max_usage_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_gen_parameter_spec__mgf1digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getMgf1Digests", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getMgf1Digests()>
pub fn KeyGenParameterSpec::mgf1digests(
  self : KeyGenParameterSpec,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_key_gen_parameter_spec__mgf1digests.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec::mgf1digests_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_key_gen_parameter_spec__purposes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getPurposes", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getPurposes()>
pub fn KeyGenParameterSpec::purposes(self : KeyGenParameterSpec) -> Int32 {
  let value = m_key_gen_parameter_spec__purposes.invoke_i32_0(self.0)
  value
}

///|
let m_key_gen_parameter_spec__signature_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getSignaturePaddings", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getSignaturePaddings()>
pub fn KeyGenParameterSpec::signature_paddings(
  self : KeyGenParameterSpec,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_gen_parameter_spec__signature_paddings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec__user_authentication_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getUserAuthenticationType",
  b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getUserAuthenticationType()>
pub fn KeyGenParameterSpec::user_authentication_type(
  self : KeyGenParameterSpec,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_key_gen_parameter_spec__user_authentication_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn KeyGenParameterSpec::user_authentication_type_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_key_gen_parameter_spec__user_authentication_validity_duration_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec", b"getUserAuthenticationValidityDurationSeconds",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec#getUserAuthenticationValidityDurationSeconds()>
pub fn KeyGenParameterSpec::user_authentication_validity_duration_seconds(
  self : KeyGenParameterSpec,
) -> Int32 {
  let value = m_key_gen_parameter_spec__user_authentication_validity_duration_seconds.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyGenParameterSpec::cast(
  obj : T,
) -> KeyGenParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
