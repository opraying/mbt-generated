///|
/// Exception thrown when an app tries to start a foreground `Service` without a type.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/MissingForegroundServiceTypeException>
/// java: android.app.MissingForegroundServiceTypeException
pub struct MissingForegroundServiceTypeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MissingForegroundServiceTypeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MissingForegroundServiceTypeException with fn from_jobject(
  obj,
) {
  MissingForegroundServiceTypeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MissingForegroundServiceTypeException with fn static_class_name() {
  Some(b"android/app/MissingForegroundServiceTypeException")
}

///|
pub impl Eq for MissingForegroundServiceTypeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MissingForegroundServiceTypeException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MissingForegroundServiceTypeException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MissingForegroundServiceTypeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MissingForegroundServiceTypeException with Eq::{equal, not_equal}

///|
pub extend MissingForegroundServiceTypeException with Hash::{hash_combine, hash}

///|
pub extend MissingForegroundServiceTypeException with Show::{output, to_string}

///|
pub impl @debug.Debug for MissingForegroundServiceTypeException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MissingForegroundServiceTypeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MissingForegroundServiceTypeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMissingForegroundServiceTypeException {
  fn as_missing_foreground_service_type_exception(Self) -> MissingForegroundServiceTypeException
}

///|
pub impl IsMissingForegroundServiceTypeException for MissingForegroundServiceTypeException with fn as_missing_foreground_service_type_exception(
  self,
) {
  self
}

///|
pub extend MissingForegroundServiceTypeException with IsMissingForegroundServiceTypeException::{
  as_missing_foreground_service_type_exception,
}

///|
pub impl IsForegroundServiceTypeException for MissingForegroundServiceTypeException with fn as_foreground_service_type_exception(
  self,
) {
  ForegroundServiceTypeException::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with IsForegroundServiceTypeException::{
  as_foreground_service_type_exception,
}

///|
pub impl IsServiceStartNotAllowedException for MissingForegroundServiceTypeException with fn as_service_start_not_allowed_exception(
  self,
) {
  ServiceStartNotAllowedException::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with IsServiceStartNotAllowedException::{
  as_service_start_not_allowed_exception,
}

///|
pub impl @AndroidOs.IsParcelable for MissingForegroundServiceTypeException with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaIo.IsSerializable for MissingForegroundServiceTypeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MissingForegroundServiceTypeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for MissingForegroundServiceTypeException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for MissingForegroundServiceTypeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for MissingForegroundServiceTypeException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MissingForegroundServiceTypeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MissingForegroundServiceTypeException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let f_missing_foreground_service_type_exception__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/MissingForegroundServiceTypeException", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/MissingForegroundServiceTypeException;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/MissingForegroundServiceTypeException#CREATOR>
pub fn MissingForegroundServiceTypeException::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_missing_foreground_service_type_exception__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn MissingForegroundServiceTypeException::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_missing_foreground_service_type_exception__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MissingForegroundServiceTypeException", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/MissingForegroundServiceTypeException#describeContents()>
pub fn MissingForegroundServiceTypeException::describe_contents(
  self : MissingForegroundServiceTypeException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_missing_foreground_service_type_exception__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MissingForegroundServiceTypeException::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_missing_foreground_service_type_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MissingForegroundServiceTypeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructor.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/MissingForegroundServiceTypeException#MissingForegroundServiceTypeException(java.lang.String)>
pub fn MissingForegroundServiceTypeException::new(
  message : String,
) -> MissingForegroundServiceTypeException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_missing_foreground_service_type_exception__new.borrow_args(1)
  args.set_string(0, message)
  let made = m_missing_foreground_service_type_exception__new.invoke_new(args)
  args.drop_locals()
  m_missing_foreground_service_type_exception__new.release_args()
  match made {
    Some(obj) => MissingForegroundServiceTypeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MissingForegroundServiceTypeException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn MissingForegroundServiceTypeException::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_missing_foreground_service_type_exception__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/MissingForegroundServiceTypeException", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/MissingForegroundServiceTypeException#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MissingForegroundServiceTypeException::write_to_parcel(
  self : MissingForegroundServiceTypeException,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_missing_foreground_service_type_exception__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn MissingForegroundServiceTypeException::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MissingForegroundServiceTypeException::cast(
  obj : T,
) -> MissingForegroundServiceTypeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ServiceStartNotAllowedException#getCause()>
pub fn MissingForegroundServiceTypeException::cause(
  self : MissingForegroundServiceTypeException,
) -> @JavaLang.Throwable? raise @JniRuntime.JniError {
  self.as_service_start_not_allowed_exception().cause()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MissingForegroundServiceTypeException::message(
  self : MissingForegroundServiceTypeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MissingForegroundServiceTypeException::localized_message(
  self : MissingForegroundServiceTypeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MissingForegroundServiceTypeException::init_cause(
  self : MissingForegroundServiceTypeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MissingForegroundServiceTypeException::to_string_(
  self : MissingForegroundServiceTypeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MissingForegroundServiceTypeException::print_stack_trace(
  self : MissingForegroundServiceTypeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MissingForegroundServiceTypeException::fill_in_stack_trace(
  self : MissingForegroundServiceTypeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MissingForegroundServiceTypeException::stack_trace(
  self : MissingForegroundServiceTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MissingForegroundServiceTypeException::set_stack_trace(
  self : MissingForegroundServiceTypeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MissingForegroundServiceTypeException::add_suppressed(
  self : MissingForegroundServiceTypeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MissingForegroundServiceTypeException::suppressed(
  self : MissingForegroundServiceTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
