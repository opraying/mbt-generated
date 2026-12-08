///|
/// The FileDescriptor returned by `Parcel#readFileDescriptor`, allowing you to close it when done with it.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor>
/// java: android.os.ParcelFileDescriptor
pub struct ParcelFileDescriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor with fn from_jobject(
  obj,
) {
  ParcelFileDescriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor with fn static_class_name() {
  Some(b"android/os/ParcelFileDescriptor")
}

///|
pub impl Eq for ParcelFileDescriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelFileDescriptor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelFileDescriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelFileDescriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelFileDescriptor with Eq::{equal, not_equal}

///|
pub extend ParcelFileDescriptor with Hash::{hash_combine, hash}

///|
pub extend ParcelFileDescriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelFileDescriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParcelFileDescriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelFileDescriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelFileDescriptor {
  fn as_parcel_file_descriptor(Self) -> ParcelFileDescriptor
}

///|
pub impl IsParcelFileDescriptor for ParcelFileDescriptor with fn as_parcel_file_descriptor(
  self,
) {
  self
}

///|
pub extend ParcelFileDescriptor with IsParcelFileDescriptor::{
  as_parcel_file_descriptor,
}

///|
pub impl IsParcelable for ParcelFileDescriptor with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor with IsParcelable::{as_parcelable}

///|
pub impl @JavaIo.IsCloseable for ParcelFileDescriptor with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for ParcelFileDescriptor with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for ParcelFileDescriptor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor with @JavaLang.IsObject::{as_object}

///|
let f_parcel_file_descriptor__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/ParcelFileDescriptor", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/ParcelFileDescriptor;>;
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#CREATOR>
pub fn ParcelFileDescriptor::get_creator() -> Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_parcel_file_descriptor__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#MODE_APPEND>
pub const ParcelFileDescriptor_MODE_APPEND : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#MODE_CREATE>
pub const ParcelFileDescriptor_MODE_CREATE : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#MODE_READ_ONLY>
pub const ParcelFileDescriptor_MODE_READ_ONLY : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#MODE_READ_WRITE>
pub const ParcelFileDescriptor_MODE_READ_WRITE : Int32 = 805306368

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#MODE_TRUNCATE>
pub const ParcelFileDescriptor_MODE_TRUNCATE : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#MODE_WORLD_READABLE>
pub const ParcelFileDescriptor_MODE_WORLD_READABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#MODE_WORLD_WRITEABLE>
pub const ParcelFileDescriptor_MODE_WORLD_WRITEABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#MODE_WRITE_ONLY>
pub const ParcelFileDescriptor_MODE_WRITE_ONLY : Int32 = 536870912

///|
let m_parcel_file_descriptor__adopt_fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"adoptFd", b"(I)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Take ownership of a raw native fd in to a new ParcelFileDescriptor.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#adoptFd(int)>
pub fn ParcelFileDescriptor::adopt_fd(fd : Int32) -> ParcelFileDescriptor? {
  let value = m_parcel_file_descriptor__adopt_fd.invoke_static_obj_i32(fd)
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__can_detect_errors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"canDetectErrors", b"()Z", false,
)

///|
/// Indicates if this ParcelFileDescriptor can communicate and detect remote errors/crashes.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#canDetectErrors()>
pub fn ParcelFileDescriptor::can_detect_errors(
  self : ParcelFileDescriptor,
) -> Bool {
  let value = m_parcel_file_descriptor__can_detect_errors.invoke_bool_0(self.0)
  value
}

///|
let m_parcel_file_descriptor__check_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"checkError", b"()V", false,
)

///|
/// Detect and throw if the other end of a pipe or socket pair encountered an error or crashed.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#checkError()>
pub fn ParcelFileDescriptor::check_error(
  self : ParcelFileDescriptor,
) -> Unit raise @JniRuntime.JniError {
  m_parcel_file_descriptor__check_error.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_parcel_file_descriptor__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"close", b"()V", false,
)

///|
/// Close the ParcelFileDescriptor.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#close()>
pub fn ParcelFileDescriptor::close(
  self : ParcelFileDescriptor,
) -> Unit raise @JniRuntime.JniError {
  m_parcel_file_descriptor__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_parcel_file_descriptor__close_with_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"closeWithError", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Close the ParcelFileDescriptor, informing any peer that an error occurred while processing.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#closeWithError(java.lang.String)>
pub fn ParcelFileDescriptor::close_with_error(
  self : ParcelFileDescriptor,
  msg : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_parcel_file_descriptor__close_with_error.borrow_args(1)
  args.set_string(0, msg)
  m_parcel_file_descriptor__close_with_error.invoke_void(self.0, args)
  args.drop_locals()
  m_parcel_file_descriptor__close_with_error.release_args()
  @JniRuntime.check_jni()
}

///|
let m_parcel_file_descriptor__create_pipe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"createPipe", b"()[Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create two ParcelFileDescriptors structured as a data pipe.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#createPipe()>
pub fn ParcelFileDescriptor::create_pipe() -> @JniRuntime.JObjectArray[
  ParcelFileDescriptor,
]? raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor__create_pipe.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__create_reliable_pipe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"createReliablePipe", b"()[Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create two ParcelFileDescriptors structured as a data pipe.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#createReliablePipe()>
pub fn ParcelFileDescriptor::create_reliable_pipe() -> @JniRuntime.JObjectArray[
  ParcelFileDescriptor,
]? raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor__create_reliable_pipe.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__create_reliable_socket_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"createReliableSocketPair", b"()[Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create two ParcelFileDescriptors structured as a pair of sockets connected to each other.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#createReliableSocketPair()>
pub fn ParcelFileDescriptor::create_reliable_socket_pair() -> @JniRuntime.JObjectArray[
  ParcelFileDescriptor,
]? raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor__create_reliable_socket_pair.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__create_socket_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"createSocketPair", b"()[Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create two ParcelFileDescriptors structured as a pair of sockets connected to each other.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#createSocketPair()>
pub fn ParcelFileDescriptor::create_socket_pair() -> @JniRuntime.JObjectArray[
  ParcelFileDescriptor,
]? raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor__create_socket_pair.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#describeContents()>
pub fn ParcelFileDescriptor::describe_contents(
  self : ParcelFileDescriptor,
) -> Int32 {
  let value = m_parcel_file_descriptor__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_parcel_file_descriptor__detach_fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"detachFd", b"()I", false,
)

///|
/// Return the native fd int for this ParcelFileDescriptor and detach it from the object here.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#detachFd()>
pub fn ParcelFileDescriptor::detach_fd(self : ParcelFileDescriptor) -> Int32 {
  let value = m_parcel_file_descriptor__detach_fd.invoke_i32_0(self.0)
  value
}

///|
let m_parcel_file_descriptor__dup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"dup", b"(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create a new ParcelFileDescriptor that is a dup of an existing FileDescriptor.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#dup(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] ParcelFileDescriptor::dup(
  orig : T,
) -> ParcelFileDescriptor? raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor__dup.invoke_static_obj_obj(
    orig.as_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__dup_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"dup", b"()Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Create a new ParcelFileDescriptor that is a dup of the existing FileDescriptor.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#dup()>
pub fn ParcelFileDescriptor::dup_noargs(
  self : ParcelFileDescriptor,
) -> ParcelFileDescriptor? raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor__dup_noargs.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"getFd", b"()I", false,
)

///|
/// Return the native fd int for this ParcelFileDescriptor.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#getFd()>
pub fn ParcelFileDescriptor::fd(self : ParcelFileDescriptor) -> Int32 {
  let value = m_parcel_file_descriptor__fd.invoke_i32_0(self.0)
  value
}

///|
let m_parcel_file_descriptor__file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"getFileDescriptor", b"()Ljava/io/FileDescriptor;",
  false,
)

///|
/// Retrieve the actual FileDescriptor associated with this object.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#getFileDescriptor()>
pub fn ParcelFileDescriptor::file_descriptor(
  self : ParcelFileDescriptor,
) -> @JavaIo.FileDescriptor? {
  let value = m_parcel_file_descriptor__file_descriptor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#finalize()>
pub fn ParcelFileDescriptor::finalize(
  self : ParcelFileDescriptor,
) -> Unit raise @JniRuntime.JniError {
  m_parcel_file_descriptor__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_parcel_file_descriptor__from_datagram_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"fromDatagramSocket", b"(Ljava/net/DatagramSocket;)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create a new ParcelFileDescriptor from the specified DatagramSocket.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#fromDatagramSocket(java.net.DatagramSocket)>
pub fn[T : @JavaNet.IsDatagramSocket] ParcelFileDescriptor::from_datagram_socket(
  datagram_socket : T,
) -> ParcelFileDescriptor? {
  let value = m_parcel_file_descriptor__from_datagram_socket.invoke_static_obj_obj(
    datagram_socket.as_datagram_socket().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__from_fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"fromFd", b"(I)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create a new ParcelFileDescriptor from a raw native fd.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#fromFd(int)>
pub fn ParcelFileDescriptor::from_fd(
  fd : Int32,
) -> ParcelFileDescriptor? raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor__from_fd.invoke_static_obj_i32(fd)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__from_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"fromSocket", b"(Ljava/net/Socket;)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create a new ParcelFileDescriptor from the specified Socket.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#fromSocket(java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] ParcelFileDescriptor::from_socket(
  socket : T,
) -> ParcelFileDescriptor? {
  let value = m_parcel_file_descriptor__from_socket.invoke_static_obj_obj(
    socket.as_socket().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"<init>", b"(Landroid/os/ParcelFileDescriptor;)V",
  false,
)

///|
/// Create a new ParcelFileDescriptor wrapped around another descriptor.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#ParcelFileDescriptor(android.os.ParcelFileDescriptor)>
pub fn[T : IsParcelFileDescriptor] ParcelFileDescriptor::new(
  wrapped : T,
) -> ParcelFileDescriptor {
  let made = m_parcel_file_descriptor__new.invoke_new_obj(
    wrapped.as_parcel_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => ParcelFileDescriptor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParcelFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_parcel_file_descriptor__open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"open", b"(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create a new ParcelFileDescriptor accessing a given file.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#open(java.io.File,%20int)>
pub fn[T : @JavaIo.IsFile] ParcelFileDescriptor::open(
  file : T,
  mode : Int32,
) -> ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_parcel_file_descriptor__open.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  let value = m_parcel_file_descriptor__open.invoke_static_obj(args)
  m_parcel_file_descriptor__open.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__open_handler_on_close_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"open", b"(Ljava/io/File;ILandroid/os/Handler;Landroid/os/ParcelFileDescriptor$OnCloseListener;)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create a new ParcelFileDescriptor accessing a given file.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#open(java.io.File,%20int,%20android.os.Handler,%20android.os.ParcelFileDescriptor.OnCloseListener)>
pub fn[
  T0 : @JavaIo.IsFile,
  T2 : IsHandler,
  T3 : IsParcelFileDescriptor_OnCloseListener,
] ParcelFileDescriptor::open_handler_on_close_listener(
  file : T0,
  mode : Int32,
  handler : T2,
  listener : T3,
) -> ParcelFileDescriptor? raise @JniRuntime.JniError {
  let args = m_parcel_file_descriptor__open_handler_on_close_listener.borrow_args(
    4,
  )
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  let held2 = handler.as_handler().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener
    .as_parcel_file_descriptor_on_close_listener()
    .as_jobject()
  args.set_obj(3, held3)
  let value = m_parcel_file_descriptor__open_handler_on_close_listener.invoke_static_obj(
    args,
  )
  m_parcel_file_descriptor__open_handler_on_close_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_parcel_file_descriptor__parse_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"parseMode", b"(Ljava/lang/String;)I", true,
)

///|
/// Converts a string representing a file mode, such as "rw", into a bitmask suitable for use with `#open`.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#parseMode(java.lang.String)>
pub fn ParcelFileDescriptor::parse_mode(mode : String) -> Int32 {
  let args = m_parcel_file_descriptor__parse_mode.borrow_args(1)
  args.set_string(0, mode)
  let value = m_parcel_file_descriptor__parse_mode.invoke_static_i32(args)
  args.drop_locals()
  m_parcel_file_descriptor__parse_mode.release_args()
  value
}

///|
let m_parcel_file_descriptor__stat_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"getStatSize", b"()J", false,
)

///|
/// Return the total size of the file representing this fd, as determined by `stat()`.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#getStatSize()>
pub fn ParcelFileDescriptor::stat_size(self : ParcelFileDescriptor) -> Int64 {
  let value = m_parcel_file_descriptor__stat_size.invoke_i64_0(self.0)
  value
}

///|
let m_parcel_file_descriptor__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#toString()>
pub fn ParcelFileDescriptor::to_string_(self : ParcelFileDescriptor) -> String? {
  let value = m_parcel_file_descriptor__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_parcel_file_descriptor__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"wrap", b"(Landroid/os/ParcelFileDescriptor;Landroid/os/Handler;Landroid/os/ParcelFileDescriptor$OnCloseListener;)Landroid/os/ParcelFileDescriptor;",
  true,
)

///|
/// Create a new ParcelFileDescriptor wrapping an already-opened file.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#wrap(android.os.ParcelFileDescriptor,%20android.os.Handler,%20android.os.ParcelFileDescriptor.OnCloseListener)>
pub fn[
  T0 : IsParcelFileDescriptor,
  T1 : IsHandler,
  T2 : IsParcelFileDescriptor_OnCloseListener,
] ParcelFileDescriptor::wrap(
  pfd : T0,
  handler : T1,
  listener : T2,
) -> ParcelFileDescriptor raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_parcel_file_descriptor__wrap.borrow_args(3)
  let held0 = pfd.as_parcel_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = handler.as_handler().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener
    .as_parcel_file_descriptor_on_close_listener()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_parcel_file_descriptor__wrap.invoke_static_obj(args)
  m_parcel_file_descriptor__wrap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ParcelFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ParcelFileDescriptor::from_jobject(obj)
  }
}

///|
pub fn ParcelFileDescriptor::wrap_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_parcel_file_descriptor__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// If `Parcelable#PARCELABLE_WRITE_RETURN_VALUE` is set in flags, the file descriptor will be closed after a copy is written to the Parcel.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] ParcelFileDescriptor::write_to_parcel(
  self : ParcelFileDescriptor,
  out : T,
  flags : Int32,
) -> Unit {
  m_parcel_file_descriptor__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelFileDescriptor::cast(
  obj : T,
) -> ParcelFileDescriptor? {
  @JniRuntime.cast(obj.as_jobject())
}
