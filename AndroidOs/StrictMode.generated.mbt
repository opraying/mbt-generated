///|
/// StrictMode is a developer tool which detects things you might be doing by accident and brings them to your attention so you can fix them.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode>
/// java: android.os.StrictMode
pub struct StrictMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrictMode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrictMode with fn from_jobject(obj) {
  StrictMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrictMode with fn static_class_name() {
  Some(b"android/os/StrictMode")
}

///|
pub impl Eq for StrictMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrictMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrictMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrictMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrictMode with Eq::{equal, not_equal}

///|
pub extend StrictMode with Hash::{hash_combine, hash}

///|
pub extend StrictMode with Show::{output, to_string}

///|
pub impl @debug.Debug for StrictMode with fn to_repr(self) {
  @debug.Repr::opaque_("StrictMode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StrictMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrictMode {
  fn as_strict_mode(Self) -> StrictMode
}

///|
pub impl IsStrictMode for StrictMode with fn as_strict_mode(self) {
  self
}

///|
pub extend StrictMode with IsStrictMode::{as_strict_mode}

///|
pub impl @JavaLang.IsObject for StrictMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrictMode with @JavaLang.IsObject::{as_object}

///|
let m_strict_mode__allow_thread_disk_reads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode", b"allowThreadDiskReads", b"()Landroid/os/StrictMode$ThreadPolicy;",
  true,
)

///|
/// A convenience wrapper that takes the current `ThreadPolicy` from #getThreadPolicy}, modifies it to permit disk reads, and sets the new policy with #setThreadPolicy}, returning the old
/// Docs: <https://developer.android.com/reference/android/os/StrictMode#allowThreadDiskReads()>
pub fn StrictMode::allow_thread_disk_reads() -> StrictMode_ThreadPolicy? {
  let value = m_strict_mode__allow_thread_disk_reads.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(StrictMode_ThreadPolicy::from_jobject(obj))
  }
}

///|
let m_strict_mode__allow_thread_disk_writes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode", b"allowThreadDiskWrites", b"()Landroid/os/StrictMode$ThreadPolicy;",
  true,
)

///|
/// A convenience wrapper that takes the current `ThreadPolicy` from #getThreadPolicy}, modifies it to permit both disk reads &amp; writes, and sets the new policy with `#setThreadPolicy`,
/// Docs: <https://developer.android.com/reference/android/os/StrictMode#allowThreadDiskWrites()>
pub fn StrictMode::allow_thread_disk_writes() -> StrictMode_ThreadPolicy? {
  let value = m_strict_mode__allow_thread_disk_writes.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(StrictMode_ThreadPolicy::from_jobject(obj))
  }
}

///|
let m_strict_mode__enable_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode", b"enableDefaults", b"()V", true,
)

///|
/// Enable the recommended StrictMode defaults, with violations just being logged.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode#enableDefaults()>
pub fn StrictMode::enable_defaults() -> Unit {
  m_strict_mode__enable_defaults.invoke_static_void_0()
}

///|
let m_strict_mode__note_slow_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode", b"noteSlowCall", b"(Ljava/lang/String;)V", true,
)

///|
/// For code to note that it's slow.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode#noteSlowCall(java.lang.String)>
pub fn StrictMode::note_slow_call(name : String) -> Unit {
  let args = m_strict_mode__note_slow_call.borrow_args(1)
  args.set_string(0, name)
  m_strict_mode__note_slow_call.invoke_static_void(args)
  args.drop_locals()
  m_strict_mode__note_slow_call.release_args()
}

///|
let m_strict_mode__set_thread_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode", b"setThreadPolicy", b"(Landroid/os/StrictMode$ThreadPolicy;)V",
  true,
)

///|
/// Sets the policy for what actions on the current thread should be detected, as well as the penalty if such actions occur.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode#setThreadPolicy(android.os.StrictMode.ThreadPolicy)>
pub fn[T : IsStrictMode_ThreadPolicy] StrictMode::set_thread_policy(
  policy : T,
) -> Unit {
  m_strict_mode__set_thread_policy.invoke_static_void_obj(
    policy.as_strict_mode_thread_policy().as_jobject(),
  )
}

///|
let m_strict_mode__set_vm_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode", b"setVmPolicy", b"(Landroid/os/StrictMode$VmPolicy;)V",
  true,
)

///|
/// Sets the policy for what actions in the VM process (on any thread) should be detected, as well as the penalty if such actions occur.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode#setVmPolicy(android.os.StrictMode.VmPolicy)>
pub fn[T : IsStrictMode_VmPolicy] StrictMode::set_vm_policy(policy : T) -> Unit {
  m_strict_mode__set_vm_policy.invoke_static_void_obj(
    policy.as_strict_mode_vm_policy().as_jobject(),
  )
}

///|
let m_strict_mode__thread_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode", b"getThreadPolicy", b"()Landroid/os/StrictMode$ThreadPolicy;",
  true,
)

///|
/// Returns the current thread's policy.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode#getThreadPolicy()>
pub fn StrictMode::thread_policy() -> StrictMode_ThreadPolicy? {
  let value = m_strict_mode__thread_policy.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(StrictMode_ThreadPolicy::from_jobject(obj))
  }
}

///|
let m_strict_mode__vm_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode", b"getVmPolicy", b"()Landroid/os/StrictMode$VmPolicy;",
  true,
)

///|
/// Gets the current VM policy.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode#getVmPolicy()>
pub fn StrictMode::vm_policy() -> StrictMode_VmPolicy? {
  let value = m_strict_mode__vm_policy.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(StrictMode_VmPolicy::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StrictMode::cast(obj : T) -> StrictMode? {
  @JniRuntime.cast(obj.as_jobject())
}
