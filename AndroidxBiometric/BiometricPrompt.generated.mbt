///|
/// A class that manages a system-provided biometric prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt>
/// java: androidx.biometric.BiometricPrompt
pub struct BiometricPrompt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt with fn from_jobject(obj) {
  BiometricPrompt(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt with fn static_class_name() {
  Some(b"androidx/biometric/BiometricPrompt")
}

///|
pub impl Eq for BiometricPrompt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricPrompt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricPrompt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricPrompt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricPrompt with Eq::{equal, not_equal}

///|
pub extend BiometricPrompt with Hash::{hash_combine, hash}

///|
pub extend BiometricPrompt with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricPrompt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricPrompt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricPrompt with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricPrompt {
  fn as_biometric_prompt(Self) -> BiometricPrompt
}

///|
pub impl IsBiometricPrompt for BiometricPrompt with fn as_biometric_prompt(self) {
  self
}

///|
pub extend BiometricPrompt with IsBiometricPrompt::{as_biometric_prompt}

///|
pub impl @JavaLang.IsObject for BiometricPrompt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricPrompt with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#AUTHENTICATION_RESULT_TYPE_BIOMETRIC>
pub const BiometricPrompt_AUTHENTICATION_RESULT_TYPE_BIOMETRIC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#AUTHENTICATION_RESULT_TYPE_DEVICE_CREDENTIAL>
pub const BiometricPrompt_AUTHENTICATION_RESULT_TYPE_DEVICE_CREDENTIAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#AUTHENTICATION_RESULT_TYPE_UNKNOWN>
pub const BiometricPrompt_AUTHENTICATION_RESULT_TYPE_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_CANCELED>
pub const BiometricPrompt_ERROR_CANCELED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_HW_NOT_PRESENT>
pub const BiometricPrompt_ERROR_HW_NOT_PRESENT : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_HW_UNAVAILABLE>
pub const BiometricPrompt_ERROR_HW_UNAVAILABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_LOCKOUT>
pub const BiometricPrompt_ERROR_LOCKOUT : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_LOCKOUT_PERMANENT>
pub const BiometricPrompt_ERROR_LOCKOUT_PERMANENT : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_NEGATIVE_BUTTON>
pub const BiometricPrompt_ERROR_NEGATIVE_BUTTON : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_NO_BIOMETRICS>
pub const BiometricPrompt_ERROR_NO_BIOMETRICS : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_NO_DEVICE_CREDENTIAL>
pub const BiometricPrompt_ERROR_NO_DEVICE_CREDENTIAL : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_NO_SPACE>
pub const BiometricPrompt_ERROR_NO_SPACE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_SECURITY_UPDATE_REQUIRED>
pub const BiometricPrompt_ERROR_SECURITY_UPDATE_REQUIRED : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_TIMEOUT>
pub const BiometricPrompt_ERROR_TIMEOUT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_UNABLE_TO_PROCESS>
pub const BiometricPrompt_ERROR_UNABLE_TO_PROCESS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_USER_CANCELED>
pub const BiometricPrompt_ERROR_USER_CANCELED : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#ERROR_VENDOR>
pub const BiometricPrompt_ERROR_VENDOR : Int32 = 8

///|
let m_biometric_prompt__authenticate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt", b"authenticate", b"(Landroidx/biometric/BiometricPrompt$PromptInfo;)V",
  false,
)

///|
/// Shows the biometric prompt to the user.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#authenticate(androidx.biometric.BiometricPrompt.PromptInfo)>
pub fn[T : IsBiometricPrompt_PromptInfo] BiometricPrompt::authenticate(
  self : BiometricPrompt,
  info : T,
) -> Unit {
  m_biometric_prompt__authenticate.invoke_void_obj(
    self.0,
    info.as_biometric_prompt_prompt_info().as_jobject(),
  )
}

///|
let m_biometric_prompt__authenticate_crypto_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt", b"authenticate", b"(Landroidx/biometric/BiometricPrompt$PromptInfo;Landroidx/biometric/BiometricPrompt$CryptoObject;)V",
  false,
)

///|
/// Shows the biometric prompt to the user.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#authenticate(androidx.biometric.BiometricPrompt.PromptInfo,%20androidx.biometric.BiometricPrompt.CryptoObject)>
pub fn[T0 : IsBiometricPrompt_PromptInfo, T1 : IsBiometricPrompt_CryptoObject] BiometricPrompt::authenticate_crypto_object(
  self : BiometricPrompt,
  info : T0,
  crypto : T1,
) -> Unit {
  m_biometric_prompt__authenticate_crypto_object.invoke_void_obj_obj(
    self.0,
    info.as_biometric_prompt_prompt_info().as_jobject(),
    crypto.as_biometric_prompt_crypto_object().as_jobject(),
  )
}

///|
let m_biometric_prompt__cancel_authentication : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt", b"cancelAuthentication", b"()V", false,
)

///|
/// Cancels the ongoing authentication session and dismisses the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#cancelAuthentication()>
pub fn BiometricPrompt::cancel_authentication(self : BiometricPrompt) -> Unit {
  m_biometric_prompt__cancel_authentication.invoke_void_0(self.0)
}

///|
let m_biometric_prompt__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt", b"<init>", b"(Landroidx/fragment/app/Fragment;Landroidx/biometric/BiometricPrompt$AuthenticationCallback;)V",
  false,
)

///|
/// Constructs a `BiometricPrompt`, which can be used to prompt the user to authenticate with a biometric such as fingerprint or face.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#BiometricPrompt(androidx.fragment.app.Fragment,%20androidx.biometric.BiometricPrompt.AuthenticationCallback)>
pub fn[
  T0 : @AndroidxFragmentApp.IsFragment,
  T1 : IsBiometricPrompt_AuthenticationCallback,
] BiometricPrompt::new(
  fragment : T0,
  callback : T1,
) -> BiometricPrompt {
  let args = m_biometric_prompt__new.borrow_args(2)
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback
    .as_biometric_prompt_authentication_callback()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_biometric_prompt__new.invoke_new(args)
  m_biometric_prompt__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BiometricPrompt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_biometric_prompt__new_executor_authentication_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt", b"<init>", b"(Landroidx/fragment/app/Fragment;Ljava/util/concurrent/Executor;Landroidx/biometric/BiometricPrompt$AuthenticationCallback;)V",
  false,
)

///|
/// Constructs a `BiometricPrompt`, which can be used to prompt the user to authenticate with a biometric such as fingerprint or face.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#BiometricPrompt(androidx.fragment.app.Fragment,%20java.util.concurrent.Executor,%20androidx.biometric.BiometricPrompt.AuthenticationCallback)>
pub fn[
  T0 : @AndroidxFragmentApp.IsFragment,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsBiometricPrompt_AuthenticationCallback,
] BiometricPrompt::new_executor_authentication_callback(
  fragment : T0,
  executor : T1,
  callback : T2,
) -> BiometricPrompt {
  let args = m_biometric_prompt__new_executor_authentication_callback.borrow_args(
    3,
  )
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback
    .as_biometric_prompt_authentication_callback()
    .as_jobject()
  args.set_obj(2, held2)
  let made = m_biometric_prompt__new_executor_authentication_callback.invoke_new(
    args,
  )
  m_biometric_prompt__new_executor_authentication_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => BiometricPrompt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_biometric_prompt__new_fragment_activity_authentication_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt", b"<init>", b"(Landroidx/fragment/app/FragmentActivity;Landroidx/biometric/BiometricPrompt$AuthenticationCallback;)V",
  false,
)

///|
/// Constructs a `BiometricPrompt`, which can be used to prompt the user to authenticate with a biometric such as fingerprint or face.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#BiometricPrompt(androidx.fragment.app.FragmentActivity,%20androidx.biometric.BiometricPrompt.AuthenticationCallback)>
pub fn[
  T0 : @AndroidxFragmentApp.IsFragmentActivity,
  T1 : IsBiometricPrompt_AuthenticationCallback,
] BiometricPrompt::new_fragment_activity_authentication_callback(
  activity : T0,
  callback : T1,
) -> BiometricPrompt {
  let args = m_biometric_prompt__new_fragment_activity_authentication_callback.borrow_args(
    2,
  )
  let held0 = activity.as_fragment_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback
    .as_biometric_prompt_authentication_callback()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_biometric_prompt__new_fragment_activity_authentication_callback.invoke_new(
    args,
  )
  m_biometric_prompt__new_fragment_activity_authentication_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BiometricPrompt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_biometric_prompt__new_fragment_activity_executor_authentication_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt", b"<init>", b"(Landroidx/fragment/app/FragmentActivity;Ljava/util/concurrent/Executor;Landroidx/biometric/BiometricPrompt$AuthenticationCallback;)V",
  false,
)

///|
/// Constructs a `BiometricPrompt`, which can be used to prompt the user to authenticate with a biometric such as fingerprint or face.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt#BiometricPrompt(androidx.fragment.app.FragmentActivity,%20java.util.concurrent.Executor,%20androidx.biometric.BiometricPrompt.AuthenticationCallback)>
pub fn[
  T0 : @AndroidxFragmentApp.IsFragmentActivity,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsBiometricPrompt_AuthenticationCallback,
] BiometricPrompt::new_fragment_activity_executor_authentication_callback(
  activity : T0,
  executor : T1,
  callback : T2,
) -> BiometricPrompt {
  let args = m_biometric_prompt__new_fragment_activity_executor_authentication_callback.borrow_args(
    3,
  )
  let held0 = activity.as_fragment_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback
    .as_biometric_prompt_authentication_callback()
    .as_jobject()
  args.set_obj(2, held2)
  let made = m_biometric_prompt__new_fragment_activity_executor_authentication_callback.invoke_new(
    args,
  )
  m_biometric_prompt__new_fragment_activity_executor_authentication_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => BiometricPrompt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt::cast(
  obj : T,
) -> BiometricPrompt? {
  @JniRuntime.cast(obj.as_jobject())
}
