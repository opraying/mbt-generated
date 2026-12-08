///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Stub>
/// java: androidx.wear.tiles.ResourcesCallback$Stub
pub struct ResourcesCallback_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback_Stub with fn from_jobject(
  obj,
) {
  ResourcesCallback_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCallback_Stub with fn static_class_name() {
  Some(b"androidx/wear/tiles/ResourcesCallback$Stub")
}

///|
pub impl Eq for ResourcesCallback_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourcesCallback_Stub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourcesCallback_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourcesCallback_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourcesCallback_Stub with Eq::{equal, not_equal}

///|
pub extend ResourcesCallback_Stub with Hash::{hash_combine, hash}

///|
pub extend ResourcesCallback_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourcesCallback_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourcesCallback_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourcesCallback_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourcesCallback_Stub {
  fn as_resources_callback_stub(Self) -> ResourcesCallback_Stub
}

///|
pub impl IsResourcesCallback_Stub for ResourcesCallback_Stub with fn as_resources_callback_stub(
  self,
) {
  self
}

///|
pub extend ResourcesCallback_Stub with IsResourcesCallback_Stub::{
  as_resources_callback_stub,
}

///|
pub impl @AndroidOs.IsBinder for ResourcesCallback_Stub with fn as_binder(self) {
  @AndroidOs.Binder::from_jobject(self.0)
}

///|
pub extend ResourcesCallback_Stub with @AndroidOs.IsBinder::{as_binder}

///|
pub impl @AndroidOs.IsIBinder for ResourcesCallback_Stub with fn as_i_binder(
  self,
) {
  @AndroidOs.IBinder::from_jobject(self.0)
}

///|
pub extend ResourcesCallback_Stub with @AndroidOs.IsIBinder::{as_i_binder}

///|
pub impl @AndroidOs.IsIInterface for ResourcesCallback_Stub with fn as_i_interface(
  self,
) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend ResourcesCallback_Stub with @AndroidOs.IsIInterface::{as_i_interface}

///|
pub impl IsResourcesCallback for ResourcesCallback_Stub with fn as_resources_callback(
  self,
) {
  ResourcesCallback::from_jobject(self.0)
}

///|
pub extend ResourcesCallback_Stub with IsResourcesCallback::{
  as_resources_callback,
}

///|
pub impl @JavaLang.IsObject for ResourcesCallback_Stub with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourcesCallback_Stub with @JavaLang.IsObject::{as_object}

///|
let m_resources_callback_stub__as_ibinder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback$Stub", b"asBinder", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Stub#asBinder()>
pub fn ResourcesCallback_Stub::as_ibinder(
  self : ResourcesCallback_Stub,
) -> @AndroidOs.IBinder? {
  let value = m_resources_callback_stub__as_ibinder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_resources_callback_stub__as_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback$Stub", b"asInterface", b"(Landroid/os/IBinder;)Landroidx/wear/tiles/ResourcesCallback;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Stub#asInterface(android.os.IBinder)>
pub fn[T : @AndroidOs.IsIBinder] ResourcesCallback_Stub::as_interface(
  obj : T,
) -> ResourcesCallback? {
  let value = m_resources_callback_stub__as_interface.invoke_static_obj_obj(
    obj.as_i_binder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ResourcesCallback::from_jobject(obj))
  }
}

///|
let m_resources_callback_stub__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback$Stub", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Stub#Stub()>
pub fn ResourcesCallback_Stub::new() -> ResourcesCallback_Stub {
  let made = m_resources_callback_stub__new.invoke_new_0()
  match made {
    Some(obj) => ResourcesCallback_Stub::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourcesCallback_Stub::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resources_callback_stub__on_transact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ResourcesCallback$Stub", b"onTransact", b"(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback.Stub#onTransact(int,%20android.os.Parcel,%20android.os.Parcel,%20int)>
pub fn[T1 : @AndroidOs.IsParcel, T2 : @AndroidOs.IsParcel] ResourcesCallback_Stub::on_transact(
  self : ResourcesCallback_Stub,
  code : Int32,
  data : T1,
  reply : T2,
  flags : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_resources_callback_stub__on_transact.borrow_args(4)
  args.set_i32(0, code)
  let held1 = data.as_parcel().as_jobject()
  args.set_obj(1, held1)
  let held2 = reply.as_parcel().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_resources_callback_stub__on_transact.invoke_bool(self.0, args)
  m_resources_callback_stub__on_transact.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourcesCallback_Stub::cast(
  obj : T,
) -> ResourcesCallback_Stub? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Convenience method for associating a specific interface with the Binder.
/// Docs: <https://developer.android.com/reference/android/os/Binder#attachInterface(android.os.IInterface,%20java.lang.String)>
pub fn[T : @AndroidOs.IsIInterface] ResourcesCallback_Stub::attach_interface(
  self : ResourcesCallback_Stub,
  owner : T?,
  descriptor : String?,
) -> Unit {
  self.as_binder().attach_interface(owner, descriptor)
}

///|
/// Default implementation returns an empty interface name.
/// Docs: <https://developer.android.com/reference/android/os/Binder#getInterfaceDescriptor()>
pub fn ResourcesCallback_Stub::interface_descriptor(
  self : ResourcesCallback_Stub,
) -> String? {
  self.as_binder().interface_descriptor()
}

///|
/// Default implementation always returns true -- if you got here, the object is alive.
/// Docs: <https://developer.android.com/reference/android/os/Binder#pingBinder()>
pub fn ResourcesCallback_Stub::ping_binder(
  self : ResourcesCallback_Stub,
) -> Bool {
  self.as_binder().ping_binder()
}

///|
/// Note that if you're calling on a local binder, this always returns true because your process is alive if you're calling it.
/// Docs: <https://developer.android.com/reference/android/os/Binder#isBinderAlive()>
pub fn ResourcesCallback_Stub::is_binder_alive(
  self : ResourcesCallback_Stub,
) -> Bool {
  self.as_binder().is_binder_alive()
}

///|
/// Use information supplied to `#attachInterface attachInterface()` to return the associated `IInterface` if it matches the requested descriptor.
/// Docs: <https://developer.android.com/reference/android/os/Binder#queryLocalInterface(java.lang.String)>
pub fn ResourcesCallback_Stub::query_local_interface(
  self : ResourcesCallback_Stub,
  descriptor : String,
) -> @AndroidOs.IInterface? {
  self.as_binder().query_local_interface(descriptor)
}

///|
/// Implemented to call the more convenient version `#dump(FileDescriptor, PrintWriter, String[])`.
/// Docs: <https://developer.android.com/reference/android/os/Binder#dump(java.io.FileDescriptor,%20java.lang.String[])>
pub fn[T : @JavaIo.IsFileDescriptor] ResourcesCallback_Stub::dump_array_string(
  self : ResourcesCallback_Stub,
  fd : T,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_binder().dump_array_string(fd, args_)
}

///|
/// Like `#dump(FileDescriptor, String[])`, but ensures the target executes asynchronously.
/// Docs: <https://developer.android.com/reference/android/os/Binder#dumpAsync(java.io.FileDescriptor,%20java.lang.String[])>
pub fn[T : @JavaIo.IsFileDescriptor] ResourcesCallback_Stub::dump_async(
  self : ResourcesCallback_Stub,
  fd : T,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_binder().dump_async(fd, args_)
}

///|
/// Print the object's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/os/Binder#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] ResourcesCallback_Stub::dump(
  self : ResourcesCallback_Stub,
  fd : T0,
  fout : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_binder().dump(fd, fout, args_)
}

///|
/// Default implementation rewinds the parcels and calls onTransact.
/// Docs: <https://developer.android.com/reference/android/os/Binder#transact(int,%20android.os.Parcel,%20android.os.Parcel,%20int)>
pub fn[T1 : @AndroidOs.IsParcel, T2 : @AndroidOs.IsParcel] ResourcesCallback_Stub::transact(
  self : ResourcesCallback_Stub,
  code : Int32,
  data : T1,
  reply : T2?,
  flags : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_binder().transact(code, data, reply, flags)
}

///|
/// Local implementation is a no-op.
/// Docs: <https://developer.android.com/reference/android/os/Binder#linkToDeath(android.os.IBinder.DeathRecipient,%20int)>
pub fn[T : @AndroidOs.IsIBinder_DeathRecipient] ResourcesCallback_Stub::link_to_death(
  self : ResourcesCallback_Stub,
  recipient : T,
  flags : Int32,
) -> Unit {
  self.as_binder().link_to_death(recipient, flags)
}

///|
/// Local implementation is a no-op.
/// Docs: <https://developer.android.com/reference/android/os/Binder#unlinkToDeath(android.os.IBinder.DeathRecipient,%20int)>
pub fn[T : @AndroidOs.IsIBinder_DeathRecipient] ResourcesCallback_Stub::unlink_to_death(
  self : ResourcesCallback_Stub,
  recipient : T,
  flags : Int32,
) -> Bool {
  self.as_binder().unlink_to_death(recipient, flags)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ResourcesCallback#updateResources(androidx.wear.tiles.ResourcesData)>
pub fn[T : IsResourcesData] ResourcesCallback_Stub::update_resources(
  self : ResourcesCallback_Stub,
  resourcesData : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_resources_callback().update_resources(resourcesData)
}
