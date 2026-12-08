///|
/// Thrown by methods in `Locale` and `Locale.Builder` to indicate that an argument is not a well-formed BCP 47 tag.
/// Docs: <https://developer.android.com/reference/java/util/IllformedLocaleException>
/// java: java.util.IllformedLocaleException
pub struct IllformedLocaleException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllformedLocaleException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllformedLocaleException with fn from_jobject(
  obj,
) {
  IllformedLocaleException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllformedLocaleException with fn static_class_name() {
  Some(b"java/util/IllformedLocaleException")
}

///|
pub impl Eq for IllformedLocaleException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllformedLocaleException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllformedLocaleException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllformedLocaleException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllformedLocaleException with Eq::{equal, not_equal}

///|
pub extend IllformedLocaleException with Hash::{hash_combine, hash}

///|
pub extend IllformedLocaleException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllformedLocaleException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllformedLocaleException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllformedLocaleException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllformedLocaleException {
  fn as_illformed_locale_exception(Self) -> IllformedLocaleException
}

///|
pub impl IsIllformedLocaleException for IllformedLocaleException with fn as_illformed_locale_exception(
  self,
) {
  self
}

///|
pub extend IllformedLocaleException with IsIllformedLocaleException::{
  as_illformed_locale_exception,
}

///|
pub impl @JavaIo.IsSerializable for IllformedLocaleException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IllformedLocaleException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IllformedLocaleException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllformedLocaleException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for IllformedLocaleException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllformedLocaleException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for IllformedLocaleException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend IllformedLocaleException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for IllformedLocaleException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllformedLocaleException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_illformed_locale_exception__error_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllformedLocaleException", b"getErrorIndex", b"()I", false,
)

///|
/// Returns the index where the error was found.
/// Docs: <https://developer.android.com/reference/java/util/IllformedLocaleException#getErrorIndex()>
pub fn IllformedLocaleException::error_index(
  self : IllformedLocaleException,
) -> Int32 {
  let value = m_illformed_locale_exception__error_index.invoke_i32_0(self.0)
  value
}

///|
let m_illformed_locale_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllformedLocaleException", b"<init>", b"()V", false,
)

///|
/// Constructs a new `IllformedLocaleException` with no detail message and -1 as the error index.
/// Docs: <https://developer.android.com/reference/java/util/IllformedLocaleException#IllformedLocaleException()>
pub fn IllformedLocaleException::new() -> IllformedLocaleException {
  let made = m_illformed_locale_exception__new.invoke_new_0()
  match made {
    Some(obj) => IllformedLocaleException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllformedLocaleException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illformed_locale_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllformedLocaleException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new `IllformedLocaleException` with the given message and -1 as the error index.
/// Docs: <https://developer.android.com/reference/java/util/IllformedLocaleException#IllformedLocaleException(java.lang.String)>
pub fn IllformedLocaleException::new_string(
  message : String,
) -> IllformedLocaleException {
  let args = m_illformed_locale_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_illformed_locale_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_illformed_locale_exception__new_string.release_args()
  match made {
    Some(obj) => IllformedLocaleException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllformedLocaleException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illformed_locale_exception__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllformedLocaleException", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Constructs a new `IllformedLocaleException` with the given message and the error index.
/// Docs: <https://developer.android.com/reference/java/util/IllformedLocaleException#IllformedLocaleException(java.lang.String,%20int)>
pub fn IllformedLocaleException::new_string_int(
  message : String,
  error_index : Int32,
) -> IllformedLocaleException {
  let args = m_illformed_locale_exception__new_string_int.borrow_args(2)
  args.set_string(0, message)
  args.set_i32(1, error_index)
  let made = m_illformed_locale_exception__new_string_int.invoke_new(args)
  args.drop_locals()
  m_illformed_locale_exception__new_string_int.release_args()
  match made {
    Some(obj) => IllformedLocaleException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllformedLocaleException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllformedLocaleException::cast(
  obj : T,
) -> IllformedLocaleException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllformedLocaleException::message(
  self : IllformedLocaleException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllformedLocaleException::localized_message(
  self : IllformedLocaleException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllformedLocaleException::cause(
  self : IllformedLocaleException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllformedLocaleException::init_cause(
  self : IllformedLocaleException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllformedLocaleException::to_string_(
  self : IllformedLocaleException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllformedLocaleException::print_stack_trace(
  self : IllformedLocaleException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllformedLocaleException::fill_in_stack_trace(
  self : IllformedLocaleException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllformedLocaleException::stack_trace(
  self : IllformedLocaleException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllformedLocaleException::set_stack_trace(
  self : IllformedLocaleException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllformedLocaleException::add_suppressed(
  self : IllformedLocaleException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllformedLocaleException::suppressed(
  self : IllformedLocaleException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
