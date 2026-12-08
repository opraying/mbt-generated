///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem>
/// java: java.nio.file.FileSystem
pub struct FileSystem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileSystem with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileSystem with fn from_jobject(obj) {
  FileSystem(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileSystem with fn static_class_name() {
  Some(b"java/nio/file/FileSystem")
}

///|
pub impl Eq for FileSystem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileSystem with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileSystem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileSystem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileSystem with Eq::{equal, not_equal}

///|
pub extend FileSystem with Hash::{hash_combine, hash}

///|
pub extend FileSystem with Show::{output, to_string}

///|
pub impl @debug.Debug for FileSystem with fn to_repr(self) {
  @debug.Repr::opaque_("FileSystem", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileSystem with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileSystem {
  fn as_file_system(Self) -> FileSystem
}

///|
pub impl IsFileSystem for FileSystem with fn as_file_system(self) {
  self
}

///|
pub extend FileSystem with IsFileSystem::{as_file_system}

///|
pub impl @JavaIo.IsCloseable for FileSystem with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend FileSystem with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for FileSystem with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend FileSystem with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for FileSystem with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileSystem with @JavaLang.IsObject::{as_object}

///|
let m_file_system__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#close()>
pub fn FileSystem::close(self : FileSystem) -> Unit raise @JniRuntime.JniError {
  m_file_system__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_file_system__file_stores : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"getFileStores", b"()Ljava/lang/Iterable;", false,
)

///|
/// signature: ()Ljava/lang/Iterable<Ljava/nio/file/FileStore;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#getFileStores()>
pub fn FileSystem::file_stores(
  self : FileSystem,
) -> @JavaLang.Iterable[FileStore]? {
  let value = m_file_system__file_stores.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Iterable::from_jobject(obj))
  }
}

///|
let m_file_system__get_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"getPath", b"(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#getPath(java.lang.String,%20java.lang.String[])>
pub fn FileSystem::get_path(
  self : FileSystem,
  arg0 : String,
  arg1 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Path? {
  let args = m_file_system__get_path.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let value = m_file_system__get_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_file_system__get_path.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_file_system__get_path_matcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"getPathMatcher", b"(Ljava/lang/String;)Ljava/nio/file/PathMatcher;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#getPathMatcher(java.lang.String)>
pub fn FileSystem::get_path_matcher(
  self : FileSystem,
  arg0 : String,
) -> PathMatcher? {
  let args = m_file_system__get_path_matcher.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_file_system__get_path_matcher.invoke_obj(self.0, args)
  args.drop_locals()
  m_file_system__get_path_matcher.release_args()
  match value {
    None => None
    Some(obj) => Some(PathMatcher::from_jobject(obj))
  }
}

///|
let m_file_system__is_open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"isOpen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#isOpen()>
pub fn FileSystem::is_open(self : FileSystem) -> Bool {
  let value = m_file_system__is_open.invoke_bool_0(self.0)
  value
}

///|
let m_file_system__is_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"isReadOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#isReadOnly()>
pub fn FileSystem::is_read_only(self : FileSystem) -> Bool {
  let value = m_file_system__is_read_only.invoke_bool_0(self.0)
  value
}

///|
let m_file_system__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#FileSystem()>
pub fn FileSystem::new() -> FileSystem {
  let made = m_file_system__new.invoke_new_0()
  match made {
    Some(obj) => FileSystem::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileSystem::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_system__new_watch_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"newWatchService", b"()Ljava/nio/file/WatchService;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#newWatchService()>
pub fn FileSystem::new_watch_service(
  self : FileSystem,
) -> WatchService? raise @JniRuntime.JniError {
  let value = m_file_system__new_watch_service.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WatchService::from_jobject(obj))
  }
}

///|
let m_file_system__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"provider", b"()Ljava/nio/file/spi/FileSystemProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#provider()>
pub fn FileSystem::provider(
  self : FileSystem,
) -> @JavaNioFileSpi.FileSystemProvider? {
  let value = m_file_system__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNioFileSpi.FileSystemProvider::from_jobject(obj))
  }
}

///|
let m_file_system__root_directories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"getRootDirectories", b"()Ljava/lang/Iterable;",
  false,
)

///|
/// signature: ()Ljava/lang/Iterable<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#getRootDirectories()>
pub fn FileSystem::root_directories(
  self : FileSystem,
) -> @JavaLang.Iterable[Path]? {
  let value = m_file_system__root_directories.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Iterable::from_jobject(obj))
  }
}

///|
let m_file_system__separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"getSeparator", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#getSeparator()>
pub fn FileSystem::separator(self : FileSystem) -> String? {
  let value = m_file_system__separator.invoke_string_0(self.0)
  value
}

///|
let m_file_system__supported_file_attribute_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"supportedFileAttributeViews", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#supportedFileAttributeViews()>
pub fn FileSystem::supported_file_attribute_views(
  self : FileSystem,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_file_system__supported_file_attribute_views.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_file_system__user_principal_lookup_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystem", b"getUserPrincipalLookupService", b"()Ljava/nio/file/attribute/UserPrincipalLookupService;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystem#getUserPrincipalLookupService()>
pub fn FileSystem::user_principal_lookup_service(
  self : FileSystem,
) -> @JavaNioFileAttribute.UserPrincipalLookupService? {
  let value = m_file_system__user_principal_lookup_service.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@JavaNioFileAttribute.UserPrincipalLookupService::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FileSystem::cast(obj : T) -> FileSystem? {
  @JniRuntime.cast(obj.as_jobject())
}
