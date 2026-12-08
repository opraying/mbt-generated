///|
/// Takes care of the grunt work of maintaining a list of remote interfaces, typically for the use of performing callbacks from a `android.app.Service` to its clients.
/// signature: <E::Landroid/os/IInterface;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList>
/// java: android.os.RemoteCallbackList
pub struct RemoteCallbackList[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for RemoteCallbackList[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for RemoteCallbackList[E] with fn from_jobject(
  obj,
) {
  RemoteCallbackList(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for RemoteCallbackList[E] with fn static_class_name() {
  Some(b"android/os/RemoteCallbackList")
}

///|
pub impl[E] Eq for RemoteCallbackList[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for RemoteCallbackList[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for RemoteCallbackList[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteCallbackList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteCallbackList with Eq::{equal, not_equal}

///|
pub extend RemoteCallbackList with Hash::{hash_combine, hash}

///|
pub extend RemoteCallbackList with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for RemoteCallbackList[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteCallbackList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteCallbackList with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteCallbackList {
  fn as_remote_callback_list(Self) -> RemoteCallbackList[@JniRuntime.JObject]
}

///|
pub impl[E] IsRemoteCallbackList for RemoteCallbackList[E] with fn as_remote_callback_list(
  self,
) {
  RemoteCallbackList::from_jobject(self.0)
}

///|
pub extend RemoteCallbackList with IsRemoteCallbackList::{
  as_remote_callback_list,
}

///|
pub impl[E] @JavaLang.IsObject for RemoteCallbackList[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteCallbackList with @JavaLang.IsObject::{as_object}

///|
let m_remote_callback_list__begin_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"beginBroadcast", b"()I", false,
)

///|
/// Prepare to start making calls to the currently registered callbacks.
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#beginBroadcast()>
pub fn[E] RemoteCallbackList::begin_broadcast(
  self : RemoteCallbackList[E],
) -> Int32 {
  let value = m_remote_callback_list__begin_broadcast.invoke_i32_0(self.0)
  value
}

///|
let m_remote_callback_list__finish_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"finishBroadcast", b"()V", false,
)

///|
/// Clean up the state of a broadcast previously initiated by calling `#beginBroadcast`.
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#finishBroadcast()>
pub fn[E] RemoteCallbackList::finish_broadcast(
  self : RemoteCallbackList[E],
) -> Unit {
  m_remote_callback_list__finish_broadcast.invoke_void_0(self.0)
}

///|
let m_remote_callback_list__get_broadcast_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"getBroadcastCookie", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Retrieve the cookie associated with the item returned by `#getBroadcastItem(int)`.
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#getBroadcastCookie(int)>
pub fn[E] RemoteCallbackList::get_broadcast_cookie(
  self : RemoteCallbackList[E],
  index : Int32,
) -> @JavaLang.Object? {
  let value = m_remote_callback_list__get_broadcast_cookie.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_remote_callback_list__get_broadcast_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"getBroadcastItem", b"(I)Landroid/os/IInterface;",
  false,
)

///|
/// Retrieve an item in the active broadcast that was previously started with `#beginBroadcast`.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#getBroadcastItem(int)>
pub fn[E : @JniRuntime.JavaObject] RemoteCallbackList::get_broadcast_item(
  self : RemoteCallbackList[E],
  index : Int32,
) -> E? {
  let value = m_remote_callback_list__get_broadcast_item.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_remote_callback_list__get_registered_callback_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"getRegisteredCallbackCookie", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Return any cookie associated with a currently registered callback.
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#getRegisteredCallbackCookie(int)>
pub fn[E] RemoteCallbackList::get_registered_callback_cookie(
  self : RemoteCallbackList[E],
  index : Int32,
) -> @JavaLang.Object? {
  let value = m_remote_callback_list__get_registered_callback_cookie.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_remote_callback_list__get_registered_callback_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"getRegisteredCallbackItem", b"(I)Landroid/os/IInterface;",
  false,
)

///|
/// Return a currently registered callback.
/// signature: (I)TE;
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#getRegisteredCallbackItem(int)>
pub fn[E : @JniRuntime.JavaObject] RemoteCallbackList::get_registered_callback_item(
  self : RemoteCallbackList[E],
  index : Int32,
) -> E? {
  let value = m_remote_callback_list__get_registered_callback_item.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_remote_callback_list__kill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"kill", b"()V", false,
)

///|
/// Disable this callback list.
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#kill()>
pub fn[E] RemoteCallbackList::kill(self : RemoteCallbackList[E]) -> Unit {
  m_remote_callback_list__kill.invoke_void_0(self.0)
}

///|
let m_remote_callback_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#RemoteCallbackList()>
pub fn[E] RemoteCallbackList::new() -> RemoteCallbackList[E] {
  let made = m_remote_callback_list__new.invoke_new_0()
  match made {
    Some(obj) => RemoteCallbackList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteCallbackList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_callback_list__on_callback_died : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"onCallbackDied", b"(Landroid/os/IInterface;)V",
  false,
)

///|
/// Old version of `#onCallbackDied(E, Object)` that does not provide a cookie.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#onCallbackDied(android.os.IInterface)>
pub fn[E : @JniRuntime.JavaObject] RemoteCallbackList::on_callback_died(
  self : RemoteCallbackList[E],
  callback : E,
) -> Unit {
  m_remote_callback_list__on_callback_died.invoke_void_obj(
    self.0,
    callback.as_jobject(),
  )
}

///|
let m_remote_callback_list__on_callback_died_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"onCallbackDied", b"(Landroid/os/IInterface;Ljava/lang/Object;)V",
  false,
)

///|
/// Called when the process hosting a callback in the list has gone away.
/// signature: (TE;Ljava/lang/Object;)V
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#onCallbackDied(android.os.IInterface,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject, T : @JavaLang.IsObject] RemoteCallbackList::on_callback_died_object(
  self : RemoteCallbackList[E],
  callback : E,
  cookie : T,
) -> Unit {
  m_remote_callback_list__on_callback_died_object.invoke_void_obj_obj(
    self.0,
    callback.as_jobject(),
    cookie.as_object().as_jobject(),
  )
}

///|
let m_remote_callback_list__register : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"register", b"(Landroid/os/IInterface;)Z", false,
)

///|
/// Simple version of `RemoteCallbackList#register(E, Object)` that does not take a cookie object.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#register(android.os.IInterface)>
pub fn[E : @JniRuntime.JavaObject] RemoteCallbackList::register(
  self : RemoteCallbackList[E],
  callback : E,
) -> Bool {
  let value = m_remote_callback_list__register.invoke_bool_obj(
    self.0,
    callback.as_jobject(),
  )
  value
}

///|
let m_remote_callback_list__register_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"register", b"(Landroid/os/IInterface;Ljava/lang/Object;)Z",
  false,
)

///|
/// Add a new callback to the list.
/// signature: (TE;Ljava/lang/Object;)Z
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#register(android.os.IInterface,%20java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject, T : @JavaLang.IsObject] RemoteCallbackList::register_object(
  self : RemoteCallbackList[E],
  callback : E,
  cookie : T,
) -> Bool {
  let args = m_remote_callback_list__register_object.borrow_args(2)
  let held0 = callback.as_jobject()
  args.set_obj(0, held0)
  let held1 = cookie.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_remote_callback_list__register_object.invoke_bool(self.0, args)
  m_remote_callback_list__register_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_remote_callback_list__registered_callback_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"getRegisteredCallbackCount", b"()I", false,
)

///|
/// Returns the number of registered callbacks.
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#getRegisteredCallbackCount()>
pub fn[E] RemoteCallbackList::registered_callback_count(
  self : RemoteCallbackList[E],
) -> Int32 {
  let value = m_remote_callback_list__registered_callback_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_remote_callback_list__unregister : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteCallbackList", b"unregister", b"(Landroid/os/IInterface;)Z",
  false,
)

///|
/// Remove from the list a callback that was previously added with `#register`.
/// signature: (TE;)Z
/// Docs: <https://developer.android.com/reference/android/os/RemoteCallbackList#unregister(android.os.IInterface)>
pub fn[E : @JniRuntime.JavaObject] RemoteCallbackList::unregister(
  self : RemoteCallbackList[E],
  callback : E,
) -> Bool {
  let value = m_remote_callback_list__unregister.invoke_bool_obj(
    self.0,
    callback.as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, E] RemoteCallbackList::cast(
  obj : T,
) -> RemoteCallbackList[E]? {
  @JniRuntime.cast(obj.as_jobject())
}
