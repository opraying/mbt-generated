///|
/// Base class for a remotable object, the core part of a lightweight remote procedure call mechanism defined by `IBinder`.
/// Docs: <https://developer.android.com/reference/android/os/Binder>
/// java: android.os.Binder
pub struct Binder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Binder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Binder with fn from_jobject(obj) {
  Binder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Binder with fn static_class_name() {
  Some(b"android/os/Binder")
}

///|
pub impl Eq for Binder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Binder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Binder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Binder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Binder with Eq::{equal, not_equal}

///|
pub extend Binder with Hash::{hash_combine, hash}

///|
pub extend Binder with Show::{output, to_string}

///|
pub impl @debug.Debug for Binder with fn to_repr(self) {
  @debug.Repr::opaque_("Binder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Binder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBinder {
  fn as_binder(Self) -> Binder
}

///|
pub impl IsBinder for Binder with fn as_binder(self) {
  self
}

///|
pub extend Binder with IsBinder::{as_binder}

///|
pub impl IsIBinder for Binder with fn as_i_binder(self) {
  IBinder::from_jobject(self.0)
}

///|
pub extend Binder with IsIBinder::{as_i_binder}

///|
pub impl @JavaLang.IsObject for Binder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Binder with @JavaLang.IsObject::{as_object}

///|
let m_binder__attach_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"attachInterface", b"(Landroid/os/IInterface;Ljava/lang/String;)V",
  false,
)

///|
/// Convenience method for associating a specific interface with the Binder.
/// Docs: <https://developer.android.com/reference/android/os/Binder#attachInterface(android.os.IInterface,%20java.lang.String)>
pub fn[T : IsIInterface] Binder::attach_interface(
  self : Binder,
  owner : T?,
  descriptor : String?,
) -> Unit {
  let args = m_binder__attach_interface.borrow_args(2)
  let held0 = match owner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_i_interface().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, descriptor)
  m_binder__attach_interface.invoke_void(self.0, args)
  args.drop_locals()
  m_binder__attach_interface.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_binder__calling_pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"getCallingPid", b"()I", true,
)

///|
/// Return the ID of the process that sent you the current transaction that is being processed.
/// Docs: <https://developer.android.com/reference/android/os/Binder#getCallingPid()>
pub fn Binder::calling_pid() -> Int32 {
  let value = m_binder__calling_pid.invoke_static_i32_0()
  value
}

///|
let m_binder__calling_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"getCallingUid", b"()I", true,
)

///|
/// By default, we use the calling UID since we can always trust it.
/// Docs: <https://developer.android.com/reference/android/os/Binder#getCallingUid()>
pub fn Binder::calling_uid() -> Int32 {
  let value = m_binder__calling_uid.invoke_static_i32_0()
  value
}

///|
let m_binder__calling_uid_or_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"getCallingUidOrThrow", b"()I", true,
)

///|
/// Return the Linux UID assigned to the process that sent the transaction currently being processed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Binder#getCallingUidOrThrow()>
pub fn Binder::calling_uid_or_throw() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_binder__calling_uid_or_throw.invoke_static_i32_0()
  value
}

///|
pub fn Binder::calling_uid_or_throw_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_binder__calling_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"getCallingUserHandle", b"()Landroid/os/UserHandle;", true,
)

///|
/// Return the UserHandle assigned to the process that sent you the current transaction that is being processed.
/// Docs: <https://developer.android.com/reference/android/os/Binder#getCallingUserHandle()>
pub fn Binder::calling_user_handle() -> UserHandle {
  let value = m_binder__calling_user_handle.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserHandle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserHandle::from_jobject(obj)
  }
}

///|
let m_binder__calling_work_source_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"getCallingWorkSourceUid", b"()I", true,
)

///|
/// Returns the work source set by the caller.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Binder#getCallingWorkSourceUid()>
pub fn Binder::calling_work_source_uid() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_binder__calling_work_source_uid.invoke_static_i32_0()
  value
}

///|
pub fn Binder::calling_work_source_uid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_binder__clear_calling_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"clearCallingIdentity", b"()J", true,
)

///|
/// Reset the identity of the incoming IPC on the current thread.
/// Docs: <https://developer.android.com/reference/android/os/Binder#clearCallingIdentity()>
pub fn Binder::clear_calling_identity() -> Int64 {
  let value = m_binder__clear_calling_identity.invoke_static_i64_0()
  value
}

///|
let m_binder__clear_calling_work_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"clearCallingWorkSource", b"()J", true,
)

///|
/// Clears the work source on this thread.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Binder#clearCallingWorkSource()>
pub fn Binder::clear_calling_work_source() -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_binder__clear_calling_work_source.invoke_static_i64_0()
  value
}

///|
pub fn Binder::clear_calling_work_source_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_binder__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"dump", b"(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the object's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/os/Binder#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] Binder::dump(
  self : Binder,
  fd : T0,
  fout : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let args = m_binder__dump.borrow_args(3)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = fout.as_print_writer().as_jobject()
  args.set_obj(1, held1)
  let held2 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  m_binder__dump.invoke_void(self.0, args)
  m_binder__dump.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_binder__dump_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"dump", b"(Ljava/io/FileDescriptor;[Ljava/lang/String;)V",
  false,
)

///|
/// Implemented to call the more convenient version `#dump(FileDescriptor, PrintWriter, String[])`.
/// Docs: <https://developer.android.com/reference/android/os/Binder#dump(java.io.FileDescriptor,%20java.lang.String[])>
pub fn[T : @JavaIo.IsFileDescriptor] Binder::dump_array_string(
  self : Binder,
  fd : T,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_binder__dump_array_string.invoke_void_obj_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
    held1,
  )
}

///|
let m_binder__dump_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"dumpAsync", b"(Ljava/io/FileDescriptor;[Ljava/lang/String;)V",
  false,
)

///|
/// Like `#dump(FileDescriptor, String[])`, but ensures the target executes asynchronously.
/// Docs: <https://developer.android.com/reference/android/os/Binder#dumpAsync(java.io.FileDescriptor,%20java.lang.String[])>
pub fn[T : @JavaIo.IsFileDescriptor] Binder::dump_async(
  self : Binder,
  fd : T,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_binder__dump_async.invoke_void_obj_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
    held1,
  )
}

///|
let m_binder__flush_pending_commands : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"flushPendingCommands", b"()V", true,
)

///|
/// Flush any Binder commands pending in the current thread to the kernel driver.
/// Docs: <https://developer.android.com/reference/android/os/Binder#flushPendingCommands()>
pub fn Binder::flush_pending_commands() -> Unit {
  m_binder__flush_pending_commands.invoke_static_void_0()
}

///|
let m_binder__interface_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"getInterfaceDescriptor", b"()Ljava/lang/String;", false,
)

///|
/// Default implementation returns an empty interface name.
/// Docs: <https://developer.android.com/reference/android/os/Binder#getInterfaceDescriptor()>
pub fn Binder::interface_descriptor(self : Binder) -> String? {
  let value = m_binder__interface_descriptor.invoke_string_0(self.0)
  value
}

///|
let m_binder__is_binder_alive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"isBinderAlive", b"()Z", false,
)

///|
/// Note that if you're calling on a local binder, this always returns true because your process is alive if you're calling it.
/// Docs: <https://developer.android.com/reference/android/os/Binder#isBinderAlive()>
pub fn Binder::is_binder_alive(self : Binder) -> Bool {
  let value = m_binder__is_binder_alive.invoke_bool_0(self.0)
  value
}

///|
let m_binder__join_thread_pool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"joinThreadPool", b"()V", true,
)

///|
/// Add the calling thread to the IPC thread pool.
/// Docs: <https://developer.android.com/reference/android/os/Binder#joinThreadPool()>
pub fn Binder::join_thread_pool() -> Unit {
  m_binder__join_thread_pool.invoke_static_void_0()
}

///|
let m_binder__link_to_death : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"linkToDeath", b"(Landroid/os/IBinder$DeathRecipient;I)V",
  false,
)

///|
/// Local implementation is a no-op.
/// Docs: <https://developer.android.com/reference/android/os/Binder#linkToDeath(android.os.IBinder.DeathRecipient,%20int)>
pub fn[T : IsIBinder_DeathRecipient] Binder::link_to_death(
  self : Binder,
  recipient : T,
  flags : Int32,
) -> Unit {
  m_binder__link_to_death.invoke_void_obj_i32(
    self.0,
    recipient.as_i_binder_death_recipient().as_jobject(),
    flags,
  )
}

///|
let m_binder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"<init>", b"()V", false,
)

///|
/// Default constructor just initializes the object.
/// Docs: <https://developer.android.com/reference/android/os/Binder#Binder()>
pub fn Binder::new() -> Binder {
  let made = m_binder__new.invoke_new_0()
  match made {
    Some(obj) => Binder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Binder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_binder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructor for creating a raw Binder object (token) along with a descriptor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Binder#Binder(java.lang.String)>
pub fn Binder::new_string(
  descriptor : String?,
) -> Binder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_binder__new_string.borrow_args(1)
  args.set_string_opt(0, descriptor)
  let made = m_binder__new_string.invoke_new(args)
  args.drop_locals()
  m_binder__new_string.release_args()
  match made {
    Some(obj) => Binder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Binder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Binder::new_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_binder__on_transact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"onTransact", b"(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z",
  false,
)

///|
/// Default implementation is a stub that returns false.
/// Docs: <https://developer.android.com/reference/android/os/Binder#onTransact(int,%20android.os.Parcel,%20android.os.Parcel,%20int)>
pub fn[T1 : IsParcel, T2 : IsParcel] Binder::on_transact(
  self : Binder,
  code : Int32,
  data : T1,
  reply : T2?,
  flags : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_binder__on_transact.borrow_args(4)
  args.set_i32(0, code)
  let held1 = data.as_parcel().as_jobject()
  args.set_obj(1, held1)
  let held2 = match reply {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcel().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_binder__on_transact.invoke_bool(self.0, args)
  m_binder__on_transact.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_binder__ping_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"pingBinder", b"()Z", false,
)

///|
/// Default implementation always returns true -- if you got here, the object is alive.
/// Docs: <https://developer.android.com/reference/android/os/Binder#pingBinder()>
pub fn Binder::ping_binder(self : Binder) -> Bool {
  let value = m_binder__ping_binder.invoke_bool_0(self.0)
  value
}

///|
let m_binder__query_local_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"queryLocalInterface", b"(Ljava/lang/String;)Landroid/os/IInterface;",
  false,
)

///|
/// Use information supplied to `#attachInterface attachInterface()` to return the associated `IInterface` if it matches the requested descriptor.
/// Docs: <https://developer.android.com/reference/android/os/Binder#queryLocalInterface(java.lang.String)>
pub fn Binder::query_local_interface(
  self : Binder,
  descriptor : String,
) -> IInterface? {
  let args = m_binder__query_local_interface.borrow_args(1)
  args.set_string(0, descriptor)
  let value = m_binder__query_local_interface.invoke_obj(self.0, args)
  args.drop_locals()
  m_binder__query_local_interface.release_args()
  match value {
    None => None
    Some(obj) => Some(IInterface::from_jobject(obj))
  }
}

///|
let m_binder__restore_calling_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"restoreCallingIdentity", b"(J)V", true,
)

///|
/// Restore the identity of the incoming IPC on the current thread back to a previously identity that was returned by #clearCallingIdentity}.
/// Docs: <https://developer.android.com/reference/android/os/Binder#restoreCallingIdentity(long)>
pub fn Binder::restore_calling_identity(token : Int64) -> Unit {
  let args = m_binder__restore_calling_identity.borrow_args(1)
  args.set_i64(0, token)
  m_binder__restore_calling_identity.invoke_static_void(args)
  m_binder__restore_calling_identity.release_args()
}

///|
let m_binder__restore_calling_work_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"restoreCallingWorkSource", b"(J)V", true,
)

///|
/// Restores the work source on this thread using a token returned by `#setCallingWorkSourceUid(int)` or `#clearCallingWorkSource()`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Binder#restoreCallingWorkSource(long)>
pub fn Binder::restore_calling_work_source(
  token : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_binder__restore_calling_work_source.borrow_args(1)
  args.set_i64(0, token)
  m_binder__restore_calling_work_source.invoke_static_void(args)
  m_binder__restore_calling_work_source.release_args()
}

///|
pub fn Binder::restore_calling_work_source_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_binder__set_calling_work_source_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"setCallingWorkSourceUid", b"(I)J", true,
)

///|
/// Sets the work source for this thread.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Binder#setCallingWorkSourceUid(int)>
pub fn Binder::set_calling_work_source_uid(
  work_source : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_binder__set_calling_work_source_uid.borrow_args(1)
  args.set_i32(0, work_source)
  let value = m_binder__set_calling_work_source_uid.invoke_static_i64(args)
  m_binder__set_calling_work_source_uid.release_args()
  value
}

///|
pub fn Binder::set_calling_work_source_uid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_binder__transact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"transact", b"(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z",
  false,
)

///|
/// Default implementation rewinds the parcels and calls onTransact.
/// Docs: <https://developer.android.com/reference/android/os/Binder#transact(int,%20android.os.Parcel,%20android.os.Parcel,%20int)>
pub fn[T1 : IsParcel, T2 : IsParcel] Binder::transact(
  self : Binder,
  code : Int32,
  data : T1,
  reply : T2?,
  flags : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_binder__transact.borrow_args(4)
  args.set_i32(0, code)
  let held1 = data.as_parcel().as_jobject()
  args.set_obj(1, held1)
  let held2 = match reply {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcel().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_binder__transact.invoke_bool(self.0, args)
  m_binder__transact.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_binder__unlink_to_death : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Binder", b"unlinkToDeath", b"(Landroid/os/IBinder$DeathRecipient;I)Z",
  false,
)

///|
/// Local implementation is a no-op.
/// Docs: <https://developer.android.com/reference/android/os/Binder#unlinkToDeath(android.os.IBinder.DeathRecipient,%20int)>
pub fn[T : IsIBinder_DeathRecipient] Binder::unlink_to_death(
  self : Binder,
  recipient : T,
  flags : Int32,
) -> Bool {
  let args = m_binder__unlink_to_death.borrow_args(2)
  let held0 = recipient.as_i_binder_death_recipient().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_binder__unlink_to_death.invoke_bool(self.0, args)
  m_binder__unlink_to_death.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Binder::cast(obj : T) -> Binder? {
  @JniRuntime.cast(obj.as_jobject())
}
