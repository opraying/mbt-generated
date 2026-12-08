///|
/// Thrown by `KeyCharacterMap#load` when a key character map could not be loaded.
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap.UnavailableException>
/// java: android.view.KeyCharacterMap$UnavailableException
pub struct KeyCharacterMap_UnavailableException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap_UnavailableException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap_UnavailableException with fn from_jobject(
  obj,
) {
  KeyCharacterMap_UnavailableException(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyCharacterMap_UnavailableException with fn static_class_name() {
  Some(b"android/view/KeyCharacterMap$UnavailableException")
}

///|
pub impl Eq for KeyCharacterMap_UnavailableException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyCharacterMap_UnavailableException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyCharacterMap_UnavailableException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyCharacterMap_UnavailableException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyCharacterMap_UnavailableException with Eq::{equal, not_equal}

///|
pub extend KeyCharacterMap_UnavailableException with Hash::{hash_combine, hash}

///|
pub extend KeyCharacterMap_UnavailableException with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyCharacterMap_UnavailableException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "KeyCharacterMap_UnavailableException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyCharacterMap_UnavailableException with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyCharacterMap_UnavailableException {
  fn as_key_character_map_unavailable_exception(Self) -> KeyCharacterMap_UnavailableException
}

///|
pub impl IsKeyCharacterMap_UnavailableException for KeyCharacterMap_UnavailableException with fn as_key_character_map_unavailable_exception(
  self,
) {
  self
}

///|
pub extend KeyCharacterMap_UnavailableException with IsKeyCharacterMap_UnavailableException::{
  as_key_character_map_unavailable_exception,
}

///|
pub impl @AndroidUtil.IsAndroidRuntimeException for KeyCharacterMap_UnavailableException with fn as_android_runtime_exception(
  self,
) {
  @AndroidUtil.AndroidRuntimeException::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap_UnavailableException with @AndroidUtil.IsAndroidRuntimeException::{
  as_android_runtime_exception,
}

///|
pub impl @JavaIo.IsSerializable for KeyCharacterMap_UnavailableException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap_UnavailableException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for KeyCharacterMap_UnavailableException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap_UnavailableException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for KeyCharacterMap_UnavailableException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap_UnavailableException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for KeyCharacterMap_UnavailableException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap_UnavailableException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for KeyCharacterMap_UnavailableException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend KeyCharacterMap_UnavailableException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_key_character_map_unavailable_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyCharacterMap$UnavailableException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyCharacterMap.UnavailableException#UnavailableException(java.lang.String)>
pub fn KeyCharacterMap_UnavailableException::new(
  msg : String,
) -> KeyCharacterMap_UnavailableException {
  let args = m_key_character_map_unavailable_exception__new.borrow_args(1)
  args.set_string(0, msg)
  let made = m_key_character_map_unavailable_exception__new.invoke_new(args)
  args.drop_locals()
  m_key_character_map_unavailable_exception__new.release_args()
  match made {
    Some(obj) => KeyCharacterMap_UnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyCharacterMap_UnavailableException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyCharacterMap_UnavailableException::cast(
  obj : T,
) -> KeyCharacterMap_UnavailableException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn KeyCharacterMap_UnavailableException::message(
  self : KeyCharacterMap_UnavailableException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn KeyCharacterMap_UnavailableException::localized_message(
  self : KeyCharacterMap_UnavailableException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn KeyCharacterMap_UnavailableException::cause(
  self : KeyCharacterMap_UnavailableException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyCharacterMap_UnavailableException::init_cause(
  self : KeyCharacterMap_UnavailableException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn KeyCharacterMap_UnavailableException::to_string_(
  self : KeyCharacterMap_UnavailableException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn KeyCharacterMap_UnavailableException::print_stack_trace(
  self : KeyCharacterMap_UnavailableException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn KeyCharacterMap_UnavailableException::fill_in_stack_trace(
  self : KeyCharacterMap_UnavailableException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn KeyCharacterMap_UnavailableException::stack_trace(
  self : KeyCharacterMap_UnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn KeyCharacterMap_UnavailableException::set_stack_trace(
  self : KeyCharacterMap_UnavailableException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyCharacterMap_UnavailableException::add_suppressed(
  self : KeyCharacterMap_UnavailableException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn KeyCharacterMap_UnavailableException::suppressed(
  self : KeyCharacterMap_UnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
