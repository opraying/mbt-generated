///|
/// This class represents a transform, which roughly corresponds to an IPsec Security Association.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform>
/// java: android.net.IpSecTransform
pub struct IpSecTransform(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecTransform with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecTransform with fn from_jobject(obj) {
  IpSecTransform(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecTransform with fn static_class_name() {
  Some(b"android/net/IpSecTransform")
}

///|
pub impl Eq for IpSecTransform with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecTransform with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecTransform with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecTransform with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecTransform with Eq::{equal, not_equal}

///|
pub extend IpSecTransform with Hash::{hash_combine, hash}

///|
pub extend IpSecTransform with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecTransform with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IpSecTransform",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpSecTransform with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecTransform {
  fn as_ip_sec_transform(Self) -> IpSecTransform
}

///|
pub impl IsIpSecTransform for IpSecTransform with fn as_ip_sec_transform(self) {
  self
}

///|
pub extend IpSecTransform with IsIpSecTransform::{as_ip_sec_transform}

///|
pub impl @JavaLang.IsAutoCloseable for IpSecTransform with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend IpSecTransform with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for IpSecTransform with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecTransform with @JavaLang.IsObject::{as_object}

///|
let m_ip_sec_transform__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform", b"close", b"()V", false,
)

///|
/// Deactivate this `IpSecTransform` and free allocated resources.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform#close()>
pub fn IpSecTransform::close(
  self : IpSecTransform,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_transform__close.invoke_void_0(self.0)
}

///|
pub fn IpSecTransform::close_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_transform__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Standard equals.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] IpSecTransform::equals(
  self : IpSecTransform,
  other : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_ip_sec_transform__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn IpSecTransform::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_transform__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform", b"finalize", b"()V", false,
)

///|
/// Check that the transform was closed properly.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform#finalize()>
pub fn IpSecTransform::finalize(
  self : IpSecTransform,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_transform__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn IpSecTransform::finalize_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_transform__request_ip_sec_transform_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform", b"requestIpSecTransformState", b"(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V",
  false,
)

///|
/// Retrieve the current state of this IpSecTransform.
/// signature: (Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver<Landroid/net/IpSecTransformState;Ljava/lang/RuntimeException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform#requestIpSecTransformState(java.util.concurrent.Executor,%20android.os.OutcomeReceiver)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @AndroidOs.IsOutcomeReceiver] IpSecTransform::request_ip_sec_transform_state(
  self : IpSecTransform,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_ip_sec_transform__request_ip_sec_transform_state.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_outcome_receiver().as_jobject(),
  )
}

///|
pub fn IpSecTransform::request_ip_sec_transform_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_ip_sec_transform__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform#toString()>
pub fn IpSecTransform::to_string_(
  self : IpSecTransform,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_transform__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn IpSecTransform::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecTransform::cast(
  obj : T,
) -> IpSecTransform? {
  @JniRuntime.cast(obj.as_jobject())
}
