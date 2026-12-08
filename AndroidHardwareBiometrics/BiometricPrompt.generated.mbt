///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt>
/// java: android.hardware.biometrics.BiometricPrompt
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
  Some(b"android/hardware/biometrics/BiometricPrompt")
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
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#AUTHENTICATION_RESULT_TYPE_BIOMETRIC>
pub const BiometricPrompt_AUTHENTICATION_RESULT_TYPE_BIOMETRIC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#AUTHENTICATION_RESULT_TYPE_DEVICE_CREDENTIAL>
pub const BiometricPrompt_AUTHENTICATION_RESULT_TYPE_DEVICE_CREDENTIAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ACQUIRED_GOOD>
pub const BiometricPrompt_BIOMETRIC_ACQUIRED_GOOD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ACQUIRED_IMAGER_DIRTY>
pub const BiometricPrompt_BIOMETRIC_ACQUIRED_IMAGER_DIRTY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ACQUIRED_INSUFFICIENT>
pub const BiometricPrompt_BIOMETRIC_ACQUIRED_INSUFFICIENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ACQUIRED_PARTIAL>
pub const BiometricPrompt_BIOMETRIC_ACQUIRED_PARTIAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ACQUIRED_TOO_FAST>
pub const BiometricPrompt_BIOMETRIC_ACQUIRED_TOO_FAST : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ACQUIRED_TOO_SLOW>
pub const BiometricPrompt_BIOMETRIC_ACQUIRED_TOO_SLOW : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_CANCELED>
pub const BiometricPrompt_BIOMETRIC_ERROR_CANCELED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_HW_NOT_PRESENT>
pub const BiometricPrompt_BIOMETRIC_ERROR_HW_NOT_PRESENT : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_HW_UNAVAILABLE>
pub const BiometricPrompt_BIOMETRIC_ERROR_HW_UNAVAILABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_LOCKOUT>
pub const BiometricPrompt_BIOMETRIC_ERROR_LOCKOUT : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_LOCKOUT_PERMANENT>
pub const BiometricPrompt_BIOMETRIC_ERROR_LOCKOUT_PERMANENT : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_NO_BIOMETRICS>
pub const BiometricPrompt_BIOMETRIC_ERROR_NO_BIOMETRICS : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_NO_DEVICE_CREDENTIAL>
pub const BiometricPrompt_BIOMETRIC_ERROR_NO_DEVICE_CREDENTIAL : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_NO_SPACE>
pub const BiometricPrompt_BIOMETRIC_ERROR_NO_SPACE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED>
pub const BiometricPrompt_BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_TIMEOUT>
pub const BiometricPrompt_BIOMETRIC_ERROR_TIMEOUT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_UNABLE_TO_PROCESS>
pub const BiometricPrompt_BIOMETRIC_ERROR_UNABLE_TO_PROCESS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_USER_CANCELED>
pub const BiometricPrompt_BIOMETRIC_ERROR_USER_CANCELED : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_ERROR_VENDOR>
pub const BiometricPrompt_BIOMETRIC_ERROR_VENDOR : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#BIOMETRIC_NO_AUTHENTICATION>
pub const BiometricPrompt_BIOMETRIC_NO_AUTHENTICATION : Int64 = -1L

///|
let m_biometric_prompt__allowed_authenticators : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getAllowedAuthenticators", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getAllowedAuthenticators()>
pub fn BiometricPrompt::allowed_authenticators(
  self : BiometricPrompt,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_prompt__allowed_authenticators.invoke_i32_0(self.0)
  value
}

///|
pub fn BiometricPrompt::allowed_authenticators_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_prompt__authenticate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"authenticate", b"(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#authenticate(android.os.CancellationSignal,%20java.util.concurrent.Executor,%20android.hardware.biometrics.BiometricPrompt.AuthenticationCallback)>
pub fn[
  T0 : @AndroidOs.IsCancellationSignal,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsBiometricPrompt_AuthenticationCallback,
] BiometricPrompt::authenticate(
  self : BiometricPrompt,
  cancel : T0,
  executor : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_biometric_prompt__authenticate.borrow_args(3)
  let held0 = cancel.as_cancellation_signal().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback
    .as_biometric_prompt_authentication_callback()
    .as_jobject()
  args.set_obj(2, held2)
  m_biometric_prompt__authenticate.invoke_void(self.0, args)
  m_biometric_prompt__authenticate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn BiometricPrompt::authenticate_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt__authenticate_crypto_object_cancellation_signal_executor_authentication_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"authenticate", b"(Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#authenticate(android.hardware.biometrics.BiometricPrompt.CryptoObject,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20android.hardware.biometrics.BiometricPrompt.AuthenticationCallback)>
pub fn[
  T0 : IsBiometricPrompt_CryptoObject,
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsBiometricPrompt_AuthenticationCallback,
] BiometricPrompt::authenticate_crypto_object_cancellation_signal_executor_authentication_callback(
  self : BiometricPrompt,
  crypto : T0,
  cancel : T1,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_biometric_prompt__authenticate_crypto_object_cancellation_signal_executor_authentication_callback.borrow_args(
    4,
  )
  let held0 = crypto.as_biometric_prompt_crypto_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = cancel.as_cancellation_signal().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback
    .as_biometric_prompt_authentication_callback()
    .as_jobject()
  args.set_obj(3, held3)
  m_biometric_prompt__authenticate_crypto_object_cancellation_signal_executor_authentication_callback.invoke_void(
    self.0,
    args,
  )
  m_biometric_prompt__authenticate_crypto_object_cancellation_signal_executor_authentication_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn BiometricPrompt::authenticate_crypto_object_cancellation_signal_executor_authentication_callback_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt__content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getContentView", b"()Landroid/hardware/biometrics/PromptContentView;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getContentView()>
pub fn BiometricPrompt::content_view(
  self : BiometricPrompt,
) -> PromptContentView? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_prompt__content_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PromptContentView::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt::content_view_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getDescription()>
pub fn BiometricPrompt::description(
  self : BiometricPrompt,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_prompt__description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt::description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_prompt__is_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"isConfirmationRequired", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#isConfirmationRequired()>
pub fn BiometricPrompt::is_confirmation_required(
  self : BiometricPrompt,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_prompt__is_confirmation_required.invoke_bool_0(self.0)
  value
}

///|
pub fn BiometricPrompt::is_confirmation_required_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_prompt__logo_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getLogoBitmap", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getLogoBitmap()>
pub fn BiometricPrompt::logo_bitmap(
  self : BiometricPrompt,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_prompt__logo_bitmap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt::logo_bitmap_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt__logo_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getLogoDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getLogoDescription()>
pub fn BiometricPrompt::logo_description(
  self : BiometricPrompt,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_prompt__logo_description.invoke_string_0(self.0)
  value
}

///|
pub fn BiometricPrompt::logo_description_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt__logo_res : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getLogoRes", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getLogoRes()>
pub fn BiometricPrompt::logo_res(
  self : BiometricPrompt,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_prompt__logo_res.invoke_i32_0(self.0)
  value
}

///|
pub fn BiometricPrompt::logo_res_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt__negative_button_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getNegativeButtonText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getNegativeButtonText()>
pub fn BiometricPrompt::negative_button_text(
  self : BiometricPrompt,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_prompt__negative_button_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt::negative_button_text_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_prompt__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getSubtitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getSubtitle()>
pub fn BiometricPrompt::subtitle(
  self : BiometricPrompt,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_prompt__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt::subtitle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_prompt__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt#getTitle()>
pub fn BiometricPrompt::title(
  self : BiometricPrompt,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_prompt__title.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt::title_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt::cast(
  obj : T,
) -> BiometricPrompt? {
  @JniRuntime.cast(obj.as_jobject())
}
