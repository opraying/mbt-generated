///|
/// signature: Ljava/lang/Object;Ljava/lang/Comparable<Ljava/nio/file/Path;>;Ljava/lang/Iterable<Ljava/nio/file/Path;>;Ljava/nio/file/Watchable;
/// Docs: <https://developer.android.com/reference/java/nio/file/Path>
/// java: java.nio.file.Path
pub struct Path(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Path with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Path with fn from_jobject(obj) {
  Path(obj)
}

///|
pub impl @JniRuntime.JavaObject for Path with fn static_class_name() {
  Some(b"java/nio/file/Path")
}

///|
pub impl Eq for Path with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Path with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Path with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Path with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Path with Eq::{equal, not_equal}

///|
pub extend Path with Hash::{hash_combine, hash}

///|
pub extend Path with Show::{output, to_string}

///|
pub impl @debug.Debug for Path with fn to_repr(self) {
  @debug.Repr::opaque_("Path", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Path with @debug.Debug::{to_repr}

///|
pub(open) trait IsPath {
  fn as_path(Self) -> Path
}

///|
pub impl IsPath for Path with fn as_path(self) {
  self
}

///|
pub extend Path with IsPath::{as_path}

///|
pub impl @JavaLang.IsComparable for Path with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Path with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsIterable for Path with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend Path with @JavaLang.IsIterable::{as_iterable}

///|
pub impl @JavaLang.IsObject for Path with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Path with @JavaLang.IsObject::{as_object}

///|
pub impl IsWatchable for Path with fn as_watchable(self) {
  Watchable::from_jobject(self.0)
}

///|
pub extend Path with IsWatchable::{as_watchable}

///|
let m_path__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"compareTo", b"(Ljava/nio/file/Path;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#compareTo(java.nio.file.Path)>
pub fn[T : IsPath] Path::compare_to(self : Path, arg0 : T) -> Int32 {
  let value = m_path__compare_to.invoke_i32_obj(
    self.0,
    arg0.as_path().as_jobject(),
  )
  value
}

///|
let m_path__ends_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"endsWith", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#endsWith(java.lang.String)>
pub fn Path::ends_with(self : Path, suffix : String) -> Bool {
  let args = m_path__ends_with.borrow_args(1)
  args.set_string(0, suffix)
  let value = m_path__ends_with.invoke_bool(self.0, args)
  args.drop_locals()
  m_path__ends_with.release_args()
  value
}

///|
let m_path__ends_with_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"endsWith", b"(Ljava/nio/file/Path;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#endsWith(java.nio.file.Path)>
pub fn[T : IsPath] Path::ends_with_path(self : Path, arg0 : T) -> Bool {
  let value = m_path__ends_with_path.invoke_bool_obj(
    self.0,
    arg0.as_path().as_jobject(),
  )
  value
}

///|
let m_path__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Path::equals(self : Path, arg0 : T) -> Bool {
  let value = m_path__equals.invoke_bool_obj(
    self.0,
    arg0.as_object().as_jobject(),
  )
  value
}

///|
let m_path__file_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"getFileName", b"()Ljava/nio/file/Path;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#getFileName()>
pub fn Path::file_name(self : Path) -> Path? {
  let value = m_path__file_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__file_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"getFileSystem", b"()Ljava/nio/file/FileSystem;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#getFileSystem()>
pub fn Path::file_system(self : Path) -> FileSystem? {
  let value = m_path__file_system.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FileSystem::from_jobject(obj))
  }
}

///|
let m_path__get_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"getName", b"(I)Ljava/nio/file/Path;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#getName(int)>
pub fn Path::get_name(self : Path, arg0 : Int32) -> Path? {
  let value = m_path__get_name.invoke_obj_i32(self.0, arg0)
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#hashCode()>
pub fn Path::hash_code(self : Path) -> Int32 {
  let value = m_path__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_path__is_absolute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"isAbsolute", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#isAbsolute()>
pub fn Path::is_absolute(self : Path) -> Bool {
  let value = m_path__is_absolute.invoke_bool_0(self.0)
  value
}

///|
let m_path__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// signature: ()Ljava/util/Iterator<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#iterator()>
pub fn Path::iterator(self : Path) -> @JavaUtil.Iterator[Path]? {
  let value = m_path__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_path__name_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"getNameCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#getNameCount()>
pub fn Path::name_count(self : Path) -> Int32 {
  let value = m_path__name_count.invoke_i32_0(self.0)
  value
}

///|
let m_path__normalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"normalize", b"()Ljava/nio/file/Path;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#normalize()>
pub fn Path::normalize(self : Path) -> Path? {
  let value = m_path__normalize.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"of", b"(Ljava/net/URI;)Ljava/nio/file/Path;", true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#of(java.net.URI)>
pub fn[T : @JavaNet.IsURI] Path::of(uri : T) -> Path raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path__of.invoke_static_obj_obj(uri.as_uri().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path::from_jobject(obj)
  }
}

///|
pub fn Path::of_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_path__of_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"of", b"(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#of(java.lang.String,%20java.lang.String[])>
pub fn Path::of_string_array_string(
  first : String,
  more : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Path raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_path__of_string_array_string.borrow_args(2)
  args.set_string(0, first)
  let held1 = more.as_jobject()
  args.set_obj(1, held1)
  let value = m_path__of_string_array_string.invoke_static_obj(args)
  args.drop_locals()
  m_path__of_string_array_string.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path::from_jobject(obj)
  }
}

///|
pub fn Path::of_string_array_string_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_path__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"getParent", b"()Ljava/nio/file/Path;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#getParent()>
pub fn Path::parent(self : Path) -> Path? {
  let value = m_path__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__register : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"register", b"(Ljava/nio/file/WatchService;[Ljava/nio/file/WatchEvent$Kind;)Ljava/nio/file/WatchKey;",
  false,
)

///|
/// signature: (Ljava/nio/file/WatchService;[Ljava/nio/file/WatchEvent$Kind<*>;)Ljava/nio/file/WatchKey;
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#register(java.nio.file.WatchService,%20java.nio.file.WatchEvent.Kind[])>
pub fn[T : IsWatchService] Path::register(
  self : Path,
  arg0 : T,
  arg1 : @JniRuntime.JObjectArray[WatchEvent_Kind[@JniRuntime.JObject]],
) -> WatchKey? raise @JniRuntime.JniError {
  let value = m_path__register.invoke_obj_obj_obj(
    self.0,
    arg0.as_watch_service().as_jobject(),
    arg1.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WatchKey::from_jobject(obj))
  }
}

///|
let m_path__register_array_modifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"register", b"(Ljava/nio/file/WatchService;[Ljava/nio/file/WatchEvent$Kind;[Ljava/nio/file/WatchEvent$Modifier;)Ljava/nio/file/WatchKey;",
  false,
)

///|
/// signature: (Ljava/nio/file/WatchService;[Ljava/nio/file/WatchEvent$Kind<*>;[Ljava/nio/file/WatchEvent$Modifier;)Ljava/nio/file/WatchKey;
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#register(java.nio.file.WatchService,%20java.nio.file.WatchEvent.Kind[],%20java.nio.file.WatchEvent.Modifier[])>
pub fn[T : IsWatchService] Path::register_array_modifier(
  self : Path,
  arg0 : T,
  arg1 : @JniRuntime.JObjectArray[WatchEvent_Kind[@JniRuntime.JObject]],
  arg2 : @JniRuntime.JObjectArray[WatchEvent_Modifier],
) -> WatchKey? raise @JniRuntime.JniError {
  let args = m_path__register_array_modifier.borrow_args(3)
  let held0 = arg0.as_watch_service().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  let value = m_path__register_array_modifier.invoke_obj(self.0, args)
  m_path__register_array_modifier.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WatchKey::from_jobject(obj))
  }
}

///|
let m_path__relativize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"relativize", b"(Ljava/nio/file/Path;)Ljava/nio/file/Path;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#relativize(java.nio.file.Path)>
pub fn[T : IsPath] Path::relativize(self : Path, arg0 : T) -> Path? {
  let value = m_path__relativize.invoke_obj_obj(
    self.0,
    arg0.as_path().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__resolve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"resolve", b"(Ljava/lang/String;)Ljava/nio/file/Path;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#resolve(java.lang.String)>
pub fn Path::resolve(self : Path, arg0 : String) -> Path? {
  let args = m_path__resolve.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_path__resolve.invoke_obj(self.0, args)
  args.drop_locals()
  m_path__resolve.release_args()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__resolve_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"resolve", b"(Ljava/nio/file/Path;)Ljava/nio/file/Path;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#resolve(java.nio.file.Path)>
pub fn[T : IsPath] Path::resolve_path(self : Path, arg0 : T) -> Path? {
  let value = m_path__resolve_path.invoke_obj_obj(
    self.0,
    arg0.as_path().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__resolve_sibling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"resolveSibling", b"(Ljava/lang/String;)Ljava/nio/file/Path;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#resolveSibling(java.lang.String)>
pub fn Path::resolve_sibling(self : Path, arg0 : String) -> Path? {
  let args = m_path__resolve_sibling.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_path__resolve_sibling.invoke_obj(self.0, args)
  args.drop_locals()
  m_path__resolve_sibling.release_args()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__resolve_sibling_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"resolveSibling", b"(Ljava/nio/file/Path;)Ljava/nio/file/Path;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#resolveSibling(java.nio.file.Path)>
pub fn[T : IsPath] Path::resolve_sibling_path(self : Path, arg0 : T) -> Path? {
  let value = m_path__resolve_sibling_path.invoke_obj_obj(
    self.0,
    arg0.as_path().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"getRoot", b"()Ljava/nio/file/Path;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#getRoot()>
pub fn Path::root(self : Path) -> Path? {
  let value = m_path__root.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__starts_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"startsWith", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#startsWith(java.lang.String)>
pub fn Path::starts_with(self : Path, prefix : String) -> Bool {
  let args = m_path__starts_with.borrow_args(1)
  args.set_string(0, prefix)
  let value = m_path__starts_with.invoke_bool(self.0, args)
  args.drop_locals()
  m_path__starts_with.release_args()
  value
}

///|
let m_path__starts_with_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"startsWith", b"(Ljava/nio/file/Path;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#startsWith(java.nio.file.Path)>
pub fn[T : IsPath] Path::starts_with_path(self : Path, arg0 : T) -> Bool {
  let value = m_path__starts_with_path.invoke_bool_obj(
    self.0,
    arg0.as_path().as_jobject(),
  )
  value
}

///|
let m_path__subpath : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"subpath", b"(II)Ljava/nio/file/Path;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#subpath(int,%20int)>
pub fn Path::subpath(self : Path, arg0 : Int32, arg1 : Int32) -> Path? {
  let value = m_path__subpath.invoke_obj_i32_i32(self.0, arg0, arg1)
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__to_absolute_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"toAbsolutePath", b"()Ljava/nio/file/Path;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#toAbsolutePath()>
pub fn Path::to_absolute_path(self : Path) -> Path? {
  let value = m_path__to_absolute_path.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__to_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"toFile", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#toFile()>
pub fn Path::to_file(self : Path) -> @JavaIo.File? {
  let value = m_path__to_file.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_path__to_real_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"toRealPath", b"([Ljava/nio/file/LinkOption;)Ljava/nio/file/Path;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#toRealPath(java.nio.file.LinkOption[])>
pub fn Path::to_real_path(
  self : Path,
  arg0 : @JniRuntime.JObjectArray[LinkOption],
) -> Path? raise @JniRuntime.JniError {
  let value = m_path__to_real_path.invoke_obj_obj(self.0, arg0.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_path__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#toString()>
pub fn Path::to_string_(self : Path) -> String? {
  let value = m_path__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_path__to_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Path", b"toUri", b"()Ljava/net/URI;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Path#toUri()>
pub fn Path::to_uri(self : Path) -> @JavaNet.URI? {
  let value = m_path__to_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNet.URI::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Path::cast(obj : T) -> Path? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Path::for_each(
  self : Path,
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[Path] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `Path?` (`None` for Java `null`).
pub fn Path::iter(self : Path) -> Iter[Path?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(Path::from_jobject(x))
    }
  })
}
