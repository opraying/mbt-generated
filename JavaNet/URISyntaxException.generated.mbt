///|
/// Docs: <https://developer.android.com/reference/java/net/URISyntaxException>
/// java: java.net.URISyntaxException
pub struct URISyntaxException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URISyntaxException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URISyntaxException with fn from_jobject(obj) {
  URISyntaxException(obj)
}

///|
pub impl @JniRuntime.JavaObject for URISyntaxException with fn static_class_name() {
  Some(b"java/net/URISyntaxException")
}

///|
pub impl Eq for URISyntaxException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URISyntaxException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URISyntaxException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URISyntaxException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URISyntaxException with Eq::{equal, not_equal}

///|
pub extend URISyntaxException with Hash::{hash_combine, hash}

///|
pub extend URISyntaxException with Show::{output, to_string}

///|
pub impl @debug.Debug for URISyntaxException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "URISyntaxException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend URISyntaxException with @debug.Debug::{to_repr}

///|
pub(open) trait IsURISyntaxException {
  fn as_uri_syntax_exception(Self) -> URISyntaxException
}

///|
pub impl IsURISyntaxException for URISyntaxException with fn as_uri_syntax_exception(
  self,
) {
  self
}

///|
pub extend URISyntaxException with IsURISyntaxException::{
  as_uri_syntax_exception,
}

///|
pub impl @JavaIo.IsSerializable for URISyntaxException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend URISyntaxException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for URISyntaxException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend URISyntaxException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for URISyntaxException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URISyntaxException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for URISyntaxException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend URISyntaxException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_uri_syntax_exception__index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URISyntaxException", b"getIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URISyntaxException#getIndex()>
pub fn URISyntaxException::index(self : URISyntaxException) -> Int32 {
  let value = m_uri_syntax_exception__index.invoke_i32_0(self.0)
  value
}

///|
let m_uri_syntax_exception__input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URISyntaxException", b"getInput", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URISyntaxException#getInput()>
pub fn URISyntaxException::input(self : URISyntaxException) -> String? {
  let value = m_uri_syntax_exception__input.invoke_string_0(self.0)
  value
}

///|
let m_uri_syntax_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URISyntaxException", b"getMessage", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URISyntaxException#getMessage()>
pub fn URISyntaxException::message(self : URISyntaxException) -> String? {
  let value = m_uri_syntax_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_uri_syntax_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URISyntaxException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URISyntaxException#URISyntaxException(java.lang.String,%20java.lang.String)>
pub fn URISyntaxException::new(
  input : String,
  reason : String,
) -> URISyntaxException {
  let args = m_uri_syntax_exception__new.borrow_args(2)
  args.set_string(0, input)
  args.set_string(1, reason)
  let made = m_uri_syntax_exception__new.invoke_new(args)
  args.drop_locals()
  m_uri_syntax_exception__new.release_args()
  match made {
    Some(obj) => URISyntaxException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URISyntaxException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_uri_syntax_exception__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URISyntaxException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URISyntaxException#URISyntaxException(java.lang.String,%20java.lang.String,%20int)>
pub fn URISyntaxException::new_int(
  input : String,
  reason : String,
  index : Int32,
) -> URISyntaxException {
  let args = m_uri_syntax_exception__new_int.borrow_args(3)
  args.set_string(0, input)
  args.set_string(1, reason)
  args.set_i32(2, index)
  let made = m_uri_syntax_exception__new_int.invoke_new(args)
  args.drop_locals()
  m_uri_syntax_exception__new_int.release_args()
  match made {
    Some(obj) => URISyntaxException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URISyntaxException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_uri_syntax_exception__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URISyntaxException", b"getReason", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URISyntaxException#getReason()>
pub fn URISyntaxException::reason(self : URISyntaxException) -> String? {
  let value = m_uri_syntax_exception__reason.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] URISyntaxException::cast(
  obj : T,
) -> URISyntaxException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn URISyntaxException::localized_message(
  self : URISyntaxException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn URISyntaxException::cause(
  self : URISyntaxException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] URISyntaxException::init_cause(
  self : URISyntaxException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn URISyntaxException::to_string_(self : URISyntaxException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn URISyntaxException::print_stack_trace(self : URISyntaxException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn URISyntaxException::fill_in_stack_trace(
  self : URISyntaxException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn URISyntaxException::stack_trace(
  self : URISyntaxException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn URISyntaxException::set_stack_trace(
  self : URISyntaxException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] URISyntaxException::add_suppressed(
  self : URISyntaxException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn URISyntaxException::suppressed(
  self : URISyntaxException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
