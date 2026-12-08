///|
/// SharedMemory enables the creation, mapping, and protection control over anonymous shared memory.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory>
/// java: android.os.SharedMemory
pub struct SharedMemory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SharedMemory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedMemory with fn from_jobject(obj) {
  SharedMemory(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedMemory with fn static_class_name() {
  Some(b"android/os/SharedMemory")
}

///|
pub impl Eq for SharedMemory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SharedMemory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedMemory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedMemory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedMemory with Eq::{equal, not_equal}

///|
pub extend SharedMemory with Hash::{hash_combine, hash}

///|
pub extend SharedMemory with Show::{output, to_string}

///|
pub impl @debug.Debug for SharedMemory with fn to_repr(self) {
  @debug.Repr::opaque_("SharedMemory", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SharedMemory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSharedMemory {
  fn as_shared_memory(Self) -> SharedMemory
}

///|
pub impl IsSharedMemory for SharedMemory with fn as_shared_memory(self) {
  self
}

///|
pub extend SharedMemory with IsSharedMemory::{as_shared_memory}

///|
pub impl IsParcelable for SharedMemory with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend SharedMemory with IsParcelable::{as_parcelable}

///|
pub impl @JavaIo.IsCloseable for SharedMemory with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SharedMemory with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SharedMemory with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SharedMemory with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SharedMemory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedMemory with @JavaLang.IsObject::{as_object}

///|
let f_shared_memory__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/SharedMemory", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/SharedMemory;>;
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#CREATOR>
pub fn SharedMemory::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  match f_shared_memory__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SharedMemory::creator_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"close", b"()V", false,
)

///|
/// Close the backing `FileDescriptor` of this SharedMemory instance.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#close()>
pub fn SharedMemory::close(
  self : SharedMemory,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_shared_memory__close.invoke_void_0(self.0)
}

///|
pub fn SharedMemory::close_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"create", b"(Ljava/lang/String;I)Landroid/os/SharedMemory;",
  true,
)

///|
/// Creates an anonymous SharedMemory instance with the provided debug name and size.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#create(java.lang.String,%20int)>
pub fn SharedMemory::create(
  name : String?,
  size : Int32,
) -> SharedMemory raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_shared_memory__create.borrow_args(2)
  args.set_string_opt(0, name)
  args.set_i32(1, size)
  let value = m_shared_memory__create.invoke_static_obj(args)
  args.drop_locals()
  m_shared_memory__create.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedMemory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedMemory::from_jobject(obj)
  }
}

///|
pub fn SharedMemory::create_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"describeContents", b"()I", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#describeContents()>
pub fn SharedMemory::describe_contents(
  self : SharedMemory,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_shared_memory__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SharedMemory::describe_contents_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__from_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"fromFileDescriptor", b"(Landroid/os/ParcelFileDescriptor;)Landroid/os/SharedMemory;",
  true,
)

///|
/// Creates an instance from existing shared memory passed as `ParcelFileDescriptor`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#fromFileDescriptor(android.os.ParcelFileDescriptor)>
pub fn[T : IsParcelFileDescriptor] SharedMemory::from_file_descriptor(
  fd : T,
) -> SharedMemory raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_shared_memory__from_file_descriptor.invoke_static_obj_obj(
    fd.as_parcel_file_descriptor().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedMemory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedMemory::from_jobject(obj)
  }
}

///|
pub fn SharedMemory::from_file_descriptor_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_shared_memory__map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"map", b"(III)Ljava/nio/ByteBuffer;", false,
)

///|
/// Creates an mmap of the SharedMemory with the specified prot, offset, and length.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#map(int,%20int,%20int)>
pub fn SharedMemory::map(
  self : SharedMemory,
  prot : Int32,
  offset : Int32,
  length : Int32,
) -> @JavaNio.ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_shared_memory__map.borrow_args(3)
  args.set_i32(0, prot)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_shared_memory__map.invoke_obj(self.0, args)
  m_shared_memory__map.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaNio.ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaNio.ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn SharedMemory::map_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__map_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"mapReadOnly", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Creates a read-only mapping of the entire shared memory region.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#mapReadOnly()>
pub fn SharedMemory::map_read_only(
  self : SharedMemory,
) -> @JavaNio.ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_shared_memory__map_read_only.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaNio.ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaNio.ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn SharedMemory::map_read_only_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__map_read_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"mapReadWrite", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Creates a read/write mapping of the entire shared memory region.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#mapReadWrite()>
pub fn SharedMemory::map_read_write(
  self : SharedMemory,
) -> @JavaNio.ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_shared_memory__map_read_write.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaNio.ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaNio.ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn SharedMemory::map_read_write_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__set_protect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"setProtect", b"(I)Z", false,
)

///|
/// Sets the protection on the shared memory to the combination specified in prot, which is either a bitwise-or'd combination of `android.system.OsConstants#PROT_READ`, `android.system.OsConstants#PROT_WRITE`,
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#setProtect(int)>
pub fn SharedMemory::set_protect(
  self : SharedMemory,
  prot : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_shared_memory__set_protect.invoke_bool_i32(self.0, prot)
  value
}

///|
pub fn SharedMemory::set_protect_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"getSize", b"()I", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#getSize()>
pub fn SharedMemory::size(
  self : SharedMemory,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_shared_memory__size.invoke_i32_0(self.0)
  value
}

///|
pub fn SharedMemory::size_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__unmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"unmap", b"(Ljava/nio/ByteBuffer;)V", true,
)

///|
/// Unmaps a buffer previously returned by `#map(int, int, int)`.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#unmap(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] SharedMemory::unmap(
  buffer : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_shared_memory__unmap.invoke_static_void_obj(
    buffer.as_byte_buffer().as_jobject(),
  )
}

///|
pub fn SharedMemory::unmap_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_shared_memory__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SharedMemory", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SharedMemory#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] SharedMemory::write_to_parcel(
  self : SharedMemory,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_shared_memory__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SharedMemory::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedMemory::cast(obj : T) -> SharedMemory? {
  @JniRuntime.cast(obj.as_jobject())
}
