///|
/// Exception thrown when `Service#startForeground` is called on a service that's not actually started.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/StartForegroundCalledOnStoppedServiceException>
/// java: android.app.StartForegroundCalledOnStoppedServiceException
pub struct StartForegroundCalledOnStoppedServiceException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StartForegroundCalledOnStoppedServiceException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StartForegroundCalledOnStoppedServiceException with fn from_jobject(
  obj,
) {
  StartForegroundCalledOnStoppedServiceException(obj)
}

///|
pub impl @JniRuntime.JavaObject for StartForegroundCalledOnStoppedServiceException with fn static_class_name() {
  Some(b"android/app/StartForegroundCalledOnStoppedServiceException")
}

///|
pub impl Eq for StartForegroundCalledOnStoppedServiceException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for StartForegroundCalledOnStoppedServiceException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StartForegroundCalledOnStoppedServiceException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with Eq::{
  equal,
  not_equal,
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for StartForegroundCalledOnStoppedServiceException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "StartForegroundCalledOnStoppedServiceException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsStartForegroundCalledOnStoppedServiceException {
  fn as_start_foreground_called_on_stopped_service_exception(Self) -> StartForegroundCalledOnStoppedServiceException
}

///|
pub impl IsStartForegroundCalledOnStoppedServiceException for StartForegroundCalledOnStoppedServiceException with fn as_start_foreground_called_on_stopped_service_exception(
  self,
) {
  self
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with IsStartForegroundCalledOnStoppedServiceException::{
  as_start_foreground_called_on_stopped_service_exception,
}

///|
pub impl @AndroidOs.IsParcelable for StartForegroundCalledOnStoppedServiceException with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaIo.IsSerializable for StartForegroundCalledOnStoppedServiceException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for StartForegroundCalledOnStoppedServiceException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for StartForegroundCalledOnStoppedServiceException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for StartForegroundCalledOnStoppedServiceException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for StartForegroundCalledOnStoppedServiceException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for StartForegroundCalledOnStoppedServiceException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend StartForegroundCalledOnStoppedServiceException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let f_start_foreground_called_on_stopped_service_exception__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/StartForegroundCalledOnStoppedServiceException", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/StartForegroundCalledOnStoppedServiceException;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/StartForegroundCalledOnStoppedServiceException#CREATOR>
pub fn StartForegroundCalledOnStoppedServiceException::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_start_foreground_called_on_stopped_service_exception__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn StartForegroundCalledOnStoppedServiceException::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_start_foreground_called_on_stopped_service_exception__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/StartForegroundCalledOnStoppedServiceException", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/StartForegroundCalledOnStoppedServiceException#describeContents()>
pub fn StartForegroundCalledOnStoppedServiceException::describe_contents(
  self : StartForegroundCalledOnStoppedServiceException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_start_foreground_called_on_stopped_service_exception__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn StartForegroundCalledOnStoppedServiceException::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_start_foreground_called_on_stopped_service_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/StartForegroundCalledOnStoppedServiceException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructor.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/StartForegroundCalledOnStoppedServiceException#StartForegroundCalledOnStoppedServiceException(java.lang.String)>
pub fn StartForegroundCalledOnStoppedServiceException::new(
  message : String,
) -> StartForegroundCalledOnStoppedServiceException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_start_foreground_called_on_stopped_service_exception__new.borrow_args(
    1,
  )
  args.set_string(0, message)
  let made = m_start_foreground_called_on_stopped_service_exception__new.invoke_new(
    args,
  )
  args.drop_locals()
  m_start_foreground_called_on_stopped_service_exception__new.release_args()
  match made {
    Some(obj) =>
      StartForegroundCalledOnStoppedServiceException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StartForegroundCalledOnStoppedServiceException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn StartForegroundCalledOnStoppedServiceException::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_start_foreground_called_on_stopped_service_exception__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/StartForegroundCalledOnStoppedServiceException", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/StartForegroundCalledOnStoppedServiceException#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] StartForegroundCalledOnStoppedServiceException::write_to_parcel(
  self : StartForegroundCalledOnStoppedServiceException,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_start_foreground_called_on_stopped_service_exception__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn StartForegroundCalledOnStoppedServiceException::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] StartForegroundCalledOnStoppedServiceException::cast(
  obj : T,
) -> StartForegroundCalledOnStoppedServiceException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn StartForegroundCalledOnStoppedServiceException::message(
  self : StartForegroundCalledOnStoppedServiceException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn StartForegroundCalledOnStoppedServiceException::localized_message(
  self : StartForegroundCalledOnStoppedServiceException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn StartForegroundCalledOnStoppedServiceException::cause(
  self : StartForegroundCalledOnStoppedServiceException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StartForegroundCalledOnStoppedServiceException::init_cause(
  self : StartForegroundCalledOnStoppedServiceException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn StartForegroundCalledOnStoppedServiceException::to_string_(
  self : StartForegroundCalledOnStoppedServiceException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn StartForegroundCalledOnStoppedServiceException::print_stack_trace(
  self : StartForegroundCalledOnStoppedServiceException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn StartForegroundCalledOnStoppedServiceException::fill_in_stack_trace(
  self : StartForegroundCalledOnStoppedServiceException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn StartForegroundCalledOnStoppedServiceException::stack_trace(
  self : StartForegroundCalledOnStoppedServiceException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn StartForegroundCalledOnStoppedServiceException::set_stack_trace(
  self : StartForegroundCalledOnStoppedServiceException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StartForegroundCalledOnStoppedServiceException::add_suppressed(
  self : StartForegroundCalledOnStoppedServiceException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn StartForegroundCalledOnStoppedServiceException::suppressed(
  self : StartForegroundCalledOnStoppedServiceException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
