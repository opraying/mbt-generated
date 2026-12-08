///|
/// Exception thrown when an app tries to start a foreground `Service` with an invalid type.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/InvalidForegroundServiceTypeException>
/// java: android.app.InvalidForegroundServiceTypeException
pub struct InvalidForegroundServiceTypeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidForegroundServiceTypeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidForegroundServiceTypeException with fn from_jobject(
  obj,
) {
  InvalidForegroundServiceTypeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidForegroundServiceTypeException with fn static_class_name() {
  Some(b"android/app/InvalidForegroundServiceTypeException")
}

///|
pub impl Eq for InvalidForegroundServiceTypeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidForegroundServiceTypeException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidForegroundServiceTypeException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidForegroundServiceTypeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidForegroundServiceTypeException with Eq::{equal, not_equal}

///|
pub extend InvalidForegroundServiceTypeException with Hash::{hash_combine, hash}

///|
pub extend InvalidForegroundServiceTypeException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidForegroundServiceTypeException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "InvalidForegroundServiceTypeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidForegroundServiceTypeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidForegroundServiceTypeException {
  fn as_invalid_foreground_service_type_exception(Self) -> InvalidForegroundServiceTypeException
}

///|
pub impl IsInvalidForegroundServiceTypeException for InvalidForegroundServiceTypeException with fn as_invalid_foreground_service_type_exception(
  self,
) {
  self
}

///|
pub extend InvalidForegroundServiceTypeException with IsInvalidForegroundServiceTypeException::{
  as_invalid_foreground_service_type_exception,
}

///|
pub impl IsForegroundServiceTypeException for InvalidForegroundServiceTypeException with fn as_foreground_service_type_exception(
  self,
) {
  ForegroundServiceTypeException::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with IsForegroundServiceTypeException::{
  as_foreground_service_type_exception,
}

///|
pub impl IsServiceStartNotAllowedException for InvalidForegroundServiceTypeException with fn as_service_start_not_allowed_exception(
  self,
) {
  ServiceStartNotAllowedException::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with IsServiceStartNotAllowedException::{
  as_service_start_not_allowed_exception,
}

///|
pub impl @AndroidOs.IsParcelable for InvalidForegroundServiceTypeException with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaIo.IsSerializable for InvalidForegroundServiceTypeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for InvalidForegroundServiceTypeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for InvalidForegroundServiceTypeException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for InvalidForegroundServiceTypeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for InvalidForegroundServiceTypeException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for InvalidForegroundServiceTypeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend InvalidForegroundServiceTypeException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let f_invalid_foreground_service_type_exception__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/InvalidForegroundServiceTypeException", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/InvalidForegroundServiceTypeException;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/InvalidForegroundServiceTypeException#CREATOR>
pub fn InvalidForegroundServiceTypeException::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_invalid_foreground_service_type_exception__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InvalidForegroundServiceTypeException::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_invalid_foreground_service_type_exception__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/InvalidForegroundServiceTypeException", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/InvalidForegroundServiceTypeException#describeContents()>
pub fn InvalidForegroundServiceTypeException::describe_contents(
  self : InvalidForegroundServiceTypeException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_invalid_foreground_service_type_exception__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn InvalidForegroundServiceTypeException::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_invalid_foreground_service_type_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/InvalidForegroundServiceTypeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructor.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/InvalidForegroundServiceTypeException#InvalidForegroundServiceTypeException(java.lang.String)>
pub fn InvalidForegroundServiceTypeException::new(
  message : String,
) -> InvalidForegroundServiceTypeException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_invalid_foreground_service_type_exception__new.borrow_args(1)
  args.set_string(0, message)
  let made = m_invalid_foreground_service_type_exception__new.invoke_new(args)
  args.drop_locals()
  m_invalid_foreground_service_type_exception__new.release_args()
  match made {
    Some(obj) => InvalidForegroundServiceTypeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidForegroundServiceTypeException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn InvalidForegroundServiceTypeException::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_invalid_foreground_service_type_exception__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/InvalidForegroundServiceTypeException", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/InvalidForegroundServiceTypeException#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InvalidForegroundServiceTypeException::write_to_parcel(
  self : InvalidForegroundServiceTypeException,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_invalid_foreground_service_type_exception__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InvalidForegroundServiceTypeException::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidForegroundServiceTypeException::cast(
  obj : T,
) -> InvalidForegroundServiceTypeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ServiceStartNotAllowedException#getCause()>
pub fn InvalidForegroundServiceTypeException::cause(
  self : InvalidForegroundServiceTypeException,
) -> @JavaLang.Throwable? raise @JniRuntime.JniError {
  self.as_service_start_not_allowed_exception().cause()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InvalidForegroundServiceTypeException::message(
  self : InvalidForegroundServiceTypeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InvalidForegroundServiceTypeException::localized_message(
  self : InvalidForegroundServiceTypeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidForegroundServiceTypeException::init_cause(
  self : InvalidForegroundServiceTypeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InvalidForegroundServiceTypeException::to_string_(
  self : InvalidForegroundServiceTypeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InvalidForegroundServiceTypeException::print_stack_trace(
  self : InvalidForegroundServiceTypeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InvalidForegroundServiceTypeException::fill_in_stack_trace(
  self : InvalidForegroundServiceTypeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InvalidForegroundServiceTypeException::stack_trace(
  self : InvalidForegroundServiceTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InvalidForegroundServiceTypeException::set_stack_trace(
  self : InvalidForegroundServiceTypeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidForegroundServiceTypeException::add_suppressed(
  self : InvalidForegroundServiceTypeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InvalidForegroundServiceTypeException::suppressed(
  self : InvalidForegroundServiceTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
