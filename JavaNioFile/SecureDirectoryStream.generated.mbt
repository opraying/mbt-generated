///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;Ljava/nio/file/DirectoryStream<TT;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/SecureDirectoryStream>
/// java: java.nio.file.SecureDirectoryStream
pub struct SecureDirectoryStream[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for SecureDirectoryStream[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for SecureDirectoryStream[T] with fn from_jobject(
  obj,
) {
  SecureDirectoryStream(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for SecureDirectoryStream[T] with fn static_class_name() {
  Some(b"java/nio/file/SecureDirectoryStream")
}

///|
pub impl[T] Eq for SecureDirectoryStream[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for SecureDirectoryStream[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for SecureDirectoryStream[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecureDirectoryStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecureDirectoryStream with Eq::{equal, not_equal}

///|
pub extend SecureDirectoryStream with Hash::{hash_combine, hash}

///|
pub extend SecureDirectoryStream with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for SecureDirectoryStream[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecureDirectoryStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecureDirectoryStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecureDirectoryStream {
  fn as_secure_directory_stream(Self) -> SecureDirectoryStream[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsSecureDirectoryStream for SecureDirectoryStream[T] with fn as_secure_directory_stream(
  self,
) {
  SecureDirectoryStream::from_jobject(self.0)
}

///|
pub extend SecureDirectoryStream with IsSecureDirectoryStream::{
  as_secure_directory_stream,
}

///|
pub impl[T] @JavaIo.IsCloseable for SecureDirectoryStream[T] with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SecureDirectoryStream with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl[T] @JavaLang.IsAutoCloseable for SecureDirectoryStream[T] with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SecureDirectoryStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl[T] @JavaLang.IsIterable for SecureDirectoryStream[T] with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend SecureDirectoryStream with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[T] @JavaLang.IsObject for SecureDirectoryStream[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SecureDirectoryStream with @JavaLang.IsObject::{as_object}

///|
pub impl[T] IsDirectoryStream for SecureDirectoryStream[T] with fn as_directory_stream(
  self,
) {
  DirectoryStream::from_jobject(self.0)
}

///|
pub extend SecureDirectoryStream with IsDirectoryStream::{as_directory_stream}

///|
let m_secure_directory_stream__delete_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SecureDirectoryStream", b"deleteDirectory", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/java/nio/file/SecureDirectoryStream#deleteDirectory(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SecureDirectoryStream::delete_directory(
  self : SecureDirectoryStream[T],
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_secure_directory_stream__delete_directory.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_secure_directory_stream__delete_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SecureDirectoryStream", b"deleteFile", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/java/nio/file/SecureDirectoryStream#deleteFile(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SecureDirectoryStream::delete_file(
  self : SecureDirectoryStream[T],
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_secure_directory_stream__delete_file.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_secure_directory_stream__get_file_attribute_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SecureDirectoryStream", b"getFileAttributeView", b"(Ljava/lang/Class;)Ljava/nio/file/attribute/FileAttributeView;",
  false,
)

///|
/// signature: <V::Ljava/nio/file/attribute/FileAttributeView;>(Ljava/lang/Class<TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/nio/file/SecureDirectoryStream#getFileAttributeView(java.lang.Class)>
pub fn[T, V : @JniRuntime.JavaObject] SecureDirectoryStream::get_file_attribute_view(
  self : SecureDirectoryStream[T],
  arg0 : @JavaLang.Class[V],
) -> V? {
  let value = m_secure_directory_stream__get_file_attribute_view.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_secure_directory_stream__get_file_attribute_view_object_class_array_link_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SecureDirectoryStream", b"getFileAttributeView", b"(Ljava/lang/Object;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;",
  false,
)

///|
/// signature: <V::Ljava/nio/file/attribute/FileAttributeView;>(TT;Ljava/lang/Class<TV;>;[Ljava/nio/file/LinkOption;)TV;
/// Docs: <https://developer.android.com/reference/java/nio/file/SecureDirectoryStream#getFileAttributeView(java.lang.Object,%20java.lang.Class,%20java.nio.file.LinkOption[])>
pub fn[T : @JniRuntime.JavaObject, V : @JniRuntime.JavaObject] SecureDirectoryStream::get_file_attribute_view_object_class_array_link_option(
  self : SecureDirectoryStream[T],
  arg0 : T,
  arg1 : @JavaLang.Class[V],
  arg2 : @JniRuntime.JObjectArray[LinkOption],
) -> V? {
  let args = m_secure_directory_stream__get_file_attribute_view_object_class_array_link_option.borrow_args(
    3,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  let value = m_secure_directory_stream__get_file_attribute_view_object_class_array_link_option.invoke_obj(
    self.0,
    args,
  )
  m_secure_directory_stream__get_file_attribute_view_object_class_array_link_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_secure_directory_stream__move_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SecureDirectoryStream", b"move", b"(Ljava/lang/Object;Ljava/nio/file/SecureDirectoryStream;Ljava/lang/Object;)V",
  false,
)

///|
/// signature: (TT;Ljava/nio/file/SecureDirectoryStream<TT;>;TT;)V
/// Docs: <https://developer.android.com/reference/java/nio/file/SecureDirectoryStream#move(java.lang.Object,%20java.nio.file.SecureDirectoryStream,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsSecureDirectoryStream] SecureDirectoryStream::move_(
  self : SecureDirectoryStream[T],
  arg0 : T,
  arg1 : W,
  arg2 : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_secure_directory_stream__move_.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_secure_directory_stream().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  m_secure_directory_stream__move_.invoke_void(self.0, args)
  m_secure_directory_stream__move_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_secure_directory_stream__new_byte_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SecureDirectoryStream", b"newByteChannel", b"(Ljava/lang/Object;Ljava/util/Set;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/channels/SeekableByteChannel;",
  false,
)

///|
/// signature: (TT;Ljava/util/Set<+Ljava/nio/file/OpenOption;>;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/channels/SeekableByteChannel;
/// Docs: <https://developer.android.com/reference/java/nio/file/SecureDirectoryStream#newByteChannel(java.lang.Object,%20java.util.Set,%20java.nio.file.attribute.FileAttribute[])>
pub fn[T : @JniRuntime.JavaObject, W : @JavaUtil.IsSet] SecureDirectoryStream::new_byte_channel(
  self : SecureDirectoryStream[T],
  arg0 : T,
  arg1 : W,
  arg2 : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> @JavaNioChannels.SeekableByteChannel? raise @JniRuntime.JniError {
  let args = m_secure_directory_stream__new_byte_channel.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  let value = m_secure_directory_stream__new_byte_channel.invoke_obj(
    self.0,
    args,
  )
  m_secure_directory_stream__new_byte_channel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.SeekableByteChannel::from_jobject(obj))
  }
}

///|
let m_secure_directory_stream__new_directory_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SecureDirectoryStream", b"newDirectoryStream", b"(Ljava/lang/Object;[Ljava/nio/file/LinkOption;)Ljava/nio/file/SecureDirectoryStream;",
  false,
)

///|
/// signature: (TT;[Ljava/nio/file/LinkOption;)Ljava/nio/file/SecureDirectoryStream<TT;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/SecureDirectoryStream#newDirectoryStream(java.lang.Object,%20java.nio.file.LinkOption[])>
pub fn[T : @JniRuntime.JavaObject] SecureDirectoryStream::new_directory_stream(
  self : SecureDirectoryStream[T],
  arg0 : T,
  arg1 : @JniRuntime.JObjectArray[LinkOption],
) -> SecureDirectoryStream[T]? raise @JniRuntime.JniError {
  let value = m_secure_directory_stream__new_directory_stream.invoke_obj_obj_obj(
    self.0,
    arg0.as_jobject(),
    arg1.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecureDirectoryStream::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] SecureDirectoryStream::cast(
  obj : W,
) -> SecureDirectoryStream[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: ()Ljava/util/Iterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryStream#iterator()>
pub fn[T] SecureDirectoryStream::iterator(
  self : SecureDirectoryStream[T],
) -> @JavaUtil.Iterator[T]? {
  let super_ : DirectoryStream[T] = DirectoryStream::from_jobject(self.0)
  super_.iterator()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Closeable#close()>
pub fn[T] SecureDirectoryStream::close(
  self : SecureDirectoryStream[T],
) -> Unit raise @JniRuntime.JniError {
  self.as_closeable().close()
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] SecureDirectoryStream::for_each(
  self : SecureDirectoryStream[T],
  action : W,
) -> Unit {
  let super_ : @JavaLang.Iterable[T] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `T?` (`None` for Java `null`).
pub fn[T : @JniRuntime.JavaObject] SecureDirectoryStream::iter(
  self : SecureDirectoryStream[T],
) -> Iter[T?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(T::from_jobject(x))
    }
  })
}
