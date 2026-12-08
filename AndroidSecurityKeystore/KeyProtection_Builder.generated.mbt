///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder>
/// java: android.security.keystore.KeyProtection$Builder
pub struct KeyProtection_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyProtection_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyProtection_Builder with fn from_jobject(
  obj,
) {
  KeyProtection_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyProtection_Builder with fn static_class_name() {
  Some(b"android/security/keystore/KeyProtection$Builder")
}

///|
pub impl Eq for KeyProtection_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyProtection_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyProtection_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyProtection_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyProtection_Builder with Eq::{equal, not_equal}

///|
pub extend KeyProtection_Builder with Hash::{hash_combine, hash}

///|
pub extend KeyProtection_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyProtection_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyProtection_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyProtection_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyProtection_Builder {
  fn as_key_protection_builder(Self) -> KeyProtection_Builder
}

///|
pub impl IsKeyProtection_Builder for KeyProtection_Builder with fn as_key_protection_builder(
  self,
) {
  self
}

///|
pub extend KeyProtection_Builder with IsKeyProtection_Builder::{
  as_key_protection_builder,
}

///|
pub impl @JavaLang.IsObject for KeyProtection_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyProtection_Builder with @JavaLang.IsObject::{as_object}

///|
let m_key_protection_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"build", b"()Landroid/security/keystore/KeyProtection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#build()>
pub fn KeyProtection_Builder::build(
  self : KeyProtection_Builder,
) -> KeyProtection {
  let value = m_key_protection_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#Builder(int)>
pub fn KeyProtection_Builder::new(purposes : Int32) -> KeyProtection_Builder {
  let made = m_key_protection_builder__new.invoke_new_i32(purposes)
  match made {
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_protection_builder__set_block_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setBlockModes", b"([Ljava/lang/String;)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setBlockModes(java.lang.String[])>
pub fn KeyProtection_Builder::set_block_modes(
  self : KeyProtection_Builder,
  block_modes : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_block_modes.invoke_obj_obj(
    self.0,
    block_modes.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setDigests", b"([Ljava/lang/String;)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setDigests(java.lang.String[])>
pub fn KeyProtection_Builder::set_digests(
  self : KeyProtection_Builder,
  digests : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_digests.invoke_obj_obj(
    self.0,
    digests.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_encryption_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setEncryptionPaddings", b"([Ljava/lang/String;)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setEncryptionPaddings(java.lang.String[])>
pub fn KeyProtection_Builder::set_encryption_paddings(
  self : KeyProtection_Builder,
  paddings : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_encryption_paddings.invoke_obj_obj(
    self.0,
    paddings.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_invalidated_by_biometric_enrollment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setInvalidatedByBiometricEnrollment",
  b"(Z)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setInvalidatedByBiometricEnrollment(boolean)>
pub fn KeyProtection_Builder::set_invalidated_by_biometric_enrollment(
  self : KeyProtection_Builder,
  invalidate_key : Bool,
) -> KeyProtection_Builder {
  let args = m_key_protection_builder__set_invalidated_by_biometric_enrollment.borrow_args(
    1,
  )
  args.set_bool(0, invalidate_key)
  let value = m_key_protection_builder__set_invalidated_by_biometric_enrollment.invoke_obj(
    self.0,
    args,
  )
  m_key_protection_builder__set_invalidated_by_biometric_enrollment.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_is_strong_box_backed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setIsStrongBoxBacked", b"(Z)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setIsStrongBoxBacked(boolean)>
pub fn KeyProtection_Builder::set_is_strong_box_backed(
  self : KeyProtection_Builder,
  is_strong_box_backed : Bool,
) -> KeyProtection_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_key_protection_builder__set_is_strong_box_backed.borrow_args(1)
  args.set_bool(0, is_strong_box_backed)
  let value = m_key_protection_builder__set_is_strong_box_backed.invoke_obj(
    self.0,
    args,
  )
  m_key_protection_builder__set_is_strong_box_backed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyProtection_Builder::set_is_strong_box_backed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_protection_builder__set_key_validity_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setKeyValidityEnd", b"(Ljava/util/Date;)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setKeyValidityEnd(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyProtection_Builder::set_key_validity_end(
  self : KeyProtection_Builder,
  end_date : T,
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_key_validity_end.invoke_obj_obj(
    self.0,
    end_date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_key_validity_for_consumption_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setKeyValidityForConsumptionEnd",
  b"(Ljava/util/Date;)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setKeyValidityForConsumptionEnd(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyProtection_Builder::set_key_validity_for_consumption_end(
  self : KeyProtection_Builder,
  end_date : T,
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_key_validity_for_consumption_end.invoke_obj_obj(
    self.0,
    end_date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_key_validity_for_origination_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setKeyValidityForOriginationEnd",
  b"(Ljava/util/Date;)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setKeyValidityForOriginationEnd(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyProtection_Builder::set_key_validity_for_origination_end(
  self : KeyProtection_Builder,
  end_date : T,
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_key_validity_for_origination_end.invoke_obj_obj(
    self.0,
    end_date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_key_validity_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setKeyValidityStart", b"(Ljava/util/Date;)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setKeyValidityStart(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] KeyProtection_Builder::set_key_validity_start(
  self : KeyProtection_Builder,
  start_date : T,
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_key_validity_start.invoke_obj_obj(
    self.0,
    start_date.as_date().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_max_usage_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setMaxUsageCount", b"(I)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setMaxUsageCount(int)>
pub fn KeyProtection_Builder::set_max_usage_count(
  self : KeyProtection_Builder,
  max_usage_count : Int32,
) -> KeyProtection_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_key_protection_builder__set_max_usage_count.invoke_obj_i32(
    self.0,
    max_usage_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyProtection_Builder::set_max_usage_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_protection_builder__set_mgf1digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setMgf1Digests", b"([Ljava/lang/String;)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setMgf1Digests(java.lang.String[])>
pub fn KeyProtection_Builder::set_mgf1digests(
  self : KeyProtection_Builder,
  mgf1digests : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> KeyProtection_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match mgf1digests {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_key_protection_builder__set_mgf1digests.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyProtection_Builder::set_mgf1digests_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_key_protection_builder__set_randomized_encryption_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setRandomizedEncryptionRequired",
  b"(Z)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setRandomizedEncryptionRequired(boolean)>
pub fn KeyProtection_Builder::set_randomized_encryption_required(
  self : KeyProtection_Builder,
  required : Bool,
) -> KeyProtection_Builder {
  let args = m_key_protection_builder__set_randomized_encryption_required.borrow_args(
    1,
  )
  args.set_bool(0, required)
  let value = m_key_protection_builder__set_randomized_encryption_required.invoke_obj(
    self.0,
    args,
  )
  m_key_protection_builder__set_randomized_encryption_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_signature_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setSignaturePaddings", b"([Ljava/lang/String;)Landroid/security/keystore/KeyProtection$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setSignaturePaddings(java.lang.String[])>
pub fn KeyProtection_Builder::set_signature_paddings(
  self : KeyProtection_Builder,
  paddings : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_signature_paddings.invoke_obj_obj(
    self.0,
    paddings.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_unlocked_device_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setUnlockedDeviceRequired",
  b"(Z)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setUnlockedDeviceRequired(boolean)>
pub fn KeyProtection_Builder::set_unlocked_device_required(
  self : KeyProtection_Builder,
  unlocked_device_required : Bool,
) -> KeyProtection_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_key_protection_builder__set_unlocked_device_required.borrow_args(
    1,
  )
  args.set_bool(0, unlocked_device_required)
  let value = m_key_protection_builder__set_unlocked_device_required.invoke_obj(
    self.0,
    args,
  )
  m_key_protection_builder__set_unlocked_device_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyProtection_Builder::set_unlocked_device_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_protection_builder__set_user_authentication_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setUserAuthenticationParameters",
  b"(II)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setUserAuthenticationParameters(int,%20int)>
pub fn KeyProtection_Builder::set_user_authentication_parameters(
  self : KeyProtection_Builder,
  timeout : Int32,
  type_ : Int32,
) -> KeyProtection_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_key_protection_builder__set_user_authentication_parameters.invoke_obj_i32_i32(
    self.0,
    timeout,
    type_,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyProtection_Builder::set_user_authentication_parameters_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_key_protection_builder__set_user_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setUserAuthenticationRequired",
  b"(Z)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setUserAuthenticationRequired(boolean)>
pub fn KeyProtection_Builder::set_user_authentication_required(
  self : KeyProtection_Builder,
  required : Bool,
) -> KeyProtection_Builder {
  let args = m_key_protection_builder__set_user_authentication_required.borrow_args(
    1,
  )
  args.set_bool(0, required)
  let value = m_key_protection_builder__set_user_authentication_required.invoke_obj(
    self.0,
    args,
  )
  m_key_protection_builder__set_user_authentication_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_user_authentication_valid_while_on_body : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setUserAuthenticationValidWhileOnBody",
  b"(Z)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setUserAuthenticationValidWhileOnBody(boolean)>
pub fn KeyProtection_Builder::set_user_authentication_valid_while_on_body(
  self : KeyProtection_Builder,
  remains_valid : Bool,
) -> KeyProtection_Builder {
  let args = m_key_protection_builder__set_user_authentication_valid_while_on_body.borrow_args(
    1,
  )
  args.set_bool(0, remains_valid)
  let value = m_key_protection_builder__set_user_authentication_valid_while_on_body.invoke_obj(
    self.0,
    args,
  )
  m_key_protection_builder__set_user_authentication_valid_while_on_body.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_user_authentication_validity_duration_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setUserAuthenticationValidityDurationSeconds",
  b"(I)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setUserAuthenticationValidityDurationSeconds(int)>
pub fn KeyProtection_Builder::set_user_authentication_validity_duration_seconds(
  self : KeyProtection_Builder,
  seconds : Int32,
) -> KeyProtection_Builder {
  let value = m_key_protection_builder__set_user_authentication_validity_duration_seconds.invoke_obj_i32(
    self.0,
    seconds,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
let m_key_protection_builder__set_user_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setUserConfirmationRequired",
  b"(Z)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setUserConfirmationRequired(boolean)>
pub fn KeyProtection_Builder::set_user_confirmation_required(
  self : KeyProtection_Builder,
  required : Bool,
) -> KeyProtection_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_key_protection_builder__set_user_confirmation_required.borrow_args(
    1,
  )
  args.set_bool(0, required)
  let value = m_key_protection_builder__set_user_confirmation_required.invoke_obj(
    self.0,
    args,
  )
  m_key_protection_builder__set_user_confirmation_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyProtection_Builder::set_user_confirmation_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_protection_builder__set_user_presence_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection$Builder", b"setUserPresenceRequired",
  b"(Z)Landroid/security/keystore/KeyProtection$Builder;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection.Builder#setUserPresenceRequired(boolean)>
pub fn KeyProtection_Builder::set_user_presence_required(
  self : KeyProtection_Builder,
  required : Bool,
) -> KeyProtection_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_key_protection_builder__set_user_presence_required.borrow_args(1)
  args.set_bool(0, required)
  let value = m_key_protection_builder__set_user_presence_required.invoke_obj(
    self.0,
    args,
  )
  m_key_protection_builder__set_user_presence_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      KeyProtection_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyProtection_Builder::from_jobject(obj)
  }
}

///|
pub fn KeyProtection_Builder::set_user_presence_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyProtection_Builder::cast(
  obj : T,
) -> KeyProtection_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
