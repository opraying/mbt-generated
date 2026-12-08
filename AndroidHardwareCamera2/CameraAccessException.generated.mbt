///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException>
/// java: android.hardware.camera2.CameraAccessException
pub struct CameraAccessException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraAccessException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraAccessException with fn from_jobject(
  obj,
) {
  CameraAccessException(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraAccessException with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraAccessException")
}

///|
pub impl Eq for CameraAccessException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraAccessException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraAccessException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraAccessException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraAccessException with Eq::{equal, not_equal}

///|
pub extend CameraAccessException with Hash::{hash_combine, hash}

///|
pub extend CameraAccessException with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraAccessException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraAccessException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraAccessException with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraAccessException {
  fn as_camera_access_exception(Self) -> CameraAccessException
}

///|
pub impl IsCameraAccessException for CameraAccessException with fn as_camera_access_exception(
  self,
) {
  self
}

///|
pub extend CameraAccessException with IsCameraAccessException::{
  as_camera_access_exception,
}

///|
pub impl @AndroidUtil.IsAndroidException for CameraAccessException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend CameraAccessException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for CameraAccessException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend CameraAccessException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for CameraAccessException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend CameraAccessException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for CameraAccessException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraAccessException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for CameraAccessException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend CameraAccessException with @JavaLang.IsThrowable::{as_throwable}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#CAMERA_DISABLED>
pub const CameraAccessException_CAMERA_DISABLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#CAMERA_DISCONNECTED>
pub const CameraAccessException_CAMERA_DISCONNECTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#CAMERA_ERROR>
pub const CameraAccessException_CAMERA_ERROR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#CAMERA_IN_USE>
pub const CameraAccessException_CAMERA_IN_USE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#MAX_CAMERAS_IN_USE>
pub const CameraAccessException_MAX_CAMERAS_IN_USE : Int32 = 5

///|
let m_camera_access_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraAccessException", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#CameraAccessException(int)>
pub fn CameraAccessException::new(problem : Int32) -> CameraAccessException {
  let made = m_camera_access_exception__new.invoke_new_i32(problem)
  match made {
    Some(obj) => CameraAccessException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraAccessException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_camera_access_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraAccessException", b"<init>", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#CameraAccessException(int,%20java.lang.String)>
pub fn CameraAccessException::new_string(
  problem : Int32,
  message : String,
) -> CameraAccessException {
  let args = m_camera_access_exception__new_string.borrow_args(2)
  args.set_i32(0, problem)
  args.set_string(1, message)
  let made = m_camera_access_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_camera_access_exception__new_string.release_args()
  match made {
    Some(obj) => CameraAccessException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraAccessException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_camera_access_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraAccessException", b"<init>", b"(ILjava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#CameraAccessException(int,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CameraAccessException::new_string_throwable(
  problem : Int32,
  message : String,
  cause : T,
) -> CameraAccessException {
  let args = m_camera_access_exception__new_string_throwable.borrow_args(3)
  args.set_i32(0, problem)
  args.set_string(1, message)
  let held2 = cause.as_throwable().as_jobject()
  args.set_obj(2, held2)
  let made = m_camera_access_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_camera_access_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => CameraAccessException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraAccessException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_camera_access_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraAccessException", b"<init>", b"(ILjava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#CameraAccessException(int,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CameraAccessException::new_throwable(
  problem : Int32,
  cause : T,
) -> CameraAccessException {
  let args = m_camera_access_exception__new_throwable.borrow_args(2)
  args.set_i32(0, problem)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_camera_access_exception__new_throwable.invoke_new(args)
  m_camera_access_exception__new_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CameraAccessException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraAccessException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_camera_access_exception__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraAccessException", b"getReason", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraAccessException#getReason()>
pub fn CameraAccessException::reason(self : CameraAccessException) -> Int32 {
  let value = m_camera_access_exception__reason.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraAccessException::cast(
  obj : T,
) -> CameraAccessException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn CameraAccessException::message(self : CameraAccessException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn CameraAccessException::localized_message(
  self : CameraAccessException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn CameraAccessException::cause(
  self : CameraAccessException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CameraAccessException::init_cause(
  self : CameraAccessException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn CameraAccessException::to_string_(
  self : CameraAccessException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn CameraAccessException::print_stack_trace(
  self : CameraAccessException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn CameraAccessException::fill_in_stack_trace(
  self : CameraAccessException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn CameraAccessException::stack_trace(
  self : CameraAccessException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn CameraAccessException::set_stack_trace(
  self : CameraAccessException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CameraAccessException::add_suppressed(
  self : CameraAccessException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn CameraAccessException::suppressed(
  self : CameraAccessException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
