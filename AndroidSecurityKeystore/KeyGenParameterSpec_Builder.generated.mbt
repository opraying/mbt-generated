///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder>
/// java: android.security.keystore.KeyGenParameterSpec$Builder
pub struct KeyGenParameterSpec_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyGenParameterSpec_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyGenParameterSpec_Builder with fn from_jobject(
  obj,
) {
  KeyGenParameterSpec_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyGenParameterSpec_Builder with fn static_class_name() {
  Some(b"android/security/keystore/KeyGenParameterSpec$Builder")
}

///|
pub impl Eq for KeyGenParameterSpec_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyGenParameterSpec_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyGenParameterSpec_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyGenParameterSpec_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyGenParameterSpec_Builder with Eq::{equal, not_equal}

///|
pub extend KeyGenParameterSpec_Builder with Hash::{hash_combine, hash}

///|
pub extend KeyGenParameterSpec_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyGenParameterSpec_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyGenParameterSpec_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyGenParameterSpec_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyGenParameterSpec_Builder {
  fn as_key_gen_parameter_spec_builder(Self) -> KeyGenParameterSpec_Builder
}

///|
pub impl IsKeyGenParameterSpec_Builder for KeyGenParameterSpec_Builder with fn as_key_gen_parameter_spec_builder(
  self,
) {
  self
}

///|
pub extend KeyGenParameterSpec_Builder with IsKeyGenParameterSpec_Builder::{
  as_key_gen_parameter_spec_builder,
}

///|
pub impl @JavaLang.IsObject for KeyGenParameterSpec_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyGenParameterSpec_Builder with @JavaLang.IsObject::{as_object}

///|
let m_key_gen_parameter_spec_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"build", b"()Landroid/security/keystore/KeyGenParameterSpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#build()>
pub fn KeyGenParameterSpec_Builder::build(
  self : KeyGenParameterSpec_Builder,
) -> KeyGenParameterSpec {
  let value = m_key_gen_parameter_spec_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"<init>", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#Builder(java.lang.String,%20int)>
pub fn KeyGenParameterSpec_Builder::new(
  keystore_alias : String,
  purposes : Int32,
) -> KeyGenParameterSpec_Builder {
  let args = m_key_gen_parameter_spec_builder__new.borrow_args(2)
  args.set_string(0, keystore_alias)
  args.set_i32(1, purposes)
  let made = m_key_gen_parameter_spec_builder__new.invoke_new(args)
  args.drop_locals()
  m_key_gen_parameter_spec_builder__new.release_args()
  match made {
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_gen_parameter_spec_builder__set_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setAlgorithmParameterSpec",
  b"(Ljava/security/spec/AlgorithmParameterSpec;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setAlgorithmParameterSpec(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] KeyGenParameterSpec_Builder::set_algorithm_parameter_spec(
  self : KeyGenParameterSpec_Builder,
  spec : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_algorithm_parameter_spec.invoke_obj_obj(
    self.0,
    spec.as_algorithm_parameter_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_attest_key_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setAttestKeyAlias",
  b"(Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setAttestKeyAlias(java.lang.String)>
pub fn KeyGenParameterSpec_Builder::set_attest_key_alias(
  self : KeyGenParameterSpec_Builder,
  attest_key_alias : String?,
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_key_gen_parameter_spec_builder__set_attest_key_alias.borrow_args(
    1,
  )
  args.set_string_opt(0, attest_key_alias)
  let value = m_key_gen_parameter_spec_builder__set_attest_key_alias.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_key_gen_parameter_spec_builder__set_attest_key_alias.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_attest_key_alias_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_gen_parameter_spec_builder__set_attestation_challenge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setAttestationChallenge",
  b"([B)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setAttestationChallenge(byte[])>
pub fn KeyGenParameterSpec_Builder::set_attestation_challenge(
  self : KeyGenParameterSpec_Builder,
  attestation_challenge : @JniRuntime.JByteArray,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_attestation_challenge.invoke_obj_obj(
    self.0,
    attestation_challenge.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_block_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setBlockModes", b"([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setBlockModes(java.lang.String[])>
pub fn KeyGenParameterSpec_Builder::set_block_modes(
  self : KeyGenParameterSpec_Builder,
  block_modes : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_block_modes.invoke_obj_obj(
    self.0,
    block_modes.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_certificate_not_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setCertificateNotAfter",
  b"(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setCertificateNotAfter(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyGenParameterSpec_Builder::set_certificate_not_after(
  self : KeyGenParameterSpec_Builder,
  date : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_certificate_not_after.invoke_obj_obj(
    self.0,
    date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_certificate_not_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setCertificateNotBefore",
  b"(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setCertificateNotBefore(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyGenParameterSpec_Builder::set_certificate_not_before(
  self : KeyGenParameterSpec_Builder,
  date : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_certificate_not_before.invoke_obj_obj(
    self.0,
    date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_certificate_serial_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setCertificateSerialNumber",
  b"(Ljava/math/BigInteger;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setCertificateSerialNumber(java.math.BigInteger)>
pub fn[T : @JavaMath.IsBigInteger] KeyGenParameterSpec_Builder::set_certificate_serial_number(
  self : KeyGenParameterSpec_Builder,
  serial_number : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_certificate_serial_number.invoke_obj_obj(
    self.0,
    serial_number.as_big_integer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_certificate_subject : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setCertificateSubject",
  b"(Ljavax/security/auth/x500/X500Principal;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setCertificateSubject(javax.security.auth.x500.X500Principal)>
pub fn[T : @JavaxSecurityAuthX500.IsX500Principal] KeyGenParameterSpec_Builder::set_certificate_subject(
  self : KeyGenParameterSpec_Builder,
  subject : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_certificate_subject.invoke_obj_obj(
    self.0,
    subject.as_x500principal().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_device_properties_attestation_included : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setDevicePropertiesAttestationIncluded",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setDevicePropertiesAttestationIncluded(boolean)>
pub fn KeyGenParameterSpec_Builder::set_device_properties_attestation_included(
  self : KeyGenParameterSpec_Builder,
  device_properties_attestation_included : Bool,
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_key_gen_parameter_spec_builder__set_device_properties_attestation_included.borrow_args(
    1,
  )
  args.set_bool(0, device_properties_attestation_included)
  let value = m_key_gen_parameter_spec_builder__set_device_properties_attestation_included.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_device_properties_attestation_included.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_device_properties_attestation_included_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_gen_parameter_spec_builder__set_digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setDigests", b"([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setDigests(java.lang.String[])>
pub fn KeyGenParameterSpec_Builder::set_digests(
  self : KeyGenParameterSpec_Builder,
  digests : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_digests.invoke_obj_obj(
    self.0,
    digests.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_encryption_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setEncryptionPaddings",
  b"([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setEncryptionPaddings(java.lang.String[])>
pub fn KeyGenParameterSpec_Builder::set_encryption_paddings(
  self : KeyGenParameterSpec_Builder,
  paddings : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_encryption_paddings.invoke_obj_obj(
    self.0,
    paddings.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_invalidated_by_biometric_enrollment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setInvalidatedByBiometricEnrollment",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setInvalidatedByBiometricEnrollment(boolean)>
pub fn KeyGenParameterSpec_Builder::set_invalidated_by_biometric_enrollment(
  self : KeyGenParameterSpec_Builder,
  invalidate_key : Bool,
) -> KeyGenParameterSpec_Builder {
  let args = m_key_gen_parameter_spec_builder__set_invalidated_by_biometric_enrollment.borrow_args(
    1,
  )
  args.set_bool(0, invalidate_key)
  let value = m_key_gen_parameter_spec_builder__set_invalidated_by_biometric_enrollment.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_invalidated_by_biometric_enrollment.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_is_strong_box_backed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setIsStrongBoxBacked",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setIsStrongBoxBacked(boolean)>
pub fn KeyGenParameterSpec_Builder::set_is_strong_box_backed(
  self : KeyGenParameterSpec_Builder,
  is_strong_box_backed : Bool,
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_key_gen_parameter_spec_builder__set_is_strong_box_backed.borrow_args(
    1,
  )
  args.set_bool(0, is_strong_box_backed)
  let value = m_key_gen_parameter_spec_builder__set_is_strong_box_backed.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_is_strong_box_backed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_is_strong_box_backed_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_gen_parameter_spec_builder__set_key_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setKeySize", b"(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setKeySize(int)>
pub fn KeyGenParameterSpec_Builder::set_key_size(
  self : KeyGenParameterSpec_Builder,
  key_size : Int32,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_key_size.invoke_obj_i32(
    self.0,
    key_size,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_key_validity_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setKeyValidityEnd",
  b"(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setKeyValidityEnd(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyGenParameterSpec_Builder::set_key_validity_end(
  self : KeyGenParameterSpec_Builder,
  end_date : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_key_validity_end.invoke_obj_obj(
    self.0,
    end_date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_key_validity_for_consumption_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setKeyValidityForConsumptionEnd",
  b"(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setKeyValidityForConsumptionEnd(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyGenParameterSpec_Builder::set_key_validity_for_consumption_end(
  self : KeyGenParameterSpec_Builder,
  end_date : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_key_validity_for_consumption_end.invoke_obj_obj(
    self.0,
    end_date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_key_validity_for_origination_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setKeyValidityForOriginationEnd",
  b"(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setKeyValidityForOriginationEnd(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyGenParameterSpec_Builder::set_key_validity_for_origination_end(
  self : KeyGenParameterSpec_Builder,
  end_date : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_key_validity_for_origination_end.invoke_obj_obj(
    self.0,
    end_date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_key_validity_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setKeyValidityStart",
  b"(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setKeyValidityStart(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyGenParameterSpec_Builder::set_key_validity_start(
  self : KeyGenParameterSpec_Builder,
  start_date : T,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_key_validity_start.invoke_obj_obj(
    self.0,
    start_date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_max_usage_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setMaxUsageCount",
  b"(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setMaxUsageCount(int)>
pub fn KeyGenParameterSpec_Builder::set_max_usage_count(
  self : KeyGenParameterSpec_Builder,
  max_usage_count : Int32,
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_key_gen_parameter_spec_builder__set_max_usage_count.invoke_obj_i32(
    self.0,
    max_usage_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_max_usage_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_gen_parameter_spec_builder__set_mgf1digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setMgf1Digests", b"([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setMgf1Digests(java.lang.String[])>
pub fn KeyGenParameterSpec_Builder::set_mgf1digests(
  self : KeyGenParameterSpec_Builder,
  mgf1digests : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_key_gen_parameter_spec_builder__set_mgf1digests.invoke_obj_obj(
    self.0,
    mgf1digests.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_mgf1digests_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_key_gen_parameter_spec_builder__set_randomized_encryption_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setRandomizedEncryptionRequired",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setRandomizedEncryptionRequired(boolean)>
pub fn KeyGenParameterSpec_Builder::set_randomized_encryption_required(
  self : KeyGenParameterSpec_Builder,
  required : Bool,
) -> KeyGenParameterSpec_Builder {
  let args = m_key_gen_parameter_spec_builder__set_randomized_encryption_required.borrow_args(
    1,
  )
  args.set_bool(0, required)
  let value = m_key_gen_parameter_spec_builder__set_randomized_encryption_required.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_randomized_encryption_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_signature_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setSignaturePaddings",
  b"([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setSignaturePaddings(java.lang.String[])>
pub fn KeyGenParameterSpec_Builder::set_signature_paddings(
  self : KeyGenParameterSpec_Builder,
  paddings : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_signature_paddings.invoke_obj_obj(
    self.0,
    paddings.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_unlocked_device_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setUnlockedDeviceRequired",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setUnlockedDeviceRequired(boolean)>
pub fn KeyGenParameterSpec_Builder::set_unlocked_device_required(
  self : KeyGenParameterSpec_Builder,
  unlocked_device_required : Bool,
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_key_gen_parameter_spec_builder__set_unlocked_device_required.borrow_args(
    1,
  )
  args.set_bool(0, unlocked_device_required)
  let value = m_key_gen_parameter_spec_builder__set_unlocked_device_required.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_unlocked_device_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_unlocked_device_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_gen_parameter_spec_builder__set_user_authentication_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setUserAuthenticationParameters",
  b"(II)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setUserAuthenticationParameters(int,%20int)>
pub fn KeyGenParameterSpec_Builder::set_user_authentication_parameters(
  self : KeyGenParameterSpec_Builder,
  timeout : Int32,
  type_ : Int32,
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_key_gen_parameter_spec_builder__set_user_authentication_parameters.invoke_obj_i32_i32(
    self.0,
    timeout,
    type_,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_user_authentication_parameters_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_key_gen_parameter_spec_builder__set_user_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setUserAuthenticationRequired",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setUserAuthenticationRequired(boolean)>
pub fn KeyGenParameterSpec_Builder::set_user_authentication_required(
  self : KeyGenParameterSpec_Builder,
  required : Bool,
) -> KeyGenParameterSpec_Builder {
  let args = m_key_gen_parameter_spec_builder__set_user_authentication_required.borrow_args(
    1,
  )
  args.set_bool(0, required)
  let value = m_key_gen_parameter_spec_builder__set_user_authentication_required.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_user_authentication_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_user_authentication_valid_while_on_body : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setUserAuthenticationValidWhileOnBody",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setUserAuthenticationValidWhileOnBody(boolean)>
pub fn KeyGenParameterSpec_Builder::set_user_authentication_valid_while_on_body(
  self : KeyGenParameterSpec_Builder,
  remains_valid : Bool,
) -> KeyGenParameterSpec_Builder {
  let args = m_key_gen_parameter_spec_builder__set_user_authentication_valid_while_on_body.borrow_args(
    1,
  )
  args.set_bool(0, remains_valid)
  let value = m_key_gen_parameter_spec_builder__set_user_authentication_valid_while_on_body.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_user_authentication_valid_while_on_body.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_user_authentication_validity_duration_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setUserAuthenticationValidityDurationSeconds",
  b"(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setUserAuthenticationValidityDurationSeconds(int)>
pub fn KeyGenParameterSpec_Builder::set_user_authentication_validity_duration_seconds(
  self : KeyGenParameterSpec_Builder,
  seconds : Int32,
) -> KeyGenParameterSpec_Builder {
  let value = m_key_gen_parameter_spec_builder__set_user_authentication_validity_duration_seconds.invoke_obj_i32(
    self.0,
    seconds,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
let m_key_gen_parameter_spec_builder__set_user_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setUserConfirmationRequired",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setUserConfirmationRequired(boolean)>
pub fn KeyGenParameterSpec_Builder::set_user_confirmation_required(
  self : KeyGenParameterSpec_Builder,
  required : Bool,
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_key_gen_parameter_spec_builder__set_user_confirmation_required.borrow_args(
    1,
  )
  args.set_bool(0, required)
  let value = m_key_gen_parameter_spec_builder__set_user_confirmation_required.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_user_confirmation_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_user_confirmation_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_gen_parameter_spec_builder__set_user_presence_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyGenParameterSpec$Builder", b"setUserPresenceRequired",
  b"(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder#setUserPresenceRequired(boolean)>
pub fn KeyGenParameterSpec_Builder::set_user_presence_required(
  self : KeyGenParameterSpec_Builder,
  required : Bool,
) -> KeyGenParameterSpec_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_key_gen_parameter_spec_builder__set_user_presence_required.borrow_args(
    1,
  )
  args.set_bool(0, required)
  let value = m_key_gen_parameter_spec_builder__set_user_presence_required.invoke_obj(
    self.0,
    args,
  )
  m_key_gen_parameter_spec_builder__set_user_presence_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyGenParameterSpec_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyGenParameterSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyGenParameterSpec_Builder::set_user_presence_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyGenParameterSpec_Builder::cast(
  obj : T,
) -> KeyGenParameterSpec_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
