///|
/// Exception thrown when an app tries to start a background `Service` when it's not allowed to do so.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BackgroundServiceStartNotAllowedException>
/// java: android.app.BackgroundServiceStartNotAllowedException
pub struct BackgroundServiceStartNotAllowedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackgroundServiceStartNotAllowedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackgroundServiceStartNotAllowedException with fn from_jobject(
  obj,
) {
  BackgroundServiceStartNotAllowedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackgroundServiceStartNotAllowedException with fn static_class_name() {
  Some(b"android/app/BackgroundServiceStartNotAllowedException")
}

///|
pub impl Eq for BackgroundServiceStartNotAllowedException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BackgroundServiceStartNotAllowedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackgroundServiceStartNotAllowedException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackgroundServiceStartNotAllowedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackgroundServiceStartNotAllowedException with Eq::{equal, not_equal}

///|
pub extend BackgroundServiceStartNotAllowedException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BackgroundServiceStartNotAllowedException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BackgroundServiceStartNotAllowedException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BackgroundServiceStartNotAllowedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BackgroundServiceStartNotAllowedException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBackgroundServiceStartNotAllowedException {
  fn as_background_service_start_not_allowed_exception(Self) -> BackgroundServiceStartNotAllowedException
}

///|
pub impl IsBackgroundServiceStartNotAllowedException for BackgroundServiceStartNotAllowedException with fn as_background_service_start_not_allowed_exception(
  self,
) {
  self
}

///|
pub extend BackgroundServiceStartNotAllowedException with IsBackgroundServiceStartNotAllowedException::{
  as_background_service_start_not_allowed_exception,
}

///|
pub impl IsServiceStartNotAllowedException for BackgroundServiceStartNotAllowedException with fn as_service_start_not_allowed_exception(
  self,
) {
  ServiceStartNotAllowedException::from_jobject(self.0)
}

///|
pub extend BackgroundServiceStartNotAllowedException with IsServiceStartNotAllowedException::{
  as_service_start_not_allowed_exception,
}

///|
pub impl @AndroidOs.IsParcelable for BackgroundServiceStartNotAllowedException with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BackgroundServiceStartNotAllowedException with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaIo.IsSerializable for BackgroundServiceStartNotAllowedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BackgroundServiceStartNotAllowedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for BackgroundServiceStartNotAllowedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend BackgroundServiceStartNotAllowedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for BackgroundServiceStartNotAllowedException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend BackgroundServiceStartNotAllowedException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for BackgroundServiceStartNotAllowedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackgroundServiceStartNotAllowedException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for BackgroundServiceStartNotAllowedException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend BackgroundServiceStartNotAllowedException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for BackgroundServiceStartNotAllowedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend BackgroundServiceStartNotAllowedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let f_background_service_start_not_allowed_exception__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/BackgroundServiceStartNotAllowedException", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/BackgroundServiceStartNotAllowedException;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BackgroundServiceStartNotAllowedException#CREATOR>
pub fn BackgroundServiceStartNotAllowedException::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_background_service_start_not_allowed_exception__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn BackgroundServiceStartNotAllowedException::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_background_service_start_not_allowed_exception__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BackgroundServiceStartNotAllowedException", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BackgroundServiceStartNotAllowedException#describeContents()>
pub fn BackgroundServiceStartNotAllowedException::describe_contents(
  self : BackgroundServiceStartNotAllowedException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_background_service_start_not_allowed_exception__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BackgroundServiceStartNotAllowedException::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_background_service_start_not_allowed_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BackgroundServiceStartNotAllowedException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructor.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BackgroundServiceStartNotAllowedException#BackgroundServiceStartNotAllowedException(java.lang.String)>
pub fn BackgroundServiceStartNotAllowedException::new(
  message : String,
) -> BackgroundServiceStartNotAllowedException raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_background_service_start_not_allowed_exception__new.borrow_args(
    1,
  )
  args.set_string(0, message)
  let made = m_background_service_start_not_allowed_exception__new.invoke_new(
    args,
  )
  args.drop_locals()
  m_background_service_start_not_allowed_exception__new.release_args()
  match made {
    Some(obj) => BackgroundServiceStartNotAllowedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackgroundServiceStartNotAllowedException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn BackgroundServiceStartNotAllowedException::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_background_service_start_not_allowed_exception__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/BackgroundServiceStartNotAllowedException", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/BackgroundServiceStartNotAllowedException#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BackgroundServiceStartNotAllowedException::write_to_parcel(
  self : BackgroundServiceStartNotAllowedException,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_background_service_start_not_allowed_exception__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn BackgroundServiceStartNotAllowedException::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] BackgroundServiceStartNotAllowedException::cast(
  obj : T,
) -> BackgroundServiceStartNotAllowedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ServiceStartNotAllowedException#getCause()>
pub fn BackgroundServiceStartNotAllowedException::cause(
  self : BackgroundServiceStartNotAllowedException,
) -> @JavaLang.Throwable? raise @JniRuntime.JniError {
  self.as_service_start_not_allowed_exception().cause()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BackgroundServiceStartNotAllowedException::message(
  self : BackgroundServiceStartNotAllowedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BackgroundServiceStartNotAllowedException::localized_message(
  self : BackgroundServiceStartNotAllowedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BackgroundServiceStartNotAllowedException::init_cause(
  self : BackgroundServiceStartNotAllowedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BackgroundServiceStartNotAllowedException::to_string_(
  self : BackgroundServiceStartNotAllowedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BackgroundServiceStartNotAllowedException::print_stack_trace(
  self : BackgroundServiceStartNotAllowedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BackgroundServiceStartNotAllowedException::fill_in_stack_trace(
  self : BackgroundServiceStartNotAllowedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BackgroundServiceStartNotAllowedException::stack_trace(
  self : BackgroundServiceStartNotAllowedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BackgroundServiceStartNotAllowedException::set_stack_trace(
  self : BackgroundServiceStartNotAllowedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BackgroundServiceStartNotAllowedException::add_suppressed(
  self : BackgroundServiceStartNotAllowedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BackgroundServiceStartNotAllowedException::suppressed(
  self : BackgroundServiceStartNotAllowedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
