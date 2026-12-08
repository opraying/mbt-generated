///|
/// This exception is thrown when a given MIME type does not have a valid syntax.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.MalformedMimeTypeException>
/// java: android.content.IntentFilter$MalformedMimeTypeException
pub struct IntentFilter_MalformedMimeTypeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentFilter_MalformedMimeTypeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentFilter_MalformedMimeTypeException with fn from_jobject(
  obj,
) {
  IntentFilter_MalformedMimeTypeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentFilter_MalformedMimeTypeException with fn static_class_name() {
  Some(b"android/content/IntentFilter$MalformedMimeTypeException")
}

///|
pub impl Eq for IntentFilter_MalformedMimeTypeException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for IntentFilter_MalformedMimeTypeException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentFilter_MalformedMimeTypeException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentFilter_MalformedMimeTypeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentFilter_MalformedMimeTypeException with Eq::{equal, not_equal}

///|
pub extend IntentFilter_MalformedMimeTypeException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend IntentFilter_MalformedMimeTypeException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for IntentFilter_MalformedMimeTypeException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "IntentFilter_MalformedMimeTypeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentFilter_MalformedMimeTypeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentFilter_MalformedMimeTypeException {
  fn as_intent_filter_malformed_mime_type_exception(Self) -> IntentFilter_MalformedMimeTypeException
}

///|
pub impl IsIntentFilter_MalformedMimeTypeException for IntentFilter_MalformedMimeTypeException with fn as_intent_filter_malformed_mime_type_exception(
  self,
) {
  self
}

///|
pub extend IntentFilter_MalformedMimeTypeException with IsIntentFilter_MalformedMimeTypeException::{
  as_intent_filter_malformed_mime_type_exception,
}

///|
pub impl @AndroidUtil.IsAndroidException for IntentFilter_MalformedMimeTypeException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend IntentFilter_MalformedMimeTypeException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for IntentFilter_MalformedMimeTypeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IntentFilter_MalformedMimeTypeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IntentFilter_MalformedMimeTypeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IntentFilter_MalformedMimeTypeException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for IntentFilter_MalformedMimeTypeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentFilter_MalformedMimeTypeException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for IntentFilter_MalformedMimeTypeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IntentFilter_MalformedMimeTypeException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_intent_filter_malformed_mime_type_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter$MalformedMimeTypeException", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.MalformedMimeTypeException#MalformedMimeTypeException()>
pub fn IntentFilter_MalformedMimeTypeException::new() -> IntentFilter_MalformedMimeTypeException {
  let made = m_intent_filter_malformed_mime_type_exception__new.invoke_new_0()
  match made {
    Some(obj) => IntentFilter_MalformedMimeTypeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentFilter_MalformedMimeTypeException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_intent_filter_malformed_mime_type_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter$MalformedMimeTypeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.MalformedMimeTypeException#MalformedMimeTypeException(java.lang.String)>
pub fn IntentFilter_MalformedMimeTypeException::new_string(
  name : String,
) -> IntentFilter_MalformedMimeTypeException {
  let args = m_intent_filter_malformed_mime_type_exception__new_string.borrow_args(
    1,
  )
  args.set_string(0, name)
  let made = m_intent_filter_malformed_mime_type_exception__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_intent_filter_malformed_mime_type_exception__new_string.release_args()
  match made {
    Some(obj) => IntentFilter_MalformedMimeTypeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentFilter_MalformedMimeTypeException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentFilter_MalformedMimeTypeException::cast(
  obj : T,
) -> IntentFilter_MalformedMimeTypeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IntentFilter_MalformedMimeTypeException::message(
  self : IntentFilter_MalformedMimeTypeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IntentFilter_MalformedMimeTypeException::localized_message(
  self : IntentFilter_MalformedMimeTypeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IntentFilter_MalformedMimeTypeException::cause(
  self : IntentFilter_MalformedMimeTypeException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IntentFilter_MalformedMimeTypeException::init_cause(
  self : IntentFilter_MalformedMimeTypeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IntentFilter_MalformedMimeTypeException::to_string_(
  self : IntentFilter_MalformedMimeTypeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IntentFilter_MalformedMimeTypeException::print_stack_trace(
  self : IntentFilter_MalformedMimeTypeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IntentFilter_MalformedMimeTypeException::fill_in_stack_trace(
  self : IntentFilter_MalformedMimeTypeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IntentFilter_MalformedMimeTypeException::stack_trace(
  self : IntentFilter_MalformedMimeTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IntentFilter_MalformedMimeTypeException::set_stack_trace(
  self : IntentFilter_MalformedMimeTypeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IntentFilter_MalformedMimeTypeException::add_suppressed(
  self : IntentFilter_MalformedMimeTypeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IntentFilter_MalformedMimeTypeException::suppressed(
  self : IntentFilter_MalformedMimeTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
