///|
/// API for gathering and querying instruction counts.
/// Docs: <https://developer.android.com/reference/android/os/Debug.InstructionCount>
/// java: android.os.Debug$InstructionCount
pub struct Debug_InstructionCount(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Debug_InstructionCount with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Debug_InstructionCount with fn from_jobject(
  obj,
) {
  Debug_InstructionCount(obj)
}

///|
pub impl @JniRuntime.JavaObject for Debug_InstructionCount with fn static_class_name() {
  Some(b"android/os/Debug$InstructionCount")
}

///|
pub impl Eq for Debug_InstructionCount with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Debug_InstructionCount with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Debug_InstructionCount with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Debug_InstructionCount with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Debug_InstructionCount with Eq::{equal, not_equal}

///|
pub extend Debug_InstructionCount with Hash::{hash_combine, hash}

///|
pub extend Debug_InstructionCount with Show::{output, to_string}

///|
pub impl @debug.Debug for Debug_InstructionCount with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Debug_InstructionCount",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Debug_InstructionCount with @debug.Debug::{to_repr}

///|
pub(open) trait IsDebug_InstructionCount {
  fn as_debug_instruction_count(Self) -> Debug_InstructionCount
}

///|
pub impl IsDebug_InstructionCount for Debug_InstructionCount with fn as_debug_instruction_count(
  self,
) {
  self
}

///|
pub extend Debug_InstructionCount with IsDebug_InstructionCount::{
  as_debug_instruction_count,
}

///|
pub impl @JavaLang.IsObject for Debug_InstructionCount with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Debug_InstructionCount with @JavaLang.IsObject::{as_object}

///|
let m_debug_instruction_count__collect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$InstructionCount", b"collect", b"()Z", false,
)

///|
/// Collect instruction counts.
/// Docs: <https://developer.android.com/reference/android/os/Debug.InstructionCount#collect()>
pub fn Debug_InstructionCount::collect(self : Debug_InstructionCount) -> Bool {
  let value = m_debug_instruction_count__collect.invoke_bool_0(self.0)
  value
}

///|
let m_debug_instruction_count__global_method_invocations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$InstructionCount", b"globalMethodInvocations", b"()I", false,
)

///|
/// Return the total number of method-invocation instructions executed globally.
/// Docs: <https://developer.android.com/reference/android/os/Debug.InstructionCount#globalMethodInvocations()>
pub fn Debug_InstructionCount::global_method_invocations(
  self : Debug_InstructionCount,
) -> Int32 {
  let value = m_debug_instruction_count__global_method_invocations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_debug_instruction_count__global_total : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$InstructionCount", b"globalTotal", b"()I", false,
)

///|
/// Return the total number of instructions executed globally (i.e.
/// Docs: <https://developer.android.com/reference/android/os/Debug.InstructionCount#globalTotal()>
pub fn Debug_InstructionCount::global_total(
  self : Debug_InstructionCount,
) -> Int32 {
  let value = m_debug_instruction_count__global_total.invoke_i32_0(self.0)
  value
}

///|
let m_debug_instruction_count__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$InstructionCount", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.InstructionCount#InstructionCount()>
pub fn Debug_InstructionCount::new() -> Debug_InstructionCount {
  let made = m_debug_instruction_count__new.invoke_new_0()
  match made {
    Some(obj) => Debug_InstructionCount::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Debug_InstructionCount::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_debug_instruction_count__reset_and_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$InstructionCount", b"resetAndStart", b"()Z", false,
)

///|
/// Reset counters and ensure counts are running.
/// Docs: <https://developer.android.com/reference/android/os/Debug.InstructionCount#resetAndStart()>
pub fn Debug_InstructionCount::reset_and_start(
  self : Debug_InstructionCount,
) -> Bool {
  let value = m_debug_instruction_count__reset_and_start.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Debug_InstructionCount::cast(
  obj : T,
) -> Debug_InstructionCount? {
  @JniRuntime.cast(obj.as_jobject())
}
