/// Base class for code that receives and handles broadcast intents sent by `android.content.Context#sendBroadcast(Intent)`.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver>
/// java: android.content.BroadcastReceiver
pub struct BroadcastReceiver(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for BroadcastReceiver with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for BroadcastReceiver with from_jobject(obj) {
  BroadcastReceiver(obj)
}

pub impl @JniRuntime.JavaObject for BroadcastReceiver with static_class_name() {
  Some(b"android/content/BroadcastReceiver")
}

pub impl Eq for BroadcastReceiver with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for BroadcastReceiver with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for BroadcastReceiver with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BroadcastReceiver with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BroadcastReceiver with Eq::{equal, not_equal}

pub extend BroadcastReceiver with Hash::{hash_combine, hash}

pub extend BroadcastReceiver with Show::{output, to_string}

pub impl @debug.Debug for BroadcastReceiver with to_repr(self) {
  @debug.Repr::opaque_("BroadcastReceiver", @debug.Repr::literal(self.0.to_string()))
}

pub extend BroadcastReceiver with @debug.Debug::{to_repr}

pub(open) trait IsBroadcastReceiver {
  as_broadcast_receiver(Self) -> BroadcastReceiver
}

pub impl IsBroadcastReceiver for BroadcastReceiver with as_broadcast_receiver(self) {
  self
}

pub extend BroadcastReceiver with IsBroadcastReceiver::{as_broadcast_receiver}

pub impl @JavaLang.IsObject for BroadcastReceiver with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend BroadcastReceiver with @JavaLang.IsObject::{as_object}

let m_broadcast_receiver__abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"abortBroadcast", b"()V", false)
/// Sets the flag indicating that this receiver should abort the current broadcast; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#abortBroadcast()>
pub fn BroadcastReceiver::abort_broadcast(self : BroadcastReceiver) -> Unit {
  m_broadcast_receiver__abort_broadcast.invoke_void_0(self.0)
}

let m_broadcast_receiver__clear_abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"clearAbortBroadcast", b"()V", false)
/// Clears the flag indicating that this receiver should abort the current broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#clearAbortBroadcast()>
pub fn BroadcastReceiver::clear_abort_broadcast(self : BroadcastReceiver) -> Unit {
  m_broadcast_receiver__clear_abort_broadcast.invoke_void_0(self.0)
}

let m_broadcast_receiver__debug_unregister : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"getDebugUnregister", b"()Z", false)
/// Return the last value given to `#setDebugUnregister`.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getDebugUnregister()>
pub fn BroadcastReceiver::debug_unregister(self : BroadcastReceiver) -> Bool {
  let value = m_broadcast_receiver__debug_unregister.invoke_bool_0(self.0)
  value
}

let m_broadcast_receiver__get_abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"getAbortBroadcast", b"()Z", false)
/// Returns the flag indicating whether or not this receiver should abort the current broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getAbortBroadcast()>
pub fn BroadcastReceiver::get_abort_broadcast(self : BroadcastReceiver) -> Bool {
  let value = m_broadcast_receiver__get_abort_broadcast.invoke_bool_0(self.0)
  value
}

let m_broadcast_receiver__get_result_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"getResultExtras", b"(Z)Landroid/os/Bundle;", false)
/// Retrieve the current result extra data, as set by the previous receiver.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getResultExtras(boolean)>
pub fn BroadcastReceiver::get_result_extras(self : BroadcastReceiver, make_map : Bool) -> @AndroidOs.Bundle? {
  let args = m_broadcast_receiver__get_result_extras.borrow_args(1)
  args.set_bool(0, make_map)
  let value = m_broadcast_receiver__get_result_extras.invoke_obj(self.0, args)
  m_broadcast_receiver__get_result_extras.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

let m_broadcast_receiver__go_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"goAsync", b"()Landroid/content/BroadcastReceiver$PendingResult;", false)
/// This can be called by an application in `#onReceive` to allow it to keep the broadcast active after returning from that function.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#goAsync()>
pub fn BroadcastReceiver::go_async(self : BroadcastReceiver) -> BroadcastReceiver_PendingResult? {
  let value = m_broadcast_receiver__go_async.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BroadcastReceiver_PendingResult::from_jobject(obj))
  }
}

let m_broadcast_receiver__is_initial_sticky_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"isInitialStickyBroadcast", b"()Z", false)
/// Returns true if the receiver is currently processing the initial value of a sticky broadcast -- that is, the value that was last broadcast and is currently held in the sticky cache,
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#isInitialStickyBroadcast()>
pub fn BroadcastReceiver::is_initial_sticky_broadcast(self : BroadcastReceiver) -> Bool {
  let value = m_broadcast_receiver__is_initial_sticky_broadcast.invoke_bool_0(self.0)
  value
}

let m_broadcast_receiver__is_ordered_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"isOrderedBroadcast", b"()Z", false)
/// Returns true if the receiver is currently processing an ordered broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#isOrderedBroadcast()>
pub fn BroadcastReceiver::is_ordered_broadcast(self : BroadcastReceiver) -> Bool {
  let value = m_broadcast_receiver__is_ordered_broadcast.invoke_bool_0(self.0)
  value
}

let m_broadcast_receiver__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#BroadcastReceiver()>
pub fn BroadcastReceiver::new() -> BroadcastReceiver {
  let made = m_broadcast_receiver__new.invoke_new_0()
  match made {
    Some(obj) => BroadcastReceiver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BroadcastReceiver::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_broadcast_receiver__on_receive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"onReceive", b"(Landroid/content/Context;Landroid/content/Intent;)V", false)
/// This method is called when the BroadcastReceiver is receiving an Intent broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#onReceive(android.content.Context,%20android.content.Intent)>
pub fn[T0 : IsContext, T1 : IsIntent] BroadcastReceiver::on_receive(self : BroadcastReceiver, context : T0, intent : T1) -> Unit {
  let args = m_broadcast_receiver__on_receive.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  m_broadcast_receiver__on_receive.invoke_void(self.0, args)
  m_broadcast_receiver__on_receive.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_broadcast_receiver__peek_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"peekService", b"(Landroid/content/Context;Landroid/content/Intent;)Landroid/os/IBinder;", false)
/// Provide a binder to an already-bound service.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#peekService(android.content.Context,%20android.content.Intent)>
pub fn[T0 : IsContext, T1 : IsIntent] BroadcastReceiver::peek_service(self : BroadcastReceiver, my_context : T0, service : T1) -> @AndroidOs.IBinder? {
  let args = m_broadcast_receiver__peek_service.borrow_args(2)
  let held0 = my_context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = service.as_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_broadcast_receiver__peek_service.invoke_obj(self.0, args)
  m_broadcast_receiver__peek_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

let m_broadcast_receiver__result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"getResultCode", b"()I", false)
/// Retrieve the current result code, as set by the previous receiver.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getResultCode()>
pub fn BroadcastReceiver::result_code(self : BroadcastReceiver) -> Int {
  let value = m_broadcast_receiver__result_code.invoke_i32_0(self.0)
  value
}

let m_broadcast_receiver__result_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"getResultData", b"()Ljava/lang/String;", false)
/// Retrieve the current result data, as set by the previous receiver.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getResultData()>
pub fn BroadcastReceiver::result_data(self : BroadcastReceiver) -> String? {
  let value = m_broadcast_receiver__result_data.invoke_string_0(self.0)
  value
}

let m_broadcast_receiver__sent_from_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"getSentFromPackage", b"()Ljava/lang/String;", false)
/// Returns the package name of the app that initially sent this broadcast.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getSentFromPackage()>
pub fn BroadcastReceiver::sent_from_package(self : BroadcastReceiver) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_receiver__sent_from_package.invoke_string_0(self.0)
  value
}
pub fn BroadcastReceiver::sent_from_package_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_broadcast_receiver__sent_from_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"getSentFromUid", b"()I", false)
/// Returns the uid of the app that initially sent this broadcast.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getSentFromUid()>
pub fn BroadcastReceiver::sent_from_uid(self : BroadcastReceiver) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_receiver__sent_from_uid.invoke_i32_0(self.0)
  value
}
pub fn BroadcastReceiver::sent_from_uid_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_broadcast_receiver__set_debug_unregister : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"setDebugUnregister", b"(Z)V", false)
/// Control inclusion of debugging help for mismatched calls to `Context#registerReceiver(BroadcastReceiver, IntentFilter)` Context.registerReceiver()}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setDebugUnregister(boolean)>
pub fn BroadcastReceiver::set_debug_unregister(self : BroadcastReceiver, debug : Bool) -> Unit {
  m_broadcast_receiver__set_debug_unregister.invoke_void_bool(self.0, debug)
}

let m_broadcast_receiver__set_ordered_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"setOrderedHint", b"(Z)V", false)
/// For internal use, sets the hint about whether this BroadcastReceiver is running in ordered mode.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setOrderedHint(boolean)>
pub fn BroadcastReceiver::set_ordered_hint(self : BroadcastReceiver, is_ordered : Bool) -> Unit {
  m_broadcast_receiver__set_ordered_hint.invoke_void_bool(self.0, is_ordered)
}

let m_broadcast_receiver__set_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"setResult", b"(ILjava/lang/String;Landroid/os/Bundle;)V", false)
/// Change all of the result data returned from this broadcasts; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setResult(int,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BroadcastReceiver::set_result(self : BroadcastReceiver, code : Int, data : String, extras : T) -> Unit {
  let args = m_broadcast_receiver__set_result.borrow_args(3)
  args.set_i32(0, code)
  args.set_string(1, data)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_broadcast_receiver__set_result.invoke_void(self.0, args)
  args.drop_locals()
  m_broadcast_receiver__set_result.release_args()
  @JniRuntime.keepalive(held2)
}

let m_broadcast_receiver__set_result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"setResultCode", b"(I)V", false)
/// Change the current result code of this broadcast; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setResultCode(int)>
pub fn BroadcastReceiver::set_result_code(self : BroadcastReceiver, code : Int) -> Unit {
  m_broadcast_receiver__set_result_code.invoke_void_i32(self.0, code)
}

let m_broadcast_receiver__set_result_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"setResultData", b"(Ljava/lang/String;)V", false)
/// Change the current result data of this broadcast; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setResultData(java.lang.String)>
pub fn BroadcastReceiver::set_result_data(self : BroadcastReceiver, data : String) -> Unit {
  let args = m_broadcast_receiver__set_result_data.borrow_args(1)
  args.set_string(0, data)
  m_broadcast_receiver__set_result_data.invoke_void(self.0, args)
  args.drop_locals()
  m_broadcast_receiver__set_result_data.release_args()
}

let m_broadcast_receiver__set_result_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/BroadcastReceiver", b"setResultExtras", b"(Landroid/os/Bundle;)V", false)
/// Change the current result extras of this broadcast; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setResultExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BroadcastReceiver::set_result_extras(self : BroadcastReceiver, extras : T) -> Unit {
  m_broadcast_receiver__set_result_extras.invoke_void_obj(self.0, extras.as_bundle().as_jobject())
}

pub fn[T : @JniRuntime.JavaObject] BroadcastReceiver::cast(obj : T) -> BroadcastReceiver? {
  @JniRuntime.cast(obj.as_jobject())
}

