///|
/// Class that implements the condition variable locking paradigm.
/// Docs: <https://developer.android.com/reference/android/os/ConditionVariable>
/// java: android.os.ConditionVariable
pub struct ConditionVariable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConditionVariable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConditionVariable with fn from_jobject(obj) {
  ConditionVariable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConditionVariable with fn static_class_name() {
  Some(b"android/os/ConditionVariable")
}

///|
pub impl Eq for ConditionVariable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConditionVariable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConditionVariable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConditionVariable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConditionVariable with Eq::{equal, not_equal}

///|
pub extend ConditionVariable with Hash::{hash_combine, hash}

///|
pub extend ConditionVariable with Show::{output, to_string}

///|
pub impl @debug.Debug for ConditionVariable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConditionVariable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConditionVariable with @debug.Debug::{to_repr}

///|
pub(open) trait IsConditionVariable {
  fn as_condition_variable(Self) -> ConditionVariable
}

///|
pub impl IsConditionVariable for ConditionVariable with fn as_condition_variable(
  self,
) {
  self
}

///|
pub extend ConditionVariable with IsConditionVariable::{as_condition_variable}

///|
pub impl @JavaLang.IsObject for ConditionVariable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConditionVariable with @JavaLang.IsObject::{as_object}

///|
let m_condition_variable__block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ConditionVariable", b"block", b"()V", false,
)

///|
/// Block the current thread until the condition is opened.
/// Docs: <https://developer.android.com/reference/android/os/ConditionVariable#block()>
pub fn ConditionVariable::block(self : ConditionVariable) -> Unit {
  m_condition_variable__block.invoke_void_0(self.0)
}

///|
let m_condition_variable__block_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ConditionVariable", b"block", b"(J)Z", false,
)

///|
/// Block the current thread until the condition is opened or until timeoutMs milliseconds have passed.
/// Docs: <https://developer.android.com/reference/android/os/ConditionVariable#block(long)>
pub fn ConditionVariable::block_long(
  self : ConditionVariable,
  timeout_ms : Int64,
) -> Bool {
  let args = m_condition_variable__block_long.borrow_args(1)
  args.set_i64(0, timeout_ms)
  let value = m_condition_variable__block_long.invoke_bool(self.0, args)
  m_condition_variable__block_long.release_args()
  value
}

///|
let m_condition_variable__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ConditionVariable", b"close", b"()V", false,
)

///|
/// Reset the condition to the closed state.
/// Docs: <https://developer.android.com/reference/android/os/ConditionVariable#close()>
pub fn ConditionVariable::close(self : ConditionVariable) -> Unit {
  m_condition_variable__close.invoke_void_0(self.0)
}

///|
let m_condition_variable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ConditionVariable", b"<init>", b"()V", false,
)

///|
/// Create the ConditionVariable in the default closed state.
/// Docs: <https://developer.android.com/reference/android/os/ConditionVariable#ConditionVariable()>
pub fn ConditionVariable::new() -> ConditionVariable {
  let made = m_condition_variable__new.invoke_new_0()
  match made {
    Some(obj) => ConditionVariable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConditionVariable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_condition_variable__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ConditionVariable", b"<init>", b"(Z)V", false,
)

///|
/// Create the ConditionVariable with the given state.
/// Docs: <https://developer.android.com/reference/android/os/ConditionVariable#ConditionVariable(boolean)>
pub fn ConditionVariable::new_bool(state : Bool) -> ConditionVariable {
  let args = m_condition_variable__new_bool.borrow_args(1)
  args.set_bool(0, state)
  let made = m_condition_variable__new_bool.invoke_new(args)
  m_condition_variable__new_bool.release_args()
  match made {
    Some(obj) => ConditionVariable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConditionVariable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_condition_variable__open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ConditionVariable", b"open", b"()V", false,
)

///|
/// Open the condition, and release all threads that are blocked.
/// Docs: <https://developer.android.com/reference/android/os/ConditionVariable#open()>
pub fn ConditionVariable::open(self : ConditionVariable) -> Unit {
  m_condition_variable__open.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConditionVariable::cast(
  obj : T,
) -> ConditionVariable? {
  @JniRuntime.cast(obj.as_jobject())
}
