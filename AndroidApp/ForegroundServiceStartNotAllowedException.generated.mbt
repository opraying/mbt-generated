///|
/// Exception thrown when an app tries to start a foreground `Service` when it's not allowed to do so.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ForegroundServiceStartNotAllowedException>
/// java: android.app.ForegroundServiceStartNotAllowedException
pub struct ForegroundServiceStartNotAllowedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ForegroundServiceStartNotAllowedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ForegroundServiceStartNotAllowedException with fn from_jobject(
  obj,
) {
  ForegroundServiceStartNotAllowedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ForegroundServiceStartNotAllowedException with fn static_class_name() {
  Some(b"android/app/ForegroundServiceStartNotAllowedException")
}

///|
pub impl Eq for ForegroundServiceStartNotAllowedException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ForegroundServiceStartNotAllowedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ForegroundServiceStartNotAllowedException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ForegroundServiceStartNotAllowedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ForegroundServiceStartNotAllowedException with Eq::{equal, not_equal}

///|
pub extend ForegroundServiceStartNotAllowedException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ForegroundServiceStartNotAllowedException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ForegroundServiceStartNotAllowedException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ForegroundServiceStartNotAllowedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ForegroundServiceStartNotAllowedException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsForegroundServiceStartNotAllowedException {
  fn as_foreground_service_start_not_allowed_exception(Self) -> ForegroundServiceStartNotAllowedException
}

///|
pub impl IsForegroundServiceStartNotAllowedException for ForegroundServiceStartNotAllowedException with fn as_foreground_service_start_not_allowed_exception(
  self,
) {
  self
}

///|
pub extend ForegroundServiceStartNotAllowedException with IsForegroundServiceStartNotAllowedException::{
  as_foreground_service_start_not_allowed_exception,
}

///|
pub impl IsServiceStartNotAllowedException for ForegroundServiceStartNotAllowedException with fn as_service_start_not_allowed_exception(
  self,
) {
  ServiceStartNotAllowedException::from_jobject(self.0)
}

///|
pub extend ForegroundServiceStartNotAllowedException with IsServiceStartNotAllowedException::{
  as_service_start_not_allowed_exception,
}

///|
pub impl @AndroidOs.IsParcelable for ForegroundServiceStartNotAllowedException with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ForegroundServiceStartNotAllowedException with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaIo.IsSerializable for ForegroundServiceStartNotAllowedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ForegroundServiceStartNotAllowedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ForegroundServiceStartNotAllowedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ForegroundServiceStartNotAllowedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for ForegroundServiceStartNotAllowedException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend ForegroundServiceStartNotAllowedException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for ForegroundServiceStartNotAllowedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ForegroundServiceStartNotAllowedException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for ForegroundServiceStartNotAllowedException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ForegroundServiceStartNotAllowedException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ForegroundServiceStartNotAllowedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ForegroundServiceStartNotAllowedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let f_foreground_service_start_not_allowed_exception__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ForegroundServiceStartNotAllowedException", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ForegroundServiceStartNotAllowedException;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ForegroundServiceStartNotAllowedException#CREATOR>
pub fn ForegroundServiceStartNotAllowedException::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_foreground_service_start_not_allowed_exception__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ForegroundServiceStartNotAllowedException::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_foreground_service_start_not_allowed_exception__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ForegroundServiceStartNotAllowedException", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ForegroundServiceStartNotAllowedException#describeContents()>
pub fn ForegroundServiceStartNotAllowedException::describe_contents(
  self : ForegroundServiceStartNotAllowedException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_foreground_service_start_not_allowed_exception__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ForegroundServiceStartNotAllowedException::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_foreground_service_start_not_allowed_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ForegroundServiceStartNotAllowedException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructor.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ForegroundServiceStartNotAllowedException#ForegroundServiceStartNotAllowedException(java.lang.String)>
pub fn ForegroundServiceStartNotAllowedException::new(
  message : String,
) -> ForegroundServiceStartNotAllowedException raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_foreground_service_start_not_allowed_exception__new.borrow_args(
    1,
  )
  args.set_string(0, message)
  let made = m_foreground_service_start_not_allowed_exception__new.invoke_new(
    args,
  )
  args.drop_locals()
  m_foreground_service_start_not_allowed_exception__new.release_args()
  match made {
    Some(obj) => ForegroundServiceStartNotAllowedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ForegroundServiceStartNotAllowedException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn ForegroundServiceStartNotAllowedException::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_foreground_service_start_not_allowed_exception__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ForegroundServiceStartNotAllowedException", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ForegroundServiceStartNotAllowedException#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ForegroundServiceStartNotAllowedException::write_to_parcel(
  self : ForegroundServiceStartNotAllowedException,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_foreground_service_start_not_allowed_exception__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ForegroundServiceStartNotAllowedException::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ForegroundServiceStartNotAllowedException::cast(
  obj : T,
) -> ForegroundServiceStartNotAllowedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ServiceStartNotAllowedException#getCause()>
pub fn ForegroundServiceStartNotAllowedException::cause(
  self : ForegroundServiceStartNotAllowedException,
) -> @JavaLang.Throwable? raise @JniRuntime.JniError {
  self.as_service_start_not_allowed_exception().cause()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ForegroundServiceStartNotAllowedException::message(
  self : ForegroundServiceStartNotAllowedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ForegroundServiceStartNotAllowedException::localized_message(
  self : ForegroundServiceStartNotAllowedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ForegroundServiceStartNotAllowedException::init_cause(
  self : ForegroundServiceStartNotAllowedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ForegroundServiceStartNotAllowedException::to_string_(
  self : ForegroundServiceStartNotAllowedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ForegroundServiceStartNotAllowedException::print_stack_trace(
  self : ForegroundServiceStartNotAllowedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ForegroundServiceStartNotAllowedException::fill_in_stack_trace(
  self : ForegroundServiceStartNotAllowedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ForegroundServiceStartNotAllowedException::stack_trace(
  self : ForegroundServiceStartNotAllowedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ForegroundServiceStartNotAllowedException::set_stack_trace(
  self : ForegroundServiceStartNotAllowedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ForegroundServiceStartNotAllowedException::add_suppressed(
  self : ForegroundServiceStartNotAllowedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ForegroundServiceStartNotAllowedException::suppressed(
  self : ForegroundServiceStartNotAllowedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
