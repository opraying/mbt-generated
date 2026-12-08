///|
/// signature: Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Comparable<Ljava/io/File;>;
/// Docs: <https://developer.android.com/reference/java/io/File>
/// java: java.io.File
pub struct File(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for File with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for File with fn from_jobject(obj) {
  File(obj)
}

///|
pub impl @JniRuntime.JavaObject for File with fn static_class_name() {
  Some(b"java/io/File")
}

///|
pub impl Eq for File with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for File with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for File with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend File with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend File with Eq::{equal, not_equal}

///|
pub extend File with Hash::{hash_combine, hash}

///|
pub extend File with Show::{output, to_string}

///|
pub impl @debug.Debug for File with fn to_repr(self) {
  @debug.Repr::opaque_("File", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend File with @debug.Debug::{to_repr}

///|
pub(open) trait IsFile {
  fn as_file(Self) -> File
}

///|
pub impl IsFile for File with fn as_file(self) {
  self
}

///|
pub extend File with IsFile::{as_file}

///|
pub impl IsSerializable for File with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend File with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for File with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend File with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for File with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend File with @JavaLang.IsObject::{as_object}

///|
let f_file__path_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/File", b"pathSeparator", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#pathSeparator>
pub fn File::get_path_separator() -> String {
  match f_file__path_separator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let f_file__path_separator_char : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/File", b"pathSeparatorChar", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#pathSeparatorChar>
pub fn File::get_path_separator_char() -> UInt16 {
  f_file__path_separator_char.get_static_char()
}

///|
let f_file__separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/File", b"separator", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#separator>
pub fn File::get_separator() -> String {
  match f_file__separator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let f_file__separator_char : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/File", b"separatorChar", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#separatorChar>
pub fn File::get_separator_char() -> UInt16 {
  f_file__separator_char.get_static_char()
}

///|
let m_file__absolute_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getAbsoluteFile", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getAbsoluteFile()>
pub fn File::absolute_file(self : File) -> File {
  let value = m_file__absolute_file.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => File::from_jobject(obj)
  }
}

///|
let m_file__absolute_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getAbsolutePath", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getAbsolutePath()>
pub fn File::absolute_path(self : File) -> String {
  let value = m_file__absolute_path.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_file__can_execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"canExecute", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#canExecute()>
pub fn File::can_execute(self : File) -> Bool {
  let value = m_file__can_execute.invoke_bool_0(self.0)
  value
}

///|
let m_file__can_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"canRead", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#canRead()>
pub fn File::can_read(self : File) -> Bool {
  let value = m_file__can_read.invoke_bool_0(self.0)
  value
}

///|
let m_file__can_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"canWrite", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#canWrite()>
pub fn File::can_write(self : File) -> Bool {
  let value = m_file__can_write.invoke_bool_0(self.0)
  value
}

///|
let m_file__canonical_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getCanonicalFile", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getCanonicalFile()>
pub fn File::canonical_file(self : File) -> File raise @JniRuntime.JniError {
  let value = m_file__canonical_file.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => File::from_jobject(obj)
  }
}

///|
let m_file__canonical_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getCanonicalPath", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getCanonicalPath()>
pub fn File::canonical_path(self : File) -> String raise @JniRuntime.JniError {
  let value = m_file__canonical_path.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_file__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"compareTo", b"(Ljava/io/File;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#compareTo(java.io.File)>
pub fn[T : IsFile] File::compare_to(self : File, pathname : T) -> Int32 {
  let value = m_file__compare_to.invoke_i32_obj(
    self.0,
    pathname.as_file().as_jobject(),
  )
  value
}

///|
let m_file__create_new_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"createNewFile", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#createNewFile()>
pub fn File::create_new_file(self : File) -> Bool raise @JniRuntime.JniError {
  let value = m_file__create_new_file.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_file__create_temp_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"createTempFile", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#createTempFile(java.lang.String,%20java.lang.String)>
pub fn File::create_temp_file(
  prefix : String,
  suffix : String?,
) -> File raise @JniRuntime.JniError {
  let args = m_file__create_temp_file.borrow_args(2)
  args.set_string(0, prefix)
  args.set_string_opt(1, suffix)
  let value = m_file__create_temp_file.invoke_static_obj(args)
  args.drop_locals()
  m_file__create_temp_file.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => File::from_jobject(obj)
  }
}

///|
let m_file__create_temp_file_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"createTempFile", b"(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#createTempFile(java.lang.String,%20java.lang.String,%20java.io.File)>
pub fn[T : IsFile] File::create_temp_file_file(
  prefix : String,
  suffix : String?,
  directory : T?,
) -> File raise @JniRuntime.JniError {
  let args = m_file__create_temp_file_file.borrow_args(3)
  args.set_string(0, prefix)
  args.set_string_opt(1, suffix)
  let held2 = match directory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_file__create_temp_file_file.invoke_static_obj(args)
  args.drop_locals()
  m_file__create_temp_file_file.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => File::from_jobject(obj)
  }
}

///|
let m_file__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"delete", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#delete()>
pub fn File::delete(self : File) -> Bool {
  let value = m_file__delete.invoke_bool_0(self.0)
  value
}

///|
let m_file__delete_on_exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"deleteOnExit", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#deleteOnExit()>
pub fn File::delete_on_exit(self : File) -> Unit {
  m_file__delete_on_exit.invoke_void_0(self.0)
}

///|
let m_file__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] File::equals(self : File, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_file__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_file__exists : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"exists", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#exists()>
pub fn File::exists(self : File) -> Bool {
  let value = m_file__exists.invoke_bool_0(self.0)
  value
}

///|
let m_file__free_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getFreeSpace", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getFreeSpace()>
pub fn File::free_space(self : File) -> Int64 {
  let value = m_file__free_space.invoke_i64_0(self.0)
  value
}

///|
let m_file__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#hashCode()>
pub fn File::hash_code(self : File) -> Int32 {
  let value = m_file__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_file__is_absolute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"isAbsolute", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#isAbsolute()>
pub fn File::is_absolute(self : File) -> Bool {
  let value = m_file__is_absolute.invoke_bool_0(self.0)
  value
}

///|
let m_file__is_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"isDirectory", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#isDirectory()>
pub fn File::is_directory(self : File) -> Bool {
  let value = m_file__is_directory.invoke_bool_0(self.0)
  value
}

///|
let m_file__is_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"isFile", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#isFile()>
pub fn File::is_file(self : File) -> Bool {
  let value = m_file__is_file.invoke_bool_0(self.0)
  value
}

///|
let m_file__is_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"isHidden", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#isHidden()>
pub fn File::is_hidden(self : File) -> Bool {
  let value = m_file__is_hidden.invoke_bool_0(self.0)
  value
}

///|
let m_file__last_modified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"lastModified", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#lastModified()>
pub fn File::last_modified(self : File) -> Int64 {
  let value = m_file__last_modified.invoke_i64_0(self.0)
  value
}

///|
let m_file__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"length", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#length()>
pub fn File::length(self : File) -> Int64 {
  let value = m_file__length.invoke_i64_0(self.0)
  value
}

///|
let m_file__list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"list", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#list()>
pub fn File::list(self : File) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_file__list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_file__list_filename_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"list", b"(Ljava/io/FilenameFilter;)[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#list(java.io.FilenameFilter)>
pub fn[T : IsFilenameFilter] File::list_filename_filter(
  self : File,
  filter : T?,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let held0 = match filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_filename_filter().as_jobject()
  }
  let value = m_file__list_filename_filter.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_file__list_files : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"listFiles", b"()[Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#listFiles()>
pub fn File::list_files(self : File) -> @JniRuntime.JObjectArray[File]? {
  let value = m_file__list_files.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_file__list_files_file_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"listFiles", b"(Ljava/io/FileFilter;)[Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#listFiles(java.io.FileFilter)>
pub fn[T : IsFileFilter] File::list_files_file_filter(
  self : File,
  filter : T?,
) -> @JniRuntime.JObjectArray[File]? {
  let held0 = match filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file_filter().as_jobject()
  }
  let value = m_file__list_files_file_filter.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_file__list_files_filename_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"listFiles", b"(Ljava/io/FilenameFilter;)[Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#listFiles(java.io.FilenameFilter)>
pub fn[T : IsFilenameFilter] File::list_files_filename_filter(
  self : File,
  filter : T?,
) -> @JniRuntime.JObjectArray[File]? {
  let held0 = match filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_filename_filter().as_jobject()
  }
  let value = m_file__list_files_filename_filter.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_file__list_roots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"listRoots", b"()[Ljava/io/File;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#listRoots()>
pub fn File::list_roots() -> @JniRuntime.JObjectArray[File] {
  let value = m_file__list_roots.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_file__mkdir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"mkdir", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#mkdir()>
pub fn File::mkdir(self : File) -> Bool {
  let value = m_file__mkdir.invoke_bool_0(self.0)
  value
}

///|
let m_file__mkdirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"mkdirs", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#mkdirs()>
pub fn File::mkdirs(self : File) -> Bool {
  let value = m_file__mkdirs.invoke_bool_0(self.0)
  value
}

///|
let m_file__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getName()>
pub fn File::name(self : File) -> String {
  let value = m_file__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_file__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#File(java.lang.String)>
pub fn File::new(pathname : String) -> File {
  let args = m_file__new.borrow_args(1)
  args.set_string(0, pathname)
  let made = m_file__new.invoke_new(args)
  args.drop_locals()
  m_file__new.release_args()
  match made {
    Some(obj) => File::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      File::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file__new_file_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"<init>", b"(Ljava/io/File;Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#File(java.io.File,%20java.lang.String)>
pub fn[T : IsFile] File::new_file_string(parent : T?, child : String) -> File {
  let args = m_file__new_file_string.borrow_args(2)
  let held0 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, child)
  let made = m_file__new_file_string.invoke_new(args)
  args.drop_locals()
  m_file__new_file_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => File::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      File::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#File(java.lang.String,%20java.lang.String)>
pub fn File::new_string(parent : String?, child : String) -> File {
  let args = m_file__new_string.borrow_args(2)
  args.set_string_opt(0, parent)
  args.set_string(1, child)
  let made = m_file__new_string.invoke_new(args)
  args.drop_locals()
  m_file__new_string.release_args()
  match made {
    Some(obj) => File::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      File::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file__new_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"<init>", b"(Ljava/net/URI;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#File(java.net.URI)>
pub fn File::new_uri(uri : @JniRuntime.JObject) -> File {
  let made = m_file__new_uri.invoke_new_obj(uri.as_jobject())
  match made {
    Some(obj) => File::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      File::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getParent", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getParent()>
pub fn File::parent(self : File) -> String? {
  let value = m_file__parent.invoke_string_0(self.0)
  value
}

///|
let m_file__parent_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getParentFile", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getParentFile()>
pub fn File::parent_file(self : File) -> File? {
  let value = m_file__parent_file.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(File::from_jobject(obj))
  }
}

///|
let m_file__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getPath", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getPath()>
pub fn File::path(self : File) -> String {
  let value = m_file__path.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_file__rename_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"renameTo", b"(Ljava/io/File;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#renameTo(java.io.File)>
pub fn[T : IsFile] File::rename_to(self : File, dest : T) -> Bool {
  let value = m_file__rename_to.invoke_bool_obj(
    self.0,
    dest.as_file().as_jobject(),
  )
  value
}

///|
let m_file__set_executable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"setExecutable", b"(Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#setExecutable(boolean)>
pub fn File::set_executable(self : File, executable : Bool) -> Bool {
  let args = m_file__set_executable.borrow_args(1)
  args.set_bool(0, executable)
  let value = m_file__set_executable.invoke_bool(self.0, args)
  m_file__set_executable.release_args()
  value
}

///|
let m_file__set_executable_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"setExecutable", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#setExecutable(boolean,%20boolean)>
pub fn File::set_executable_bool(
  self : File,
  executable : Bool,
  owner_only : Bool,
) -> Bool {
  let args = m_file__set_executable_bool.borrow_args(2)
  args.set_bool(0, executable)
  args.set_bool(1, owner_only)
  let value = m_file__set_executable_bool.invoke_bool(self.0, args)
  m_file__set_executable_bool.release_args()
  value
}

///|
let m_file__set_last_modified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"setLastModified", b"(J)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#setLastModified(long)>
pub fn File::set_last_modified(self : File, time : Int64) -> Bool {
  let args = m_file__set_last_modified.borrow_args(1)
  args.set_i64(0, time)
  let value = m_file__set_last_modified.invoke_bool(self.0, args)
  m_file__set_last_modified.release_args()
  value
}

///|
let m_file__set_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"setReadOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#setReadOnly()>
pub fn File::set_read_only(self : File) -> Bool {
  let value = m_file__set_read_only.invoke_bool_0(self.0)
  value
}

///|
let m_file__set_readable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"setReadable", b"(Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#setReadable(boolean)>
pub fn File::set_readable(self : File, readable : Bool) -> Bool {
  let args = m_file__set_readable.borrow_args(1)
  args.set_bool(0, readable)
  let value = m_file__set_readable.invoke_bool(self.0, args)
  m_file__set_readable.release_args()
  value
}

///|
let m_file__set_readable_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"setReadable", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#setReadable(boolean,%20boolean)>
pub fn File::set_readable_bool(
  self : File,
  readable : Bool,
  owner_only : Bool,
) -> Bool {
  let args = m_file__set_readable_bool.borrow_args(2)
  args.set_bool(0, readable)
  args.set_bool(1, owner_only)
  let value = m_file__set_readable_bool.invoke_bool(self.0, args)
  m_file__set_readable_bool.release_args()
  value
}

///|
let m_file__set_writable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"setWritable", b"(Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#setWritable(boolean)>
pub fn File::set_writable(self : File, writable : Bool) -> Bool {
  let args = m_file__set_writable.borrow_args(1)
  args.set_bool(0, writable)
  let value = m_file__set_writable.invoke_bool(self.0, args)
  m_file__set_writable.release_args()
  value
}

///|
let m_file__set_writable_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"setWritable", b"(ZZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#setWritable(boolean,%20boolean)>
pub fn File::set_writable_bool(
  self : File,
  writable : Bool,
  owner_only : Bool,
) -> Bool {
  let args = m_file__set_writable_bool.borrow_args(2)
  args.set_bool(0, writable)
  args.set_bool(1, owner_only)
  let value = m_file__set_writable_bool.invoke_bool(self.0, args)
  m_file__set_writable_bool.release_args()
  value
}

///|
let m_file__to_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"toPath", b"()Ljava/nio/file/Path;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#toPath()>
pub fn File::to_path(self : File) -> @JniRuntime.JObject {
  let value = m_file__to_path.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_file__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#toString()>
pub fn File::to_string_(self : File) -> String {
  let value = m_file__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_file__to_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"toURI", b"()Ljava/net/URI;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#toURI()>
pub fn File::to_uri(self : File) -> @JniRuntime.JObject {
  let value = m_file__to_uri.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_file__to_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"toURL", b"()Ljava/net/URL;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#toURL()>
pub fn File::to_url(
  self : File,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  let value = m_file__to_url.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_file__total_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getTotalSpace", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getTotalSpace()>
pub fn File::total_space(self : File) -> Int64 {
  let value = m_file__total_space.invoke_i64_0(self.0)
  value
}

///|
let m_file__usable_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/File", b"getUsableSpace", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/File#getUsableSpace()>
pub fn File::usable_space(self : File) -> Int64 {
  let value = m_file__usable_space.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] File::cast(obj : T) -> File? {
  @JniRuntime.cast(obj.as_jobject())
}
