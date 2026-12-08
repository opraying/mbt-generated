///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException>
/// java: android.bluetooth.BluetoothSocketException
pub struct BluetoothSocketException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothSocketException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothSocketException with fn from_jobject(
  obj,
) {
  BluetoothSocketException(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothSocketException with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothSocketException")
}

///|
pub impl Eq for BluetoothSocketException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothSocketException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothSocketException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothSocketException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothSocketException with Eq::{equal, not_equal}

///|
pub extend BluetoothSocketException with Hash::{hash_combine, hash}

///|
pub extend BluetoothSocketException with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothSocketException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothSocketException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothSocketException with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothSocketException {
  fn as_bluetooth_socket_exception(Self) -> BluetoothSocketException
}

///|
pub impl IsBluetoothSocketException for BluetoothSocketException with fn as_bluetooth_socket_exception(
  self,
) {
  self
}

///|
pub extend BluetoothSocketException with IsBluetoothSocketException::{
  as_bluetooth_socket_exception,
}

///|
pub impl @JavaIo.IsIOException for BluetoothSocketException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend BluetoothSocketException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for BluetoothSocketException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BluetoothSocketException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for BluetoothSocketException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend BluetoothSocketException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for BluetoothSocketException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothSocketException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for BluetoothSocketException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend BluetoothSocketException with @JavaLang.IsThrowable::{as_throwable}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#BLUETOOTH_OFF_FAILURE>
pub const BluetoothSocketException_BLUETOOTH_OFF_FAILURE : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_ACL_FAILURE>
pub const BluetoothSocketException_L2CAP_ACL_FAILURE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_CLIENT_SECURITY_FAILURE>
pub const BluetoothSocketException_L2CAP_CLIENT_SECURITY_FAILURE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_INSUFFICIENT_AUTHENTICATION>
pub const BluetoothSocketException_L2CAP_INSUFFICIENT_AUTHENTICATION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_INSUFFICIENT_AUTHORIZATION>
pub const BluetoothSocketException_L2CAP_INSUFFICIENT_AUTHORIZATION : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_INSUFFICIENT_ENCRYPTION>
pub const BluetoothSocketException_L2CAP_INSUFFICIENT_ENCRYPTION : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_INSUFFICIENT_ENCRYPT_KEY_SIZE>
pub const BluetoothSocketException_L2CAP_INSUFFICIENT_ENCRYPT_KEY_SIZE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_INVALID_PARAMETERS>
pub const BluetoothSocketException_L2CAP_INVALID_PARAMETERS : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_INVALID_SOURCE_CID>
pub const BluetoothSocketException_L2CAP_INVALID_SOURCE_CID : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_NO_PSM_AVAILABLE>
pub const BluetoothSocketException_L2CAP_NO_PSM_AVAILABLE : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_NO_RESOURCES>
pub const BluetoothSocketException_L2CAP_NO_RESOURCES : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_SOURCE_CID_ALREADY_ALLOCATED>
pub const BluetoothSocketException_L2CAP_SOURCE_CID_ALREADY_ALLOCATED : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_TIMEOUT>
pub const BluetoothSocketException_L2CAP_TIMEOUT : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_UNACCEPTABLE_PARAMETERS>
pub const BluetoothSocketException_L2CAP_UNACCEPTABLE_PARAMETERS : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#L2CAP_UNKNOWN>
pub const BluetoothSocketException_L2CAP_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#NULL_DEVICE>
pub const BluetoothSocketException_NULL_DEVICE : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#RPC_FAILURE>
pub const BluetoothSocketException_RPC_FAILURE : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#SOCKET_CLOSED>
pub const BluetoothSocketException_SOCKET_CLOSED : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#SOCKET_CONNECTION_FAILURE>
pub const BluetoothSocketException_SOCKET_CONNECTION_FAILURE : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#SOCKET_MANAGER_FAILURE>
pub const BluetoothSocketException_SOCKET_MANAGER_FAILURE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#UNIX_FILE_SOCKET_CREATION_FAILURE>
pub const BluetoothSocketException_UNIX_FILE_SOCKET_CREATION_FAILURE : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#UNSPECIFIED>
pub const BluetoothSocketException_UNSPECIFIED : Int32 = 0

///|
let m_bluetooth_socket_exception__error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocketException", b"getErrorCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#getErrorCode()>
pub fn BluetoothSocketException::error_code(
  self : BluetoothSocketException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_bluetooth_socket_exception__error_code.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothSocketException::error_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_bluetooth_socket_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocketException", b"<init>", b"(I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#BluetoothSocketException(int)>
pub fn BluetoothSocketException::new(
  code : Int32,
) -> BluetoothSocketException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_bluetooth_socket_exception__new.invoke_new_i32(code)
  match made {
    Some(obj) => BluetoothSocketException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothSocketException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BluetoothSocketException::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_bluetooth_socket_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocketException", b"<init>", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocketException#BluetoothSocketException(int,%20java.lang.String)>
pub fn BluetoothSocketException::new_string(
  code : Int32,
  msg : String,
) -> BluetoothSocketException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_bluetooth_socket_exception__new_string.borrow_args(2)
  args.set_i32(0, code)
  args.set_string(1, msg)
  let made = m_bluetooth_socket_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_bluetooth_socket_exception__new_string.release_args()
  match made {
    Some(obj) => BluetoothSocketException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothSocketException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BluetoothSocketException::new_string_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothSocketException::cast(
  obj : T,
) -> BluetoothSocketException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BluetoothSocketException::message(
  self : BluetoothSocketException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BluetoothSocketException::localized_message(
  self : BluetoothSocketException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn BluetoothSocketException::cause(
  self : BluetoothSocketException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BluetoothSocketException::init_cause(
  self : BluetoothSocketException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BluetoothSocketException::to_string_(
  self : BluetoothSocketException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BluetoothSocketException::print_stack_trace(
  self : BluetoothSocketException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BluetoothSocketException::fill_in_stack_trace(
  self : BluetoothSocketException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BluetoothSocketException::stack_trace(
  self : BluetoothSocketException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BluetoothSocketException::set_stack_trace(
  self : BluetoothSocketException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BluetoothSocketException::add_suppressed(
  self : BluetoothSocketException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BluetoothSocketException::suppressed(
  self : BluetoothSocketException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
