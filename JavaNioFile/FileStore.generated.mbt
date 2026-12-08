///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore>
/// java: java.nio.file.FileStore
pub struct FileStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileStore with fn from_jobject(obj) {
  FileStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileStore with fn static_class_name() {
  Some(b"java/nio/file/FileStore")
}

///|
pub impl Eq for FileStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileStore with Eq::{equal, not_equal}

///|
pub extend FileStore with Hash::{hash_combine, hash}

///|
pub extend FileStore with Show::{output, to_string}

///|
pub impl @debug.Debug for FileStore with fn to_repr(self) {
  @debug.Repr::opaque_("FileStore", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileStore {
  fn as_file_store(Self) -> FileStore
}

///|
pub impl IsFileStore for FileStore with fn as_file_store(self) {
  self
}

///|
pub extend FileStore with IsFileStore::{as_file_store}

///|
pub impl @JavaLang.IsObject for FileStore with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileStore with @JavaLang.IsObject::{as_object}

///|
let m_file_store__block_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"getBlockSize", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#getBlockSize()>
pub fn FileStore::block_size(
  self : FileStore,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_file_store__block_size.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn FileStore::block_size_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_file_store__get_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"getAttribute", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#getAttribute(java.lang.String)>
pub fn FileStore::get_attribute(
  self : FileStore,
  tag : String,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let args = m_file_store__get_attribute.borrow_args(1)
  args.set_string(0, tag)
  let value = m_file_store__get_attribute.invoke_obj(self.0, args)
  args.drop_locals()
  m_file_store__get_attribute.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_file_store__get_file_store_attribute_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"getFileStoreAttributeView", b"(Ljava/lang/Class;)Ljava/nio/file/attribute/FileStoreAttributeView;",
  false,
)

///|
/// signature: <V::Ljava/nio/file/attribute/FileStoreAttributeView;>(Ljava/lang/Class<TV;>;)TV;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#getFileStoreAttributeView(java.lang.Class)>
pub fn[V : @JniRuntime.JavaObject] FileStore::get_file_store_attribute_view(
  self : FileStore,
  arg0 : @JavaLang.Class[V],
) -> V? {
  let value = m_file_store__get_file_store_attribute_view.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_file_store__is_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"isReadOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#isReadOnly()>
pub fn FileStore::is_read_only(self : FileStore) -> Bool {
  let value = m_file_store__is_read_only.invoke_bool_0(self.0)
  value
}

///|
let m_file_store__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"name", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#name()>
pub fn FileStore::name(self : FileStore) -> String? {
  let value = m_file_store__name.invoke_string_0(self.0)
  value
}

///|
let m_file_store__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#FileStore()>
pub fn FileStore::new() -> FileStore {
  let made = m_file_store__new.invoke_new_0()
  match made {
    Some(obj) => FileStore::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileStore::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_store__supports_file_attribute_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"supportsFileAttributeView", b"(Ljava/lang/Class;)Z",
  false,
)

///|
/// signature: (Ljava/lang/Class<+Ljava/nio/file/attribute/FileAttributeView;>;)Z
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#supportsFileAttributeView(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] FileStore::supports_file_attribute_view(
  self : FileStore,
  arg0 : T,
) -> Bool {
  let value = m_file_store__supports_file_attribute_view.invoke_bool_obj(
    self.0,
    arg0.as_class().as_jobject(),
  )
  value
}

///|
let m_file_store__supports_file_attribute_view_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"supportsFileAttributeView", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#supportsFileAttributeView(java.lang.String)>
pub fn FileStore::supports_file_attribute_view_string(
  self : FileStore,
  arg0 : String,
) -> Bool {
  let args = m_file_store__supports_file_attribute_view_string.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_file_store__supports_file_attribute_view_string.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_file_store__supports_file_attribute_view_string.release_args()
  value
}

///|
let m_file_store__total_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"getTotalSpace", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#getTotalSpace()>
pub fn FileStore::total_space(
  self : FileStore,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_file_store__total_space.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_file_store__type_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"type", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#type()>
pub fn FileStore::type_(self : FileStore) -> String? {
  let value = m_file_store__type_.invoke_string_0(self.0)
  value
}

///|
let m_file_store__unallocated_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"getUnallocatedSpace", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#getUnallocatedSpace()>
pub fn FileStore::unallocated_space(
  self : FileStore,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_file_store__unallocated_space.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_file_store__usable_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileStore", b"getUsableSpace", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileStore#getUsableSpace()>
pub fn FileStore::usable_space(
  self : FileStore,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_file_store__usable_space.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FileStore::cast(obj : T) -> FileStore? {
  @JniRuntime.cast(obj.as_jobject())
}
