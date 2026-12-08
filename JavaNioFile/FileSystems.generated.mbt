///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystems>
/// java: java.nio.file.FileSystems
pub struct FileSystems(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileSystems with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileSystems with fn from_jobject(obj) {
  FileSystems(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileSystems with fn static_class_name() {
  Some(b"java/nio/file/FileSystems")
}

///|
pub impl Eq for FileSystems with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileSystems with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileSystems with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileSystems with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileSystems with Eq::{equal, not_equal}

///|
pub extend FileSystems with Hash::{hash_combine, hash}

///|
pub extend FileSystems with Show::{output, to_string}

///|
pub impl @debug.Debug for FileSystems with fn to_repr(self) {
  @debug.Repr::opaque_("FileSystems", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileSystems with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileSystems {
  fn as_file_systems(Self) -> FileSystems
}

///|
pub impl IsFileSystems for FileSystems with fn as_file_systems(self) {
  self
}

///|
pub extend FileSystems with IsFileSystems::{as_file_systems}

///|
pub impl @JavaLang.IsObject for FileSystems with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileSystems with @JavaLang.IsObject::{as_object}

///|
let m_file_systems__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystems", b"getDefault", b"()Ljava/nio/file/FileSystem;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystems#getDefault()>
pub fn FileSystems::get_default() -> FileSystem? {
  let value = m_file_systems__get_default.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(FileSystem::from_jobject(obj))
  }
}

///|
let m_file_systems__get_file_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystems", b"getFileSystem", b"(Ljava/net/URI;)Ljava/nio/file/FileSystem;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystems#getFileSystem(java.net.URI)>
pub fn[T : @JavaNet.IsURI] FileSystems::get_file_system(uri : T) -> FileSystem? {
  let value = m_file_systems__get_file_system.invoke_static_obj_obj(
    uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FileSystem::from_jobject(obj))
  }
}

///|
let m_file_systems__new_file_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystems", b"newFileSystem", b"(Ljava/net/URI;Ljava/util/Map;)Ljava/nio/file/FileSystem;",
  true,
)

///|
/// signature: (Ljava/net/URI;Ljava/util/Map<Ljava/lang/String;*>;)Ljava/nio/file/FileSystem;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystems#newFileSystem(java.net.URI,%20java.util.Map)>
pub fn[T0 : @JavaNet.IsURI, T1 : @JavaUtil.IsMap] FileSystems::new_file_system(
  uri : T0,
  env : T1,
) -> FileSystem? raise @JniRuntime.JniError {
  let args = m_file_systems__new_file_system.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = env.as_map().as_jobject()
  args.set_obj(1, held1)
  let value = m_file_systems__new_file_system.invoke_static_obj(args)
  m_file_systems__new_file_system.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileSystem::from_jobject(obj))
  }
}

///|
let m_file_systems__new_file_system_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystems", b"newFileSystem", b"(Ljava/net/URI;Ljava/util/Map;Ljava/lang/ClassLoader;)Ljava/nio/file/FileSystem;",
  true,
)

///|
/// signature: (Ljava/net/URI;Ljava/util/Map<Ljava/lang/String;*>;Ljava/lang/ClassLoader;)Ljava/nio/file/FileSystem;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystems#newFileSystem(java.net.URI,%20java.util.Map,%20java.lang.ClassLoader)>
pub fn[T0 : @JavaNet.IsURI, T1 : @JavaUtil.IsMap, T2 : @JavaLang.IsClassLoader] FileSystems::new_file_system_class_loader(
  uri : T0,
  env : T1,
  loader : T2,
) -> FileSystem? raise @JniRuntime.JniError {
  let args = m_file_systems__new_file_system_class_loader.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = env.as_map().as_jobject()
  args.set_obj(1, held1)
  let held2 = loader.as_class_loader().as_jobject()
  args.set_obj(2, held2)
  let value = m_file_systems__new_file_system_class_loader.invoke_static_obj(
    args,
  )
  m_file_systems__new_file_system_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileSystem::from_jobject(obj))
  }
}

///|
let m_file_systems__new_file_system_path_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystems", b"newFileSystem", b"(Ljava/nio/file/Path;Ljava/lang/ClassLoader;)Ljava/nio/file/FileSystem;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystems#newFileSystem(java.nio.file.Path,%20java.lang.ClassLoader)>
pub fn[T0 : IsPath, T1 : @JavaLang.IsClassLoader] FileSystems::new_file_system_path_class_loader(
  path : T0,
  loader : T1,
) -> FileSystem? raise @JniRuntime.JniError {
  let args = m_file_systems__new_file_system_path_class_loader.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let value = m_file_systems__new_file_system_path_class_loader.invoke_static_obj(
    args,
  )
  m_file_systems__new_file_system_path_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileSystem::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FileSystems::cast(obj : T) -> FileSystems? {
  @JniRuntime.cast(obj.as_jobject())
}
