///|
/// Base class for code that receives and handles broadcast intents sent by `android.content.Context#sendBroadcast(Intent)`.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver>
/// java: android.content.BroadcastReceiver
pub struct BroadcastReceiver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BroadcastReceiver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BroadcastReceiver with fn from_jobject(obj) {
  BroadcastReceiver(obj)
}

///|
pub impl @JniRuntime.JavaObject for BroadcastReceiver with fn static_class_name() {
  Some(b"android/content/BroadcastReceiver")
}

///|
pub impl Eq for BroadcastReceiver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BroadcastReceiver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BroadcastReceiver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BroadcastReceiver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BroadcastReceiver with Eq::{equal, not_equal}

///|
pub extend BroadcastReceiver with Hash::{hash_combine, hash}

///|
pub extend BroadcastReceiver with Show::{output, to_string}

///|
pub impl @debug.Debug for BroadcastReceiver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BroadcastReceiver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BroadcastReceiver with @debug.Debug::{to_repr}

///|
pub(open) trait IsBroadcastReceiver {
  fn as_broadcast_receiver(Self) -> BroadcastReceiver
}

///|
pub impl IsBroadcastReceiver for BroadcastReceiver with fn as_broadcast_receiver(
  self,
) {
  self
}

///|
pub extend BroadcastReceiver with IsBroadcastReceiver::{as_broadcast_receiver}

///|
pub impl @JavaLang.IsObject for BroadcastReceiver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BroadcastReceiver with @JavaLang.IsObject::{as_object}

///|
let m_broadcast_receiver__abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"abortBroadcast", b"()V", false,
)

///|
/// Sets the flag indicating that this receiver should abort the current broadcast; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#abortBroadcast()>
pub fn BroadcastReceiver::abort_broadcast(self : BroadcastReceiver) -> Unit {
  m_broadcast_receiver__abort_broadcast.invoke_void_0(self.0)
}

///|
let m_broadcast_receiver__clear_abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"clearAbortBroadcast", b"()V", false,
)

///|
/// Clears the flag indicating that this receiver should abort the current broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#clearAbortBroadcast()>
pub fn BroadcastReceiver::clear_abort_broadcast(
  self : BroadcastReceiver,
) -> Unit {
  m_broadcast_receiver__clear_abort_broadcast.invoke_void_0(self.0)
}

///|
let m_broadcast_receiver__debug_unregister : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"getDebugUnregister", b"()Z", false,
)

///|
/// Return the last value given to `#setDebugUnregister`.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getDebugUnregister()>
pub fn BroadcastReceiver::debug_unregister(self : BroadcastReceiver) -> Bool {
  let value = m_broadcast_receiver__debug_unregister.invoke_bool_0(self.0)
  value
}

///|
let m_broadcast_receiver__get_abort_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"getAbortBroadcast", b"()Z", false,
)

///|
/// Returns the flag indicating whether or not this receiver should abort the current broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getAbortBroadcast()>
pub fn BroadcastReceiver::get_abort_broadcast(self : BroadcastReceiver) -> Bool {
  let value = m_broadcast_receiver__get_abort_broadcast.invoke_bool_0(self.0)
  value
}

///|
let m_broadcast_receiver__get_result_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"getResultExtras", b"(Z)Landroid/os/Bundle;",
  false,
)

///|
/// Retrieve the current result extra data, as set by the previous receiver.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getResultExtras(boolean)>
pub fn BroadcastReceiver::get_result_extras(
  self : BroadcastReceiver,
  make_map : Bool,
) -> @AndroidOs.Bundle? {
  let args = m_broadcast_receiver__get_result_extras.borrow_args(1)
  args.set_bool(0, make_map)
  let value = m_broadcast_receiver__get_result_extras.invoke_obj(self.0, args)
  m_broadcast_receiver__get_result_extras.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_broadcast_receiver__go_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"goAsync", b"()Landroid/content/BroadcastReceiver$PendingResult;",
  false,
)

///|
/// This can be called by an application in `#onReceive` to allow it to keep the broadcast active after returning from that function.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#goAsync()>
pub fn BroadcastReceiver::go_async(
  self : BroadcastReceiver,
) -> BroadcastReceiver_PendingResult? {
  let value = m_broadcast_receiver__go_async.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BroadcastReceiver_PendingResult::from_jobject(obj))
  }
}

///|
let m_broadcast_receiver__is_initial_sticky_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"isInitialStickyBroadcast", b"()Z", false,
)

///|
/// Returns true if the receiver is currently processing the initial value of a sticky broadcast -- that is, the value that was last broadcast and is currently held in the sticky cache,
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#isInitialStickyBroadcast()>
pub fn BroadcastReceiver::is_initial_sticky_broadcast(
  self : BroadcastReceiver,
) -> Bool {
  let value = m_broadcast_receiver__is_initial_sticky_broadcast.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_broadcast_receiver__is_ordered_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"isOrderedBroadcast", b"()Z", false,
)

///|
/// Returns true if the receiver is currently processing an ordered broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#isOrderedBroadcast()>
pub fn BroadcastReceiver::is_ordered_broadcast(
  self : BroadcastReceiver,
) -> Bool {
  let value = m_broadcast_receiver__is_ordered_broadcast.invoke_bool_0(self.0)
  value
}

///|
let m_broadcast_receiver__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"<init>", b"()V", false,
)

///|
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

///|
let m_broadcast_receiver__on_receive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"onReceive", b"(Landroid/content/Context;Landroid/content/Intent;)V",
  false,
)

///|
/// This method is called when the BroadcastReceiver is receiving an Intent broadcast.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#onReceive(android.content.Context,%20android.content.Intent)>
pub fn[T0 : IsContext, T1 : IsIntent] BroadcastReceiver::on_receive(
  self : BroadcastReceiver,
  context : T0,
  intent : T1,
) -> Unit {
  m_broadcast_receiver__on_receive.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    intent.as_intent().as_jobject(),
  )
}

///|
let m_broadcast_receiver__peek_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"peekService", b"(Landroid/content/Context;Landroid/content/Intent;)Landroid/os/IBinder;",
  false,
)

///|
/// Provide a binder to an already-bound service.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#peekService(android.content.Context,%20android.content.Intent)>
pub fn[T0 : IsContext, T1 : IsIntent] BroadcastReceiver::peek_service(
  self : BroadcastReceiver,
  my_context : T0,
  service : T1,
) -> @AndroidOs.IBinder? {
  let value = m_broadcast_receiver__peek_service.invoke_obj_obj_obj(
    self.0,
    my_context.as_context().as_jobject(),
    service.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_broadcast_receiver__result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"getResultCode", b"()I", false,
)

///|
/// Retrieve the current result code, as set by the previous receiver.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getResultCode()>
pub fn BroadcastReceiver::result_code(self : BroadcastReceiver) -> Int32 {
  let value = m_broadcast_receiver__result_code.invoke_i32_0(self.0)
  value
}

///|
let m_broadcast_receiver__result_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"getResultData", b"()Ljava/lang/String;",
  false,
)

///|
/// Retrieve the current result data, as set by the previous receiver.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getResultData()>
pub fn BroadcastReceiver::result_data(self : BroadcastReceiver) -> String? {
  let value = m_broadcast_receiver__result_data.invoke_string_0(self.0)
  value
}

///|
let m_broadcast_receiver__sent_from_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"getSentFromPackage", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the package name of the app that initially sent this broadcast.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getSentFromPackage()>
pub fn BroadcastReceiver::sent_from_package(
  self : BroadcastReceiver,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_receiver__sent_from_package.invoke_string_0(self.0)
  value
}

///|
pub fn BroadcastReceiver::sent_from_package_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_receiver__sent_from_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"getSentFromUid", b"()I", false,
)

///|
/// Returns the uid of the app that initially sent this broadcast.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#getSentFromUid()>
pub fn BroadcastReceiver::sent_from_uid(
  self : BroadcastReceiver,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_broadcast_receiver__sent_from_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn BroadcastReceiver::sent_from_uid_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_broadcast_receiver__set_debug_unregister : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"setDebugUnregister", b"(Z)V", false,
)

///|
/// Control inclusion of debugging help for mismatched calls to `Context#registerReceiver(BroadcastReceiver, IntentFilter)` Context.registerReceiver()}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setDebugUnregister(boolean)>
pub fn BroadcastReceiver::set_debug_unregister(
  self : BroadcastReceiver,
  debug : Bool,
) -> Unit {
  m_broadcast_receiver__set_debug_unregister.invoke_void_bool(self.0, debug)
}

///|
let m_broadcast_receiver__set_ordered_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"setOrderedHint", b"(Z)V", false,
)

///|
/// For internal use, sets the hint about whether this BroadcastReceiver is running in ordered mode.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setOrderedHint(boolean)>
pub fn BroadcastReceiver::set_ordered_hint(
  self : BroadcastReceiver,
  is_ordered : Bool,
) -> Unit {
  m_broadcast_receiver__set_ordered_hint.invoke_void_bool(self.0, is_ordered)
}

///|
let m_broadcast_receiver__set_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"setResult", b"(ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Change all of the result data returned from this broadcasts; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setResult(int,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BroadcastReceiver::set_result(
  self : BroadcastReceiver,
  code : Int32,
  data : String,
  extras : T,
) -> Unit {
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

///|
let m_broadcast_receiver__set_result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"setResultCode", b"(I)V", false,
)

///|
/// Change the current result code of this broadcast; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setResultCode(int)>
pub fn BroadcastReceiver::set_result_code(
  self : BroadcastReceiver,
  code : Int32,
) -> Unit {
  m_broadcast_receiver__set_result_code.invoke_void_i32(self.0, code)
}

///|
let m_broadcast_receiver__set_result_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"setResultData", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Change the current result data of this broadcast; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setResultData(java.lang.String)>
pub fn BroadcastReceiver::set_result_data(
  self : BroadcastReceiver,
  data : String,
) -> Unit {
  let args = m_broadcast_receiver__set_result_data.borrow_args(1)
  args.set_string(0, data)
  m_broadcast_receiver__set_result_data.invoke_void(self.0, args)
  args.drop_locals()
  m_broadcast_receiver__set_result_data.release_args()
}

///|
let m_broadcast_receiver__set_result_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/BroadcastReceiver", b"setResultExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Change the current result extras of this broadcast; only works with broadcasts sent through `Context#sendOrderedBroadcast(Intent, String)` Context.sendOrderedBroadcast}.
/// Docs: <https://developer.android.com/reference/android/content/BroadcastReceiver#setResultExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BroadcastReceiver::set_result_extras(
  self : BroadcastReceiver,
  extras : T,
) -> Unit {
  m_broadcast_receiver__set_result_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BroadcastReceiver::cast(
  obj : T,
) -> BroadcastReceiver? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.content.BroadcastReceiver`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait BroadcastReceiverImpl {
  fn on_receive(Self, BroadcastReceiver, Context?, Intent?) -> Unit raise
}

///|
fn dispatch_broadcast_receiver_impl(
  target : &BroadcastReceiverImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : BroadcastReceiver = BroadcastReceiver::from_jobject(obj)
  match key {
    "on_receive" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(Context::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(Intent::from_jobject(obj))
      }
      target.on_receive(host, a0, a1)
      None
    }
    _ => None
  }
}

///|
let m_broadcast_receiver_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/content/BroadcastReceiver", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.android.content.BroadcastReceiver` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn BroadcastReceiver::from_impl(
  target : &BroadcastReceiverImpl,
) -> BroadcastReceiver raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override((obj, key, args) => {
    dispatch_broadcast_receiver_impl(target, obj, key, args)
  })
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_broadcast_receiver_impl_new.invoke_new(args)
  match made {
    Some(obj) => BroadcastReceiver::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.content.BroadcastReceiver` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `BroadcastReceiver::replace_impl_factory` to swap it.
pub fn BroadcastReceiver::register_impl_factory(
  make : (BroadcastReceiver) -> &BroadcastReceiverImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/content/BroadcastReceiver",
    obj => {
      let target = make(BroadcastReceiver::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_broadcast_receiver_impl(target, stub, key, args)
      })
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.content.BroadcastReceiver`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn BroadcastReceiver::replace_impl_factory(
  make : (BroadcastReceiver) -> &BroadcastReceiverImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/content/BroadcastReceiver",
    obj => {
      let target = make(BroadcastReceiver::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_broadcast_receiver_impl(target, stub, key, args)
      })
    },
  )
}

///|
/// `mbt.sub.android.content.BroadcastReceiver`, for `Class` arguments and manifests.
pub fn BroadcastReceiver::impl_class_name() -> String {
  "mbt.sub.android.content.BroadcastReceiver"
}
