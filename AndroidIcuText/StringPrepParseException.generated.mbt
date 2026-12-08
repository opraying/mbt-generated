///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException>
/// java: android.icu.text.StringPrepParseException
pub struct StringPrepParseException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringPrepParseException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringPrepParseException with fn from_jobject(
  obj,
) {
  StringPrepParseException(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringPrepParseException with fn static_class_name() {
  Some(b"android/icu/text/StringPrepParseException")
}

///|
pub impl Eq for StringPrepParseException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringPrepParseException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringPrepParseException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringPrepParseException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringPrepParseException with Eq::{equal, not_equal}

///|
pub extend StringPrepParseException with Hash::{hash_combine, hash}

///|
pub extend StringPrepParseException with Show::{output, to_string}

///|
pub impl @debug.Debug for StringPrepParseException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StringPrepParseException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StringPrepParseException with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringPrepParseException {
  fn as_string_prep_parse_exception(Self) -> StringPrepParseException
}

///|
pub impl IsStringPrepParseException for StringPrepParseException with fn as_string_prep_parse_exception(
  self,
) {
  self
}

///|
pub extend StringPrepParseException with IsStringPrepParseException::{
  as_string_prep_parse_exception,
}

///|
pub impl @JavaIo.IsSerializable for StringPrepParseException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend StringPrepParseException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for StringPrepParseException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend StringPrepParseException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for StringPrepParseException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StringPrepParseException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for StringPrepParseException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend StringPrepParseException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaText.IsParseException for StringPrepParseException with fn as_parse_exception(
  self,
) {
  @JavaText.ParseException::from_jobject(self.0)
}

///|
pub extend StringPrepParseException with @JavaText.IsParseException::{
  as_parse_exception,
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#ACE_PREFIX_ERROR>
pub const StringPrepParseException_ACE_PREFIX_ERROR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#BUFFER_OVERFLOW_ERROR>
pub const StringPrepParseException_BUFFER_OVERFLOW_ERROR : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#CHECK_BIDI_ERROR>
pub const StringPrepParseException_CHECK_BIDI_ERROR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#DOMAIN_NAME_TOO_LONG_ERROR>
pub const StringPrepParseException_DOMAIN_NAME_TOO_LONG_ERROR : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#ILLEGAL_CHAR_FOUND>
pub const StringPrepParseException_ILLEGAL_CHAR_FOUND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#INVALID_CHAR_FOUND>
pub const StringPrepParseException_INVALID_CHAR_FOUND : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#LABEL_TOO_LONG_ERROR>
pub const StringPrepParseException_LABEL_TOO_LONG_ERROR : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#PROHIBITED_ERROR>
pub const StringPrepParseException_PROHIBITED_ERROR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#STD3_ASCII_RULES_ERROR>
pub const StringPrepParseException_STD3_ASCII_RULES_ERROR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#UNASSIGNED_ERROR>
pub const StringPrepParseException_UNASSIGNED_ERROR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#VERIFICATION_ERROR>
pub const StringPrepParseException_VERIFICATION_ERROR : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#ZERO_LENGTH_LABEL>
pub const StringPrepParseException_ZERO_LENGTH_LABEL : Int32 = 10

///|
let m_string_prep_parse_exception__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringPrepParseException", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] StringPrepParseException::equals(
  self : StringPrepParseException,
  other : T,
) -> Bool {
  let value = m_string_prep_parse_exception__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
let m_string_prep_parse_exception__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringPrepParseException", b"getError", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#getError()>
pub fn StringPrepParseException::error(
  self : StringPrepParseException,
) -> Int32 {
  let value = m_string_prep_parse_exception__error.invoke_i32_0(self.0)
  value
}

///|
let m_string_prep_parse_exception__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringPrepParseException", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#hashCode()>
pub fn StringPrepParseException::hash_code(
  self : StringPrepParseException,
) -> Int32 {
  let value = m_string_prep_parse_exception__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_string_prep_parse_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringPrepParseException", b"<init>", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#StringPrepParseException(java.lang.String,%20int)>
pub fn StringPrepParseException::new(
  message : String,
  error : Int32,
) -> StringPrepParseException {
  let args = m_string_prep_parse_exception__new.borrow_args(2)
  args.set_string(0, message)
  args.set_i32(1, error)
  let made = m_string_prep_parse_exception__new.invoke_new(args)
  args.drop_locals()
  m_string_prep_parse_exception__new.release_args()
  match made {
    Some(obj) => StringPrepParseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringPrepParseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_prep_parse_exception__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringPrepParseException", b"<init>", b"(Ljava/lang/String;ILjava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#StringPrepParseException(java.lang.String,%20int,%20java.lang.String,%20int)>
pub fn StringPrepParseException::new_string_int(
  message : String,
  error : Int32,
  rules : String,
  pos : Int32,
) -> StringPrepParseException {
  let args = m_string_prep_parse_exception__new_string_int.borrow_args(4)
  args.set_string(0, message)
  args.set_i32(1, error)
  args.set_string(2, rules)
  args.set_i32(3, pos)
  let made = m_string_prep_parse_exception__new_string_int.invoke_new(args)
  args.drop_locals()
  m_string_prep_parse_exception__new_string_int.release_args()
  match made {
    Some(obj) => StringPrepParseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringPrepParseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_prep_parse_exception__new_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringPrepParseException", b"<init>", b"(Ljava/lang/String;ILjava/lang/String;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#StringPrepParseException(java.lang.String,%20int,%20java.lang.String,%20int,%20int)>
pub fn StringPrepParseException::new_string_int_int(
  message : String,
  error : Int32,
  rules : String,
  pos : Int32,
  line_number : Int32,
) -> StringPrepParseException {
  let args = m_string_prep_parse_exception__new_string_int_int.borrow_args(5)
  args.set_string(0, message)
  args.set_i32(1, error)
  args.set_string(2, rules)
  args.set_i32(3, pos)
  args.set_i32(4, line_number)
  let made = m_string_prep_parse_exception__new_string_int_int.invoke_new(args)
  args.drop_locals()
  m_string_prep_parse_exception__new_string_int_int.release_args()
  match made {
    Some(obj) => StringPrepParseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringPrepParseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_prep_parse_exception__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringPrepParseException", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringPrepParseException#toString()>
pub fn StringPrepParseException::to_string_(
  self : StringPrepParseException,
) -> String? {
  let value = m_string_prep_parse_exception__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StringPrepParseException::cast(
  obj : T,
) -> StringPrepParseException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn StringPrepParseException::message(
  self : StringPrepParseException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn StringPrepParseException::localized_message(
  self : StringPrepParseException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn StringPrepParseException::cause(
  self : StringPrepParseException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StringPrepParseException::init_cause(
  self : StringPrepParseException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn StringPrepParseException::print_stack_trace(
  self : StringPrepParseException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn StringPrepParseException::fill_in_stack_trace(
  self : StringPrepParseException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn StringPrepParseException::stack_trace(
  self : StringPrepParseException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn StringPrepParseException::set_stack_trace(
  self : StringPrepParseException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StringPrepParseException::add_suppressed(
  self : StringPrepParseException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn StringPrepParseException::suppressed(
  self : StringPrepParseException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
