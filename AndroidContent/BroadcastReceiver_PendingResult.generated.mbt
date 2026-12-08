///|
/// State for a result that is pending for a broadcast receiver.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult>
/// java: android.content.BroadcastReceiver$PendingResult
pub struct BroadcastReceiver_PendingResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BroadcastReceiver_PendingResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BroadcastReceiver_PendingResult with fn from_jobject(
  obj,
) {
  BroadcastReceiver_PendingResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for BroadcastReceiver_PendingResult with fn static_class_name() {
  Some(b"android/content/BroadcastReceiver$PendingResult")
}

///|
pub impl Eq for BroadcastReceiver_PendingResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BroadcastReceiver_PendingResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BroadcastReceiver_PendingResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BroadcastReceiver_PendingResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BroadcastReceiver_PendingResult with Eq::{equal, not_equal}

///|
pub extend BroadcastReceiver_PendingResult with Hash::{hash_combine, hash}

///|
pub extend BroadcastReceiver_PendingResult with Show::{output, to_string}

///|
pub impl @debug.Debug for BroadcastReceiver_PendingResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BroadcastReceiver_PendingResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BroadcastReceiver_PendingResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsBroadcastReceiver_PendingResult {
  fn as_broadcast_receiver_pending_result(Self) -> BroadcastReceiver_PendingResult
}

///|
pub impl IsBroadcastReceiver_PendingResult for BroadcastReceiver_PendingResult with fn as_broadcast_receiver_pending_result(
  self,
) {
  self
}

///|
pub extend BroadcastReceiver_PendingResult with IsBroadcastReceiver_PendingResult::{
  as_broadcast_receiver_pending_result,
}

///|
pub impl @JavaLang.IsObject for BroadcastReceiver_PendingResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BroadcastReceiver_PendingResult with @JavaLang.IsObject::{as_object}

///|
let m_broadcast_receiver_pending_result__abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"abortBroadcast", b"()V",
  false,
)

///|
/// Version of `BroadcastReceiver#abortBroadcast()` BroadcastReceiver.abortBroadcast()} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#abortBroadcast()>
pub fn BroadcastReceiver_PendingResult::abort_broadcast(
  self : BroadcastReceiver_PendingResult,
) -> Unit {
  m_broadcast_receiver_pending_result__abort_broadcast.invoke_void_0(self.0)
}

///|
let m_broadcast_receiver_pending_result__clear_abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"clearAbortBroadcast", b"()V",
  false,
)

///|
/// Version of `BroadcastReceiver#clearAbortBroadcast()` BroadcastReceiver.clearAbortBroadcast()} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#clearAbortBroadcast()>
pub fn BroadcastReceiver_PendingResult::clear_abort_broadcast(
  self : BroadcastReceiver_PendingResult,
) -> Unit {
  m_broadcast_receiver_pending_result__clear_abort_broadcast.invoke_void_0(
    self.0,
  )
}

///|
let m_broadcast_receiver_pending_result__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"finish", b"()V", false,
)

///|
/// Finish the broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#finish()>
pub fn BroadcastReceiver_PendingResult::finish(
  self : BroadcastReceiver_PendingResult,
) -> Unit {
  m_broadcast_receiver_pending_result__finish.invoke_void_0(self.0)
}

///|
let m_broadcast_receiver_pending_result__get_abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"getAbortBroadcast", b"()Z",
  false,
)

///|
/// Version of `BroadcastReceiver#getAbortBroadcast()` BroadcastReceiver.getAbortBroadcast()} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#getAbortBroadcast()>
pub fn BroadcastReceiver_PendingResult::get_abort_broadcast(
  self : BroadcastReceiver_PendingResult,
) -> Bool {
  let value = m_broadcast_receiver_pending_result__get_abort_broadcast.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_broadcast_receiver_pending_result__get_result_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"getResultExtras", b"(Z)Landroid/os/Bundle;",
  false,
)

///|
/// Version of `BroadcastReceiver#getResultExtras(boolean)` BroadcastReceiver.getResultExtras(boolean)} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#getResultExtras(boolean)>
pub fn BroadcastReceiver_PendingResult::get_result_extras(
  self : BroadcastReceiver_PendingResult,
  make_map : Bool,
) -> @AndroidOs.Bundle? {
  let args = m_broadcast_receiver_pending_result__get_result_extras.borrow_args(
    1,
  )
  args.set_bool(0, make_map)
  let value = m_broadcast_receiver_pending_result__get_result_extras.invoke_obj(
    self.0,
    args,
  )
  m_broadcast_receiver_pending_result__get_result_extras.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_broadcast_receiver_pending_result__result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"getResultCode", b"()I", false,
)

///|
/// Version of `BroadcastReceiver#getResultCode()` BroadcastReceiver.getResultCode()} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#getResultCode()>
pub fn BroadcastReceiver_PendingResult::result_code(
  self : BroadcastReceiver_PendingResult,
) -> Int32 {
  let value = m_broadcast_receiver_pending_result__result_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_broadcast_receiver_pending_result__result_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"getResultData", b"()Ljava/lang/String;",
  false,
)

///|
/// Version of `BroadcastReceiver#getResultData()` BroadcastReceiver.getResultData()} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#getResultData()>
pub fn BroadcastReceiver_PendingResult::result_data(
  self : BroadcastReceiver_PendingResult,
) -> String? {
  let value = m_broadcast_receiver_pending_result__result_data.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_broadcast_receiver_pending_result__set_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"setResult", b"(ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Version of `BroadcastReceiver#setResult(int, String, Bundle)` BroadcastReceiver.setResult(int, String, Bundle)} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#setResult(int,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BroadcastReceiver_PendingResult::set_result(
  self : BroadcastReceiver_PendingResult,
  code : Int32,
  data : String,
  extras : T,
) -> Unit {
  let args = m_broadcast_receiver_pending_result__set_result.borrow_args(3)
  args.set_i32(0, code)
  args.set_string(1, data)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_broadcast_receiver_pending_result__set_result.invoke_void(self.0, args)
  args.drop_locals()
  m_broadcast_receiver_pending_result__set_result.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_broadcast_receiver_pending_result__set_result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"setResultCode", b"(I)V",
  false,
)

///|
/// Version of `BroadcastReceiver#setResultCode(int)` BroadcastReceiver.setResultCode(int)} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#setResultCode(int)>
pub fn BroadcastReceiver_PendingResult::set_result_code(
  self : BroadcastReceiver_PendingResult,
  code : Int32,
) -> Unit {
  m_broadcast_receiver_pending_result__set_result_code.invoke_void_i32(
    self.0,
    code,
  )
}

///|
let m_broadcast_receiver_pending_result__set_result_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"setResultData", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Version of `BroadcastReceiver#setResultData(String)` BroadcastReceiver.setResultData(String)} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#setResultData(java.lang.String)>
pub fn BroadcastReceiver_PendingResult::set_result_data(
  self : BroadcastReceiver_PendingResult,
  data : String,
) -> Unit {
  let args = m_broadcast_receiver_pending_result__set_result_data.borrow_args(1)
  args.set_string(0, data)
  m_broadcast_receiver_pending_result__set_result_data.invoke_void(self.0, args)
  args.drop_locals()
  m_broadcast_receiver_pending_result__set_result_data.release_args()
}

///|
let m_broadcast_receiver_pending_result__set_result_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver$PendingResult", b"setResultExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Version of `BroadcastReceiver#setResultExtras(Bundle)` BroadcastReceiver.setResultExtras(Bundle)} for asynchronous broadcast handling.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver.PendingResult#setResultExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BroadcastReceiver_PendingResult::set_result_extras(
  self : BroadcastReceiver_PendingResult,
  extras : T,
) -> Unit {
  m_broadcast_receiver_pending_result__set_result_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BroadcastReceiver_PendingResult::cast(
  obj : T,
) -> BroadcastReceiver_PendingResult? {
  @JniRuntime.cast(obj.as_jobject())
}
