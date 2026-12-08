///|
/// Callback that handles file system requests from ProxyFileDescriptor.
/// Docs: <https://developer.android.com/reference/android/os/ProxyFileDescriptorCallback>
/// java: android.os.ProxyFileDescriptorCallback
pub struct ProxyFileDescriptorCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProxyFileDescriptorCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProxyFileDescriptorCallback with fn from_jobject(
  obj,
) {
  ProxyFileDescriptorCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProxyFileDescriptorCallback with fn static_class_name() {
  Some(b"android/os/ProxyFileDescriptorCallback")
}

///|
pub impl Eq for ProxyFileDescriptorCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProxyFileDescriptorCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProxyFileDescriptorCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProxyFileDescriptorCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProxyFileDescriptorCallback with Eq::{equal, not_equal}

///|
pub extend ProxyFileDescriptorCallback with Hash::{hash_combine, hash}

///|
pub extend ProxyFileDescriptorCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyFileDescriptorCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProxyFileDescriptorCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProxyFileDescriptorCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyFileDescriptorCallback {
  fn as_proxy_file_descriptor_callback(Self) -> ProxyFileDescriptorCallback
}

///|
pub impl IsProxyFileDescriptorCallback for ProxyFileDescriptorCallback with fn as_proxy_file_descriptor_callback(
  self,
) {
  self
}

///|
pub extend ProxyFileDescriptorCallback with IsProxyFileDescriptorCallback::{
  as_proxy_file_descriptor_callback,
}

///|
pub impl @JavaLang.IsObject for ProxyFileDescriptorCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProxyFileDescriptorCallback with @JavaLang.IsObject::{as_object}

///|
let m_proxy_file_descriptor_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProxyFileDescriptorCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ProxyFileDescriptorCallback#ProxyFileDescriptorCallback()>
pub fn ProxyFileDescriptorCallback::new() -> ProxyFileDescriptorCallback {
  let made = m_proxy_file_descriptor_callback__new.invoke_new_0()
  match made {
    Some(obj) => ProxyFileDescriptorCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyFileDescriptorCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_file_descriptor_callback__on_fsync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProxyFileDescriptorCallback", b"onFsync", b"()V", false,
)

///|
/// Ensures all the written data are stored in permanent storage device.
/// Docs: <https://developer.android.com/reference/android/os/ProxyFileDescriptorCallback#onFsync()>
pub fn ProxyFileDescriptorCallback::on_fsync(
  self : ProxyFileDescriptorCallback,
) -> Unit raise @JniRuntime.JniError {
  m_proxy_file_descriptor_callback__on_fsync.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_proxy_file_descriptor_callback__on_get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProxyFileDescriptorCallback", b"onGetSize", b"()J", false,
)

///|
/// Returns size of bytes provided by the file descriptor.
/// Docs: <https://developer.android.com/reference/android/os/ProxyFileDescriptorCallback#onGetSize()>
pub fn ProxyFileDescriptorCallback::on_get_size(
  self : ProxyFileDescriptorCallback,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_proxy_file_descriptor_callback__on_get_size.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_proxy_file_descriptor_callback__on_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProxyFileDescriptorCallback", b"onRead", b"(JI[B)I", false,
)

///|
/// Provides bytes read from file descriptor.
/// Docs: <https://developer.android.com/reference/android/os/ProxyFileDescriptorCallback#onRead(long,%20int,%20byte[])>
pub fn ProxyFileDescriptorCallback::on_read(
  self : ProxyFileDescriptorCallback,
  offset : Int64,
  size : Int32,
  data : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_proxy_file_descriptor_callback__on_read.borrow_args(3)
  args.set_i64(0, offset)
  args.set_i32(1, size)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  let value = m_proxy_file_descriptor_callback__on_read.invoke_i32(self.0, args)
  m_proxy_file_descriptor_callback__on_read.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_proxy_file_descriptor_callback__on_release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProxyFileDescriptorCallback", b"onRelease", b"()V", false,
)

///|
/// Invoked after the file is closed.
/// Docs: <https://developer.android.com/reference/android/os/ProxyFileDescriptorCallback#onRelease()>
pub fn ProxyFileDescriptorCallback::on_release(
  self : ProxyFileDescriptorCallback,
) -> Unit {
  m_proxy_file_descriptor_callback__on_release.invoke_void_0(self.0)
}

///|
let m_proxy_file_descriptor_callback__on_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProxyFileDescriptorCallback", b"onWrite", b"(JI[B)I", false,
)

///|
/// Handles bytes written to file descriptor.
/// Docs: <https://developer.android.com/reference/android/os/ProxyFileDescriptorCallback#onWrite(long,%20int,%20byte[])>
pub fn ProxyFileDescriptorCallback::on_write(
  self : ProxyFileDescriptorCallback,
  offset : Int64,
  size : Int32,
  data : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_proxy_file_descriptor_callback__on_write.borrow_args(3)
  args.set_i64(0, offset)
  args.set_i32(1, size)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  let value = m_proxy_file_descriptor_callback__on_write.invoke_i32(
    self.0,
    args,
  )
  m_proxy_file_descriptor_callback__on_write.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyFileDescriptorCallback::cast(
  obj : T,
) -> ProxyFileDescriptorCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
