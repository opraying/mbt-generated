/// Base interface for a remotable object, the core part of a lightweight remote procedure call mechanism designed for high performance when performing in-process and cross-process calls.
/// Docs: <https://developer.android.com/reference/android/os/IBinder>
/// java: android.os.IBinder
pub struct IBinder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IBinder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IBinder with from_jobject(obj) {
  IBinder(obj)
}

pub impl @JniRuntime.JavaObject for IBinder with static_class_name() {
  Some(b"android/os/IBinder")
}

pub impl Eq for IBinder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IBinder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IBinder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IBinder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IBinder with Eq::{equal, not_equal}

pub extend IBinder with Hash::{hash_combine, hash}

pub extend IBinder with Show::{output, to_string}

pub impl @debug.Debug for IBinder with to_repr(self) {
  @debug.Repr::opaque_("IBinder", @debug.Repr::literal(self.0.to_string()))
}

pub extend IBinder with @debug.Debug::{to_repr}

pub(open) trait IsIBinder {
  as_i_binder(Self) -> IBinder
}

pub impl IsIBinder for IBinder with as_i_binder(self) {
  self
}

pub extend IBinder with IsIBinder::{as_i_binder}

pub impl @JavaLang.IsObject for IBinder with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend IBinder with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/os/IBinder#DUMP_TRANSACTION>
pub const IBinder_DUMP_TRANSACTION : Int = 1598311760

/// Docs: <https://developer.android.com/reference/android/os/IBinder#FIRST_CALL_TRANSACTION>
pub const IBinder_FIRST_CALL_TRANSACTION : Int = 1

/// Docs: <https://developer.android.com/reference/android/os/IBinder#FLAG_ONEWAY>
pub const IBinder_FLAG_ONEWAY : Int = 1

/// Docs: <https://developer.android.com/reference/android/os/IBinder#INTERFACE_TRANSACTION>
pub const IBinder_INTERFACE_TRANSACTION : Int = 1598968902

/// Docs: <https://developer.android.com/reference/android/os/IBinder#LAST_CALL_TRANSACTION>
pub const IBinder_LAST_CALL_TRANSACTION : Int = 16777215

/// Docs: <https://developer.android.com/reference/android/os/IBinder#LIKE_TRANSACTION>
pub const IBinder_LIKE_TRANSACTION : Int = 1598835019

/// Docs: <https://developer.android.com/reference/android/os/IBinder#PING_TRANSACTION>
pub const IBinder_PING_TRANSACTION : Int = 1599098439

/// Docs: <https://developer.android.com/reference/android/os/IBinder#TWEET_TRANSACTION>
pub const IBinder_TWEET_TRANSACTION : Int = 1599362900

let m_i_binder__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"dump", b"(Ljava/io/FileDescriptor;[Ljava/lang/String;)V", false)
/// Print the object's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#dump(java.io.FileDescriptor,%20java.lang.String[])>
pub fn[T : @JavaIo.IsFileDescriptor] IBinder::dump(self : IBinder, fd : T, args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?) -> Unit raise @JniRuntime.JniError {
  let args = m_i_binder__dump.borrow_args(2)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_i_binder__dump.invoke_void(self.0, args)
  m_i_binder__dump.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_i_binder__dump_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"dumpAsync", b"(Ljava/io/FileDescriptor;[Ljava/lang/String;)V", false)
/// Like `#dump(FileDescriptor, String[])` but always executes asynchronously.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#dumpAsync(java.io.FileDescriptor,%20java.lang.String[])>
pub fn[T : @JavaIo.IsFileDescriptor] IBinder::dump_async(self : IBinder, fd : T, args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?) -> Unit raise @JniRuntime.JniError {
  let args = m_i_binder__dump_async.borrow_args(2)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_i_binder__dump_async.invoke_void(self.0, args)
  m_i_binder__dump_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_i_binder__interface_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"getInterfaceDescriptor", b"()Ljava/lang/String;", false)
/// Get the canonical name of the interface supported by this binder.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#getInterfaceDescriptor()>
pub fn IBinder::interface_descriptor(self : IBinder) -> String? raise @JniRuntime.JniError {
  let value = m_i_binder__interface_descriptor.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

let m_i_binder__is_binder_alive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"isBinderAlive", b"()Z", false)
/// Check to see if the process that the binder is in is still alive.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#isBinderAlive()>
pub fn IBinder::is_binder_alive(self : IBinder) -> Bool {
  let value = m_i_binder__is_binder_alive.invoke_bool_0(self.0)
  value
}

let m_i_binder__link_to_death : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"linkToDeath", b"(Landroid/os/IBinder$DeathRecipient;I)V", false)
/// Register the recipient for a notification if this binder goes away.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#linkToDeath(android.os.IBinder.DeathRecipient,%20int)>
pub fn[T : IsIBinder_DeathRecipient] IBinder::link_to_death(self : IBinder, recipient : T, flags : Int) -> Unit raise @JniRuntime.JniError {
  let args = m_i_binder__link_to_death.borrow_args(2)
  let held0 = recipient.as_i_binder_death_recipient().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_i_binder__link_to_death.invoke_void(self.0, args)
  m_i_binder__link_to_death.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

let m_i_binder__ping_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"pingBinder", b"()Z", false)
/// Check to see if the object still exists.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#pingBinder()>
pub fn IBinder::ping_binder(self : IBinder) -> Bool {
  let value = m_i_binder__ping_binder.invoke_bool_0(self.0)
  value
}

let m_i_binder__query_local_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"queryLocalInterface", b"(Ljava/lang/String;)Landroid/os/IInterface;", false)
/// Attempt to retrieve a local implementation of an interface for this Binder object.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#queryLocalInterface(java.lang.String)>
pub fn IBinder::query_local_interface(self : IBinder, descriptor : String) -> IInterface? {
  let args = m_i_binder__query_local_interface.borrow_args(1)
  args.set_string(0, descriptor)
  let value = m_i_binder__query_local_interface.invoke_obj(self.0, args)
  args.drop_locals()
  m_i_binder__query_local_interface.release_args()
  match value {
    None => None
    Some(obj) => Some(IInterface::from_jobject(obj))
  }
}

let m_i_binder__suggested_max_ipc_size_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"getSuggestedMaxIpcSizeBytes", b"()I", true)
/// Limit that should be placed on IPC sizes, in bytes, to keep them safely under the transaction buffer limit.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/IBinder#getSuggestedMaxIpcSizeBytes()>
pub fn IBinder::suggested_max_ipc_size_bytes() -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_i_binder__suggested_max_ipc_size_bytes.invoke_static_i32_0()
  value
}
pub fn IBinder::suggested_max_ipc_size_bytes_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_i_binder__transact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"transact", b"(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z", false)
/// Perform a generic operation with the object.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#transact(int,%20android.os.Parcel,%20android.os.Parcel,%20int)>
pub fn[T1 : IsParcel, T2 : IsParcel] IBinder::transact(self : IBinder, code : Int, data : T1, reply : T2?, flags : Int) -> Bool raise @JniRuntime.JniError {
  let args = m_i_binder__transact.borrow_args(4)
  args.set_i32(0, code)
  let held1 = data.as_parcel().as_jobject()
  args.set_obj(1, held1)
  let held2 = match reply {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcel().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_i_binder__transact.invoke_bool(self.0, args)
  m_i_binder__transact.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

let m_i_binder__unlink_to_death : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/IBinder", b"unlinkToDeath", b"(Landroid/os/IBinder$DeathRecipient;I)Z", false)
/// Remove a previously registered death notification.
/// Docs: <https://developer.android.com/reference/android/os/IBinder#unlinkToDeath(android.os.IBinder.DeathRecipient,%20int)>
pub fn[T : IsIBinder_DeathRecipient] IBinder::unlink_to_death(self : IBinder, recipient : T, flags : Int) -> Bool {
  let args = m_i_binder__unlink_to_death.borrow_args(2)
  let held0 = recipient.as_i_binder_death_recipient().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_i_binder__unlink_to_death.invoke_bool(self.0, args)
  m_i_binder__unlink_to_death.release_args()
  @JniRuntime.keepalive(held0)
  value
}

pub fn[T : @JniRuntime.JavaObject] IBinder::cast(obj : T) -> IBinder? {
  @JniRuntime.cast(obj.as_jobject())
}

