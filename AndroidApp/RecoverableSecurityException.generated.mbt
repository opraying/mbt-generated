///|
/// Specialization of `SecurityException` that contains additional information about how to involve the end user to recover from the exception.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RecoverableSecurityException>
/// java: android.app.RecoverableSecurityException
pub struct RecoverableSecurityException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecoverableSecurityException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecoverableSecurityException with fn from_jobject(
  obj,
) {
  RecoverableSecurityException(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecoverableSecurityException with fn static_class_name() {
  Some(b"android/app/RecoverableSecurityException")
}

///|
pub impl Eq for RecoverableSecurityException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecoverableSecurityException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecoverableSecurityException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecoverableSecurityException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecoverableSecurityException with Eq::{equal, not_equal}

///|
pub extend RecoverableSecurityException with Hash::{hash_combine, hash}

///|
pub extend RecoverableSecurityException with Show::{output, to_string}

///|
pub impl @debug.Debug for RecoverableSecurityException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecoverableSecurityException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecoverableSecurityException with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecoverableSecurityException {
  fn as_recoverable_security_exception(Self) -> RecoverableSecurityException
}

///|
pub impl IsRecoverableSecurityException for RecoverableSecurityException with fn as_recoverable_security_exception(
  self,
) {
  self
}

///|
pub extend RecoverableSecurityException with IsRecoverableSecurityException::{
  as_recoverable_security_exception,
}

///|
pub impl @AndroidOs.IsParcelable for RecoverableSecurityException with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RecoverableSecurityException with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaIo.IsSerializable for RecoverableSecurityException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RecoverableSecurityException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for RecoverableSecurityException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend RecoverableSecurityException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for RecoverableSecurityException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecoverableSecurityException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for RecoverableSecurityException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend RecoverableSecurityException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsSecurityException for RecoverableSecurityException with fn as_security_exception(
  self,
) {
  @JavaLang.SecurityException::from_jobject(self.0)
}

///|
pub extend RecoverableSecurityException with @JavaLang.IsSecurityException::{
  as_security_exception,
}

///|
pub impl @JavaLang.IsThrowable for RecoverableSecurityException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend RecoverableSecurityException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let f_recoverable_security_exception__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/RecoverableSecurityException", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/RecoverableSecurityException;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RecoverableSecurityException#CREATOR>
pub fn RecoverableSecurityException::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_recoverable_security_exception__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RecoverableSecurityException::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recoverable_security_exception__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RecoverableSecurityException", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RecoverableSecurityException#describeContents()>
pub fn RecoverableSecurityException::describe_contents(
  self : RecoverableSecurityException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recoverable_security_exception__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RecoverableSecurityException::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recoverable_security_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RecoverableSecurityException", b"<init>", b"(Ljava/lang/Throwable;Ljava/lang/CharSequence;Landroid/app/RemoteAction;)V",
  false,
)

///|
/// Create an instance ready to be thrown.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RecoverableSecurityException#RecoverableSecurityException(java.lang.Throwable,%20java.lang.CharSequence,%20android.app.RemoteAction)>
pub fn[
  T0 : @JavaLang.IsThrowable,
  T1 : @JavaLang.ToCharSequence,
  T2 : IsRemoteAction,
] RecoverableSecurityException::new(
  cause : T0,
  user_message : T1,
  user_action : T2,
) -> RecoverableSecurityException raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recoverable_security_exception__new.borrow_args(3)
  let held0 = cause.as_throwable().as_jobject()
  args.set_obj(0, held0)
  let held1 = user_message.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = user_action.as_remote_action().as_jobject()
  args.set_obj(2, held2)
  let made = m_recoverable_security_exception__new.invoke_new(args)
  m_recoverable_security_exception__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => RecoverableSecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecoverableSecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RecoverableSecurityException::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recoverable_security_exception__user_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RecoverableSecurityException", b"getUserAction", b"()Landroid/app/RemoteAction;",
  false,
)

///|
/// Return primary action that will initiate the recovery.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RecoverableSecurityException#getUserAction()>
pub fn RecoverableSecurityException::user_action(
  self : RecoverableSecurityException,
) -> RemoteAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recoverable_security_exception__user_action.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteAction::from_jobject(obj)
  }
}

///|
pub fn RecoverableSecurityException::user_action_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recoverable_security_exception__user_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RecoverableSecurityException", b"getUserMessage", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return short message describing the issue for end user audiences, which may be shown in a notification or dialog.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RecoverableSecurityException#getUserMessage()>
pub fn RecoverableSecurityException::user_message(
  self : RecoverableSecurityException,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recoverable_security_exception__user_message.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn RecoverableSecurityException::user_message_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recoverable_security_exception__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RecoverableSecurityException", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RecoverableSecurityException#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RecoverableSecurityException::write_to_parcel(
  self : RecoverableSecurityException,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recoverable_security_exception__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RecoverableSecurityException::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecoverableSecurityException::cast(
  obj : T,
) -> RecoverableSecurityException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn RecoverableSecurityException::message(
  self : RecoverableSecurityException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn RecoverableSecurityException::localized_message(
  self : RecoverableSecurityException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn RecoverableSecurityException::cause(
  self : RecoverableSecurityException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] RecoverableSecurityException::init_cause(
  self : RecoverableSecurityException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn RecoverableSecurityException::to_string_(
  self : RecoverableSecurityException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn RecoverableSecurityException::print_stack_trace(
  self : RecoverableSecurityException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn RecoverableSecurityException::fill_in_stack_trace(
  self : RecoverableSecurityException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn RecoverableSecurityException::stack_trace(
  self : RecoverableSecurityException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn RecoverableSecurityException::set_stack_trace(
  self : RecoverableSecurityException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] RecoverableSecurityException::add_suppressed(
  self : RecoverableSecurityException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn RecoverableSecurityException::suppressed(
  self : RecoverableSecurityException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
