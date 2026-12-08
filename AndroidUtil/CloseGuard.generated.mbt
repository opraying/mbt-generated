///|
/// CloseGuard is a mechanism for flagging implicit finalizer cleanup of resources that should have been cleaned up by explicit close methods (aka "explicit termination methods" in Effective
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/CloseGuard>
/// java: android.util.CloseGuard
pub struct CloseGuard(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CloseGuard with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CloseGuard with fn from_jobject(obj) {
  CloseGuard(obj)
}

///|
pub impl @JniRuntime.JavaObject for CloseGuard with fn static_class_name() {
  Some(b"android/util/CloseGuard")
}

///|
pub impl Eq for CloseGuard with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CloseGuard with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CloseGuard with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CloseGuard with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CloseGuard with Eq::{equal, not_equal}

///|
pub extend CloseGuard with Hash::{hash_combine, hash}

///|
pub extend CloseGuard with Show::{output, to_string}

///|
pub impl @debug.Debug for CloseGuard with fn to_repr(self) {
  @debug.Repr::opaque_("CloseGuard", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CloseGuard with @debug.Debug::{to_repr}

///|
pub(open) trait IsCloseGuard {
  fn as_close_guard(Self) -> CloseGuard
}

///|
pub impl IsCloseGuard for CloseGuard with fn as_close_guard(self) {
  self
}

///|
pub extend CloseGuard with IsCloseGuard::{as_close_guard}

///|
pub impl @JavaLang.IsObject for CloseGuard with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CloseGuard with @JavaLang.IsObject::{as_object}

///|
let m_close_guard__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/CloseGuard", b"close", b"()V", false,
)

///|
/// Marks this CloseGuard instance as closed to avoid warnings on finalization.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/CloseGuard#close()>
pub fn CloseGuard::close(self : CloseGuard) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_close_guard__close.invoke_void_0(self.0)
}

///|
pub fn CloseGuard::close_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_close_guard__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/CloseGuard", b"<init>", b"()V", false,
)

///|
/// Constructs a new CloseGuard instance.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/CloseGuard#CloseGuard()>
pub fn CloseGuard::new() -> CloseGuard raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_close_guard__new.invoke_new_0()
  match made {
    Some(obj) => CloseGuard::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CloseGuard::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn CloseGuard::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_close_guard__open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/CloseGuard", b"open", b"(Ljava/lang/String;)V", false,
)

///|
/// Initializes the instance with a warning that the caller should have explicitly called the `closeMethodName` method instead of relying on finalization.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/CloseGuard#open(java.lang.String)>
pub fn CloseGuard::open(
  self : CloseGuard,
  close_method_name : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_close_guard__open.borrow_args(1)
  args.set_string(0, close_method_name)
  m_close_guard__open.invoke_void(self.0, args)
  args.drop_locals()
  m_close_guard__open.release_args()
}

///|
pub fn CloseGuard::open_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_close_guard__warn_if_open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/CloseGuard", b"warnIfOpen", b"()V", false,
)

///|
/// Logs a warning if the caller did not properly cleanup by calling an explicit close method before finalization.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/CloseGuard#warnIfOpen()>
pub fn CloseGuard::warn_if_open(
  self : CloseGuard,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_close_guard__warn_if_open.invoke_void_0(self.0)
}

///|
pub fn CloseGuard::warn_if_open_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] CloseGuard::cast(obj : T) -> CloseGuard? {
  @JniRuntime.cast(obj.as_jobject())
}
