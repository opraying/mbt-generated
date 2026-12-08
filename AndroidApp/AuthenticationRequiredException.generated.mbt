///|
/// Specialization of `SecurityException` that is thrown when authentication is needed from the end user before viewing the content.
/// Docs: <https://developer.android.com/reference/android/app/AuthenticationRequiredException>
/// java: android.app.AuthenticationRequiredException
pub struct AuthenticationRequiredException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AuthenticationRequiredException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AuthenticationRequiredException with fn from_jobject(
  obj,
) {
  AuthenticationRequiredException(obj)
}

///|
pub impl @JniRuntime.JavaObject for AuthenticationRequiredException with fn static_class_name() {
  Some(b"android/app/AuthenticationRequiredException")
}

///|
pub impl Eq for AuthenticationRequiredException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AuthenticationRequiredException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AuthenticationRequiredException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AuthenticationRequiredException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AuthenticationRequiredException with Eq::{equal, not_equal}

///|
pub extend AuthenticationRequiredException with Hash::{hash_combine, hash}

///|
pub extend AuthenticationRequiredException with Show::{output, to_string}

///|
pub impl @debug.Debug for AuthenticationRequiredException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AuthenticationRequiredException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AuthenticationRequiredException with @debug.Debug::{to_repr}

///|
pub(open) trait IsAuthenticationRequiredException {
  fn as_authentication_required_exception(Self) -> AuthenticationRequiredException
}

///|
pub impl IsAuthenticationRequiredException for AuthenticationRequiredException with fn as_authentication_required_exception(
  self,
) {
  self
}

///|
pub extend AuthenticationRequiredException with IsAuthenticationRequiredException::{
  as_authentication_required_exception,
}

///|
pub impl @AndroidOs.IsParcelable for AuthenticationRequiredException with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AuthenticationRequiredException with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaIo.IsSerializable for AuthenticationRequiredException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AuthenticationRequiredException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for AuthenticationRequiredException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend AuthenticationRequiredException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for AuthenticationRequiredException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AuthenticationRequiredException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for AuthenticationRequiredException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend AuthenticationRequiredException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsSecurityException for AuthenticationRequiredException with fn as_security_exception(
  self,
) {
  @JavaLang.SecurityException::from_jobject(self.0)
}

///|
pub extend AuthenticationRequiredException with @JavaLang.IsSecurityException::{
  as_security_exception,
}

///|
pub impl @JavaLang.IsThrowable for AuthenticationRequiredException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend AuthenticationRequiredException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let f_authentication_required_exception__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/AuthenticationRequiredException", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/AuthenticationRequiredException;>;
/// Docs: <https://developer.android.com/reference/android/app/AuthenticationRequiredException#CREATOR>
pub fn AuthenticationRequiredException::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_authentication_required_exception__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_authentication_required_exception__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AuthenticationRequiredException", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AuthenticationRequiredException#describeContents()>
pub fn AuthenticationRequiredException::describe_contents(
  self : AuthenticationRequiredException,
) -> Int32 {
  let value = m_authentication_required_exception__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_authentication_required_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AuthenticationRequiredException", b"<init>", b"(Ljava/lang/Throwable;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Create an instance ready to be thrown.
/// Docs: <https://developer.android.com/reference/android/app/AuthenticationRequiredException#AuthenticationRequiredException(java.lang.Throwable,%20android.app.PendingIntent)>
pub fn[T0 : @JavaLang.IsThrowable, T1 : IsPendingIntent] AuthenticationRequiredException::new(
  cause : T0,
  user_action : T1,
) -> AuthenticationRequiredException {
  let args = m_authentication_required_exception__new.borrow_args(2)
  let held0 = cause.as_throwable().as_jobject()
  args.set_obj(0, held0)
  let held1 = user_action.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let made = m_authentication_required_exception__new.invoke_new(args)
  m_authentication_required_exception__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AuthenticationRequiredException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AuthenticationRequiredException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_authentication_required_exception__user_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AuthenticationRequiredException", b"getUserAction", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Return primary action that will initiate the authorization.
/// Docs: <https://developer.android.com/reference/android/app/AuthenticationRequiredException#getUserAction()>
pub fn AuthenticationRequiredException::user_action(
  self : AuthenticationRequiredException,
) -> PendingIntent? {
  let value = m_authentication_required_exception__user_action.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_authentication_required_exception__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AuthenticationRequiredException", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AuthenticationRequiredException#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AuthenticationRequiredException::write_to_parcel(
  self : AuthenticationRequiredException,
  dest : T,
  flags : Int32,
) -> Unit {
  m_authentication_required_exception__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AuthenticationRequiredException::cast(
  obj : T,
) -> AuthenticationRequiredException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn AuthenticationRequiredException::message(
  self : AuthenticationRequiredException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn AuthenticationRequiredException::localized_message(
  self : AuthenticationRequiredException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn AuthenticationRequiredException::cause(
  self : AuthenticationRequiredException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AuthenticationRequiredException::init_cause(
  self : AuthenticationRequiredException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn AuthenticationRequiredException::to_string_(
  self : AuthenticationRequiredException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn AuthenticationRequiredException::print_stack_trace(
  self : AuthenticationRequiredException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn AuthenticationRequiredException::fill_in_stack_trace(
  self : AuthenticationRequiredException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn AuthenticationRequiredException::stack_trace(
  self : AuthenticationRequiredException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn AuthenticationRequiredException::set_stack_trace(
  self : AuthenticationRequiredException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AuthenticationRequiredException::add_suppressed(
  self : AuthenticationRequiredException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn AuthenticationRequiredException::suppressed(
  self : AuthenticationRequiredException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
