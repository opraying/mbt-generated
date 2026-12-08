///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files>
/// java: java.nio.file.Files
pub struct Files(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Files with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Files with fn from_jobject(obj) {
  Files(obj)
}

///|
pub impl @JniRuntime.JavaObject for Files with fn static_class_name() {
  Some(b"java/nio/file/Files")
}

///|
pub impl Eq for Files with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Files with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Files with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Files with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Files with Eq::{equal, not_equal}

///|
pub extend Files with Hash::{hash_combine, hash}

///|
pub extend Files with Show::{output, to_string}

///|
pub impl @debug.Debug for Files with fn to_repr(self) {
  @debug.Repr::opaque_("Files", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Files with @debug.Debug::{to_repr}

///|
pub(open) trait IsFiles {
  fn as_files(Self) -> Files
}

///|
pub impl IsFiles for Files with fn as_files(self) {
  self
}

///|
pub extend Files with IsFiles::{as_files}

///|
pub impl @JavaLang.IsObject for Files with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Files with @JavaLang.IsObject::{as_object}

///|
let m_files__copy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"copy", b"(Ljava/nio/file/Path;Ljava/io/OutputStream;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#copy(java.nio.file.Path,%20java.io.OutputStream)>
pub fn[T0 : IsPath, T1 : @JavaIo.IsOutputStream] Files::copy(
  source : T0,
  out : T1,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_files__copy.borrow_args(2)
  let held0 = source.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_output_stream().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__copy.invoke_static_i64(args)
  m_files__copy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_files__copy_input_stream_path_array_copy_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"copy", b"(Ljava/io/InputStream;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#copy(java.io.InputStream,%20java.nio.file.Path,%20java.nio.file.CopyOption[])>
pub fn[T0 : @JavaIo.IsInputStream, T1 : IsPath] Files::copy_input_stream_path_array_copy_option(
  in_ : T0,
  target : T1,
  options : @JniRuntime.JObjectArray[CopyOption],
) -> Int64 raise @JniRuntime.JniError {
  let args = m_files__copy_input_stream_path_array_copy_option.borrow_args(3)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__copy_input_stream_path_array_copy_option.invoke_static_i64(
    args,
  )
  m_files__copy_input_stream_path_array_copy_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_files__copy_path_array_copy_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"copy", b"(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#copy(java.nio.file.Path,%20java.nio.file.Path,%20java.nio.file.CopyOption[])>
pub fn[T0 : IsPath, T1 : IsPath] Files::copy_path_array_copy_option(
  source : T0,
  target : T1,
  options : @JniRuntime.JObjectArray[CopyOption],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__copy_path_array_copy_option.borrow_args(3)
  let held0 = source.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__copy_path_array_copy_option.invoke_static_obj(args)
  m_files__copy_path_array_copy_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_directories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createDirectories", b"(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createDirectories(java.nio.file.Path,%20java.nio.file.attribute.FileAttribute[])>
pub fn[T : IsPath] Files::create_directories(
  dir : T,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_directories.borrow_args(2)
  let held0 = dir.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__create_directories.invoke_static_obj(args)
  m_files__create_directories.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createDirectory", b"(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createDirectory(java.nio.file.Path,%20java.nio.file.attribute.FileAttribute[])>
pub fn[T : IsPath] Files::create_directory(
  dir : T,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_directory.borrow_args(2)
  let held0 = dir.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__create_directory.invoke_static_obj(args)
  m_files__create_directory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createFile", b"(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createFile(java.nio.file.Path,%20java.nio.file.attribute.FileAttribute[])>
pub fn[T : IsPath] Files::create_file(
  path : T,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_file.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__create_file.invoke_static_obj(args)
  m_files__create_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_link : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createLink", b"(Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createLink(java.nio.file.Path,%20java.nio.file.Path)>
pub fn[T0 : IsPath, T1 : IsPath] Files::create_link(
  link : T0,
  existing : T1,
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_link.borrow_args(2)
  let held0 = link.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = existing.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__create_link.invoke_static_obj(args)
  m_files__create_link.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_symbolic_link : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createSymbolicLink", b"(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createSymbolicLink(java.nio.file.Path,%20java.nio.file.Path,%20java.nio.file.attribute.FileAttribute[])>
pub fn[T0 : IsPath, T1 : IsPath] Files::create_symbolic_link(
  link : T0,
  target : T1,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_symbolic_link.borrow_args(3)
  let held0 = link.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__create_symbolic_link.invoke_static_obj(args)
  m_files__create_symbolic_link.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_temp_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createTempDirectory", b"(Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createTempDirectory(java.lang.String,%20java.nio.file.attribute.FileAttribute[])>
pub fn Files::create_temp_directory(
  prefix : String,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_temp_directory.borrow_args(2)
  args.set_string(0, prefix)
  let held1 = attrs.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__create_temp_directory.invoke_static_obj(args)
  args.drop_locals()
  m_files__create_temp_directory.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_temp_directory_path_string_array_file_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createTempDirectory", b"(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createTempDirectory(java.nio.file.Path,%20java.lang.String,%20java.nio.file.attribute.FileAttribute[])>
pub fn[T : IsPath] Files::create_temp_directory_path_string_array_file_attribute(
  dir : T,
  prefix : String,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_temp_directory_path_string_array_file_attribute.borrow_args(
    3,
  )
  let held0 = dir.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__create_temp_directory_path_string_array_file_attribute.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_files__create_temp_directory_path_string_array_file_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_temp_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createTempFile", b"(Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createTempFile(java.lang.String,%20java.lang.String,%20java.nio.file.attribute.FileAttribute[])>
pub fn Files::create_temp_file(
  prefix : String,
  suffix : String,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_temp_file.borrow_args(3)
  args.set_string(0, prefix)
  args.set_string(1, suffix)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__create_temp_file.invoke_static_obj(args)
  args.drop_locals()
  m_files__create_temp_file.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__create_temp_file_path_string_string_array_file_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"createTempFile", b"(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#createTempFile(java.nio.file.Path,%20java.lang.String,%20java.lang.String,%20java.nio.file.attribute.FileAttribute[])>
pub fn[T : IsPath] Files::create_temp_file_path_string_string_array_file_attribute(
  dir : T,
  prefix : String,
  suffix : String,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__create_temp_file_path_string_string_array_file_attribute.borrow_args(
    4,
  )
  let held0 = dir.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  args.set_string(2, suffix)
  let held3 = attrs.as_jobject()
  args.set_obj(3, held3)
  let value = m_files__create_temp_file_path_string_string_array_file_attribute.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_files__create_temp_file_path_string_string_array_file_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"delete", b"(Ljava/nio/file/Path;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#delete(java.nio.file.Path)>
pub fn[T : IsPath] Files::delete(path : T) -> Unit raise @JniRuntime.JniError {
  m_files__delete.invoke_static_void_obj(path.as_path().as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_files__delete_if_exists : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"deleteIfExists", b"(Ljava/nio/file/Path;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#deleteIfExists(java.nio.file.Path)>
pub fn[T : IsPath] Files::delete_if_exists(
  path : T,
) -> Bool raise @JniRuntime.JniError {
  let value = m_files__delete_if_exists.invoke_static_bool_obj(
    path.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_files__exists : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"exists", b"(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#exists(java.nio.file.Path,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::exists(
  path : T,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> Bool {
  let args = m_files__exists.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__exists.invoke_static_bool(args)
  m_files__exists.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_files__find : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"find", b"(Ljava/nio/file/Path;ILjava/util/function/BiPredicate;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;ILjava/util/function/BiPredicate<Ljava/nio/file/Path;Ljava/nio/file/attribute/BasicFileAttributes;>;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#find(java.nio.file.Path,%20int,%20java.util.function.BiPredicate,%20java.nio.file.FileVisitOption[])>
pub fn[T0 : IsPath, T2 : @JavaUtilFunction.IsBiPredicate] Files::find(
  start : T0,
  max_depth : Int32,
  matcher : T2,
  options : @JniRuntime.JObjectArray[FileVisitOption],
) -> @JavaUtilStream.Stream[Path]? raise @JniRuntime.JniError {
  let args = m_files__find.borrow_args(4)
  let held0 = start.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, max_depth)
  let held2 = matcher.as_bi_predicate().as_jobject()
  args.set_obj(2, held2)
  let held3 = options.as_jobject()
  args.set_obj(3, held3)
  let value = m_files__find.invoke_static_obj(args)
  m_files__find.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
let m_files__get_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"getAttribute", b"(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/lang/Object;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#getAttribute(java.nio.file.Path,%20java.lang.String,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::get_attribute(
  path : T,
  attribute : String,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let args = m_files__get_attribute.borrow_args(3)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, attribute)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__get_attribute.invoke_static_obj(args)
  args.drop_locals()
  m_files__get_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_files__get_file_attribute_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"getFileAttributeView", b"(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;",
  true,
)

///|
/// signature: <V::Ljava/nio/file/attribute/FileAttributeView;>(Ljava/nio/file/Path;Ljava/lang/Class<TV;>;[Ljava/nio/file/LinkOption;)TV;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#getFileAttributeView(java.nio.file.Path,%20java.lang.Class,%20java.nio.file.LinkOption[])>
pub fn[V : @JniRuntime.JavaObject, T : IsPath] Files::get_file_attribute_view(
  path : T,
  type_ : @JavaLang.Class[V],
  options : @JniRuntime.JObjectArray[LinkOption],
) -> V? {
  let args = m_files__get_file_attribute_view.borrow_args(3)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__get_file_attribute_view.invoke_static_obj(args)
  m_files__get_file_attribute_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_files__get_file_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"getFileStore", b"(Ljava/nio/file/Path;)Ljava/nio/file/FileStore;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#getFileStore(java.nio.file.Path)>
pub fn[T : IsPath] Files::get_file_store(
  path : T,
) -> FileStore? raise @JniRuntime.JniError {
  let value = m_files__get_file_store.invoke_static_obj_obj(
    path.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileStore::from_jobject(obj))
  }
}

///|
let m_files__get_last_modified_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"getLastModifiedTime", b"(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#getLastModifiedTime(java.nio.file.Path,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::get_last_modified_time(
  path : T,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> @JavaNioFileAttribute.FileTime? raise @JniRuntime.JniError {
  let args = m_files__get_last_modified_time.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__get_last_modified_time.invoke_static_obj(args)
  m_files__get_last_modified_time.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNioFileAttribute.FileTime::from_jobject(obj))
  }
}

///|
let m_files__get_owner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"getOwner", b"(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/UserPrincipal;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#getOwner(java.nio.file.Path,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::get_owner(
  path : T,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> @JavaNioFileAttribute.UserPrincipal? raise @JniRuntime.JniError {
  let args = m_files__get_owner.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__get_owner.invoke_static_obj(args)
  m_files__get_owner.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNioFileAttribute.UserPrincipal::from_jobject(obj))
  }
}

///|
let m_files__get_posix_file_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"getPosixFilePermissions", b"(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/util/Set;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/util/Set<Ljava/nio/file/attribute/PosixFilePermission;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#getPosixFilePermissions(java.nio.file.Path,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::get_posix_file_permissions(
  path : T,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> @JavaUtil.Set[@JavaNioFileAttribute.PosixFilePermission]? raise @JniRuntime.JniError {
  let args = m_files__get_posix_file_permissions.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__get_posix_file_permissions.invoke_static_obj(args)
  m_files__get_posix_file_permissions.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_files__is_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"isDirectory", b"(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#isDirectory(java.nio.file.Path,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::is_directory(
  path : T,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> Bool {
  let args = m_files__is_directory.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__is_directory.invoke_static_bool(args)
  m_files__is_directory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_files__is_executable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"isExecutable", b"(Ljava/nio/file/Path;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#isExecutable(java.nio.file.Path)>
pub fn[T : IsPath] Files::is_executable(path : T) -> Bool {
  let value = m_files__is_executable.invoke_static_bool_obj(
    path.as_path().as_jobject(),
  )
  value
}

///|
let m_files__is_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"isHidden", b"(Ljava/nio/file/Path;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#isHidden(java.nio.file.Path)>
pub fn[T : IsPath] Files::is_hidden(
  path : T,
) -> Bool raise @JniRuntime.JniError {
  let value = m_files__is_hidden.invoke_static_bool_obj(
    path.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_files__is_readable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"isReadable", b"(Ljava/nio/file/Path;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#isReadable(java.nio.file.Path)>
pub fn[T : IsPath] Files::is_readable(path : T) -> Bool {
  let value = m_files__is_readable.invoke_static_bool_obj(
    path.as_path().as_jobject(),
  )
  value
}

///|
let m_files__is_regular_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"isRegularFile", b"(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#isRegularFile(java.nio.file.Path,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::is_regular_file(
  path : T,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> Bool {
  let args = m_files__is_regular_file.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__is_regular_file.invoke_static_bool(args)
  m_files__is_regular_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_files__is_same_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"isSameFile", b"(Ljava/nio/file/Path;Ljava/nio/file/Path;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#isSameFile(java.nio.file.Path,%20java.nio.file.Path)>
pub fn[T0 : IsPath, T1 : IsPath] Files::is_same_file(
  path : T0,
  path2 : T1,
) -> Bool raise @JniRuntime.JniError {
  let args = m_files__is_same_file.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = path2.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__is_same_file.invoke_static_bool(args)
  m_files__is_same_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_files__is_symbolic_link : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"isSymbolicLink", b"(Ljava/nio/file/Path;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#isSymbolicLink(java.nio.file.Path)>
pub fn[T : IsPath] Files::is_symbolic_link(path : T) -> Bool {
  let value = m_files__is_symbolic_link.invoke_static_bool_obj(
    path.as_path().as_jobject(),
  )
  value
}

///|
let m_files__is_writable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"isWritable", b"(Ljava/nio/file/Path;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#isWritable(java.nio.file.Path)>
pub fn[T : IsPath] Files::is_writable(path : T) -> Bool {
  let value = m_files__is_writable.invoke_static_bool_obj(
    path.as_path().as_jobject(),
  )
  value
}

///|
let m_files__lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"lines", b"(Ljava/nio/file/Path;)Ljava/util/stream/Stream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;)Ljava/util/stream/Stream<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#lines(java.nio.file.Path)>
pub fn[T : IsPath] Files::lines(
  path : T,
) -> @JavaUtilStream.Stream[@JavaLang.JString]? raise @JniRuntime.JniError {
  let value = m_files__lines.invoke_static_obj_obj(path.as_path().as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
let m_files__lines_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"lines", b"(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/stream/Stream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/stream/Stream<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#lines(java.nio.file.Path,%20java.nio.charset.Charset)>
pub fn[T0 : IsPath, T1 : @JavaNioCharset.IsCharset] Files::lines_charset(
  path : T0,
  cs : T1,
) -> @JavaUtilStream.Stream[@JavaLang.JString]? raise @JniRuntime.JniError {
  let args = m_files__lines_charset.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = cs.as_charset().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__lines_charset.invoke_static_obj(args)
  m_files__lines_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
let m_files__list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"list", b"(Ljava/nio/file/Path;)Ljava/util/stream/Stream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;)Ljava/util/stream/Stream<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#list(java.nio.file.Path)>
pub fn[T : IsPath] Files::list(
  dir : T,
) -> @JavaUtilStream.Stream[Path]? raise @JniRuntime.JniError {
  let value = m_files__list.invoke_static_obj_obj(dir.as_path().as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
let m_files__move_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"move", b"(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#move(java.nio.file.Path,%20java.nio.file.Path,%20java.nio.file.CopyOption[])>
pub fn[T0 : IsPath, T1 : IsPath] Files::move_(
  source : T0,
  target : T1,
  options : @JniRuntime.JObjectArray[CopyOption],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__move_.borrow_args(3)
  let held0 = source.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__move_.invoke_static_obj(args)
  m_files__move_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__new_buffered_reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newBufferedReader", b"(Ljava/nio/file/Path;)Ljava/io/BufferedReader;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newBufferedReader(java.nio.file.Path)>
pub fn[T : IsPath] Files::new_buffered_reader(
  path : T,
) -> @JavaIo.BufferedReader? raise @JniRuntime.JniError {
  let value = m_files__new_buffered_reader.invoke_static_obj_obj(
    path.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.BufferedReader::from_jobject(obj))
  }
}

///|
let m_files__new_buffered_reader_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newBufferedReader", b"(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newBufferedReader(java.nio.file.Path,%20java.nio.charset.Charset)>
pub fn[T0 : IsPath, T1 : @JavaNioCharset.IsCharset] Files::new_buffered_reader_charset(
  path : T0,
  cs : T1,
) -> @JavaIo.BufferedReader? raise @JniRuntime.JniError {
  let args = m_files__new_buffered_reader_charset.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = cs.as_charset().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__new_buffered_reader_charset.invoke_static_obj(args)
  m_files__new_buffered_reader_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.BufferedReader::from_jobject(obj))
  }
}

///|
let m_files__new_buffered_writer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newBufferedWriter", b"(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/BufferedWriter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newBufferedWriter(java.nio.file.Path,%20java.nio.file.OpenOption[])>
pub fn[T : IsPath] Files::new_buffered_writer(
  path : T,
  options : @JniRuntime.JObjectArray[OpenOption],
) -> @JavaIo.BufferedWriter? raise @JniRuntime.JniError {
  let args = m_files__new_buffered_writer.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__new_buffered_writer.invoke_static_obj(args)
  m_files__new_buffered_writer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.BufferedWriter::from_jobject(obj))
  }
}

///|
let m_files__new_buffered_writer_charset_array_open_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newBufferedWriter", b"(Ljava/nio/file/Path;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/io/BufferedWriter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newBufferedWriter(java.nio.file.Path,%20java.nio.charset.Charset,%20java.nio.file.OpenOption[])>
pub fn[T0 : IsPath, T1 : @JavaNioCharset.IsCharset] Files::new_buffered_writer_charset_array_open_option(
  path : T0,
  cs : T1,
  options : @JniRuntime.JObjectArray[OpenOption],
) -> @JavaIo.BufferedWriter? raise @JniRuntime.JniError {
  let args = m_files__new_buffered_writer_charset_array_open_option.borrow_args(
    3,
  )
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = cs.as_charset().as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__new_buffered_writer_charset_array_open_option.invoke_static_obj(
    args,
  )
  m_files__new_buffered_writer_charset_array_open_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.BufferedWriter::from_jobject(obj))
  }
}

///|
let m_files__new_byte_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newByteChannel", b"(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/nio/channels/SeekableByteChannel;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newByteChannel(java.nio.file.Path,%20java.nio.file.OpenOption[])>
pub fn[T : IsPath] Files::new_byte_channel(
  path : T,
  options : @JniRuntime.JObjectArray[OpenOption],
) -> @JavaNioChannels.SeekableByteChannel? raise @JniRuntime.JniError {
  let args = m_files__new_byte_channel.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__new_byte_channel.invoke_static_obj(args)
  m_files__new_byte_channel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.SeekableByteChannel::from_jobject(obj))
  }
}

///|
let m_files__new_byte_channel_set_array_file_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newByteChannel", b"(Ljava/nio/file/Path;Ljava/util/Set;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/channels/SeekableByteChannel;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/util/Set<+Ljava/nio/file/OpenOption;>;[Ljava/nio/file/attribute/FileAttribute<*>;)Ljava/nio/channels/SeekableByteChannel;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newByteChannel(java.nio.file.Path,%20java.util.Set,%20java.nio.file.attribute.FileAttribute[])>
pub fn[T0 : IsPath, T1 : @JavaUtil.IsSet] Files::new_byte_channel_set_array_file_attribute(
  path : T0,
  options : T1,
  attrs : @JniRuntime.JObjectArray[
    @JavaNioFileAttribute.FileAttribute[@JniRuntime.JObject],
  ],
) -> @JavaNioChannels.SeekableByteChannel? raise @JniRuntime.JniError {
  let args = m_files__new_byte_channel_set_array_file_attribute.borrow_args(3)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__new_byte_channel_set_array_file_attribute.invoke_static_obj(
    args,
  )
  m_files__new_byte_channel_set_array_file_attribute.release_args()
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
let m_files__new_directory_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newDirectoryStream", b"(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newDirectoryStream(java.nio.file.Path)>
pub fn[T : IsPath] Files::new_directory_stream(
  dir : T,
) -> DirectoryStream[Path]? raise @JniRuntime.JniError {
  let value = m_files__new_directory_stream.invoke_static_obj_obj(
    dir.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(DirectoryStream::from_jobject(obj))
  }
}

///|
let m_files__new_directory_stream_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newDirectoryStream", b"(Ljava/nio/file/Path;Ljava/nio/file/DirectoryStream$Filter;)Ljava/nio/file/DirectoryStream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/nio/file/DirectoryStream$Filter<-Ljava/nio/file/Path;>;)Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newDirectoryStream(java.nio.file.Path,%20java.nio.file.DirectoryStream.Filter)>
pub fn[T0 : IsPath, T1 : IsDirectoryStream_Filter] Files::new_directory_stream_filter(
  dir : T0,
  filter : T1,
) -> DirectoryStream[Path]? raise @JniRuntime.JniError {
  let args = m_files__new_directory_stream_filter.borrow_args(2)
  let held0 = dir.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = filter.as_directory_stream_filter().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__new_directory_stream_filter.invoke_static_obj(args)
  m_files__new_directory_stream_filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(DirectoryStream::from_jobject(obj))
  }
}

///|
let m_files__new_directory_stream_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newDirectoryStream", b"(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/DirectoryStream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newDirectoryStream(java.nio.file.Path,%20java.lang.String)>
pub fn[T : IsPath] Files::new_directory_stream_string(
  dir : T,
  glob : String,
) -> DirectoryStream[Path]? raise @JniRuntime.JniError {
  let args = m_files__new_directory_stream_string.borrow_args(2)
  let held0 = dir.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, glob)
  let value = m_files__new_directory_stream_string.invoke_static_obj(args)
  args.drop_locals()
  m_files__new_directory_stream_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(DirectoryStream::from_jobject(obj))
  }
}

///|
let m_files__new_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newInputStream", b"(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newInputStream(java.nio.file.Path,%20java.nio.file.OpenOption[])>
pub fn[T : IsPath] Files::new_input_stream(
  path : T,
  options : @JniRuntime.JObjectArray[OpenOption],
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  let args = m_files__new_input_stream.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__new_input_stream.invoke_static_obj(args)
  m_files__new_input_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_files__new_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"newOutputStream", b"(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#newOutputStream(java.nio.file.Path,%20java.nio.file.OpenOption[])>
pub fn[T : IsPath] Files::new_output_stream(
  path : T,
  options : @JniRuntime.JObjectArray[OpenOption],
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  let args = m_files__new_output_stream.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__new_output_stream.invoke_static_obj(args)
  m_files__new_output_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_files__not_exists : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"notExists", b"(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#notExists(java.nio.file.Path,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::not_exists(
  path : T,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> Bool {
  let args = m_files__not_exists.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__not_exists.invoke_static_bool(args)
  m_files__not_exists.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_files__probe_content_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"probeContentType", b"(Ljava/nio/file/Path;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#probeContentType(java.nio.file.Path)>
pub fn[T : IsPath] Files::probe_content_type(
  path : T,
) -> String? raise @JniRuntime.JniError {
  let value = m_files__probe_content_type.invoke_static_string_obj(
    path.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_files__read_all_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"readAllBytes", b"(Ljava/nio/file/Path;)[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#readAllBytes(java.nio.file.Path)>
pub fn[T : IsPath] Files::read_all_bytes(
  path : T,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  let value = m_files__read_all_bytes.invoke_static_obj_obj(
    path.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_files__read_all_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"readAllLines", b"(Ljava/nio/file/Path;)Ljava/util/List;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#readAllLines(java.nio.file.Path)>
pub fn[T : IsPath] Files::read_all_lines(
  path : T,
) -> @JavaUtil.List[@JavaLang.JString]? raise @JniRuntime.JniError {
  let value = m_files__read_all_lines.invoke_static_obj_obj(
    path.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_files__read_all_lines_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"readAllLines", b"(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/List;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#readAllLines(java.nio.file.Path,%20java.nio.charset.Charset)>
pub fn[T0 : IsPath, T1 : @JavaNioCharset.IsCharset] Files::read_all_lines_charset(
  path : T0,
  cs : T1,
) -> @JavaUtil.List[@JavaLang.JString]? raise @JniRuntime.JniError {
  let args = m_files__read_all_lines_charset.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = cs.as_charset().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__read_all_lines_charset.invoke_static_obj(args)
  m_files__read_all_lines_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_files__read_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"readAttributes", b"(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;",
  true,
)

///|
/// signature: <A::Ljava/nio/file/attribute/BasicFileAttributes;>(Ljava/nio/file/Path;Ljava/lang/Class<TA;>;[Ljava/nio/file/LinkOption;)TA;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#readAttributes(java.nio.file.Path,%20java.lang.Class,%20java.nio.file.LinkOption[])>
pub fn[A : @JniRuntime.JavaObject, T : IsPath] Files::read_attributes(
  path : T,
  type_ : @JavaLang.Class[A],
  options : @JniRuntime.JObjectArray[LinkOption],
) -> A? raise @JniRuntime.JniError {
  let args = m_files__read_attributes.borrow_args(3)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__read_attributes.invoke_static_obj(args)
  m_files__read_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
let m_files__read_attributes_string_array_link_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"readAttributes", b"(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/util/Map;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/LinkOption;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#readAttributes(java.nio.file.Path,%20java.lang.String,%20java.nio.file.LinkOption[])>
pub fn[T : IsPath] Files::read_attributes_string_array_link_option(
  path : T,
  attributes : String,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.Object]? raise @JniRuntime.JniError {
  let args = m_files__read_attributes_string_array_link_option.borrow_args(3)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, attributes)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__read_attributes_string_array_link_option.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_files__read_attributes_string_array_link_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_files__read_symbolic_link : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"readSymbolicLink", b"(Ljava/nio/file/Path;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#readSymbolicLink(java.nio.file.Path)>
pub fn[T : IsPath] Files::read_symbolic_link(
  link : T,
) -> Path? raise @JniRuntime.JniError {
  let value = m_files__read_symbolic_link.invoke_static_obj_obj(
    link.as_path().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__set_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"setAttribute", b"(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/Object;[Ljava/nio/file/LinkOption;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#setAttribute(java.nio.file.Path,%20java.lang.String,%20java.lang.Object,%20java.nio.file.LinkOption[])>
pub fn[T0 : IsPath, T2 : @JavaLang.IsObject] Files::set_attribute(
  path : T0,
  attribute : String,
  value : T2,
  options : @JniRuntime.JObjectArray[LinkOption],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__set_attribute.borrow_args(4)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, attribute)
  let held2 = value.as_object().as_jobject()
  args.set_obj(2, held2)
  let held3 = options.as_jobject()
  args.set_obj(3, held3)
  let value = m_files__set_attribute.invoke_static_obj(args)
  args.drop_locals()
  m_files__set_attribute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__set_last_modified_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"setLastModifiedTime", b"(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#setLastModifiedTime(java.nio.file.Path,%20java.nio.file.attribute.FileTime)>
pub fn[T0 : IsPath, T1 : @JavaNioFileAttribute.IsFileTime] Files::set_last_modified_time(
  path : T0,
  time : T1,
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__set_last_modified_time.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = time.as_file_time().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__set_last_modified_time.invoke_static_obj(args)
  m_files__set_last_modified_time.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__set_owner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"setOwner", b"(Ljava/nio/file/Path;Ljava/nio/file/attribute/UserPrincipal;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#setOwner(java.nio.file.Path,%20java.nio.file.attribute.UserPrincipal)>
pub fn[T0 : IsPath, T1 : @JavaNioFileAttribute.IsUserPrincipal] Files::set_owner(
  path : T0,
  owner : T1,
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__set_owner.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = owner.as_user_principal().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__set_owner.invoke_static_obj(args)
  m_files__set_owner.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__set_posix_file_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"setPosixFilePermissions", b"(Ljava/nio/file/Path;Ljava/util/Set;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/util/Set<Ljava/nio/file/attribute/PosixFilePermission;>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#setPosixFilePermissions(java.nio.file.Path,%20java.util.Set)>
pub fn[T0 : IsPath, T1 : @JavaUtil.IsSet] Files::set_posix_file_permissions(
  path : T0,
  perms : T1,
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__set_posix_file_permissions.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = perms.as_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__set_posix_file_permissions.invoke_static_obj(args)
  m_files__set_posix_file_permissions.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"size", b"(Ljava/nio/file/Path;)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#size(java.nio.file.Path)>
pub fn[T : IsPath] Files::size(path : T) -> Int64 raise @JniRuntime.JniError {
  let args = m_files__size.borrow_args(1)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let value = m_files__size.invoke_static_i64(args)
  m_files__size.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_files__walk : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"walk", b"(Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#walk(java.nio.file.Path,%20java.nio.file.FileVisitOption[])>
pub fn[T : IsPath] Files::walk(
  start : T,
  options : @JniRuntime.JObjectArray[FileVisitOption],
) -> @JavaUtilStream.Stream[Path]? raise @JniRuntime.JniError {
  let args = m_files__walk.borrow_args(2)
  let held0 = start.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let value = m_files__walk.invoke_static_obj(args)
  m_files__walk.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
let m_files__walk_file_tree : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"walkFileTree", b"(Ljava/nio/file/Path;Ljava/nio/file/FileVisitor;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/nio/file/FileVisitor<-Ljava/nio/file/Path;>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#walkFileTree(java.nio.file.Path,%20java.nio.file.FileVisitor)>
pub fn[T0 : IsPath, T1 : IsFileVisitor] Files::walk_file_tree(
  start : T0,
  visitor : T1,
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__walk_file_tree.borrow_args(2)
  let held0 = start.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = visitor.as_file_visitor().as_jobject()
  args.set_obj(1, held1)
  let value = m_files__walk_file_tree.invoke_static_obj(args)
  m_files__walk_file_tree.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__walk_file_tree_set_int_file_visitor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"walkFileTree", b"(Ljava/nio/file/Path;Ljava/util/Set;ILjava/nio/file/FileVisitor;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/util/Set<Ljava/nio/file/FileVisitOption;>;ILjava/nio/file/FileVisitor<-Ljava/nio/file/Path;>;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#walkFileTree(java.nio.file.Path,%20java.util.Set,%20int,%20java.nio.file.FileVisitor)>
pub fn[T0 : IsPath, T1 : @JavaUtil.IsSet, T3 : IsFileVisitor] Files::walk_file_tree_set_int_file_visitor(
  start : T0,
  options : T1,
  max_depth : Int32,
  visitor : T3,
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__walk_file_tree_set_int_file_visitor.borrow_args(4)
  let held0 = start.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = options.as_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, max_depth)
  let held3 = visitor.as_file_visitor().as_jobject()
  args.set_obj(3, held3)
  let value = m_files__walk_file_tree_set_int_file_visitor.invoke_static_obj(
    args,
  )
  m_files__walk_file_tree_set_int_file_visitor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__walk_int_array_file_visit_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"walk", b"(Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;I[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#walk(java.nio.file.Path,%20int,%20java.nio.file.FileVisitOption[])>
pub fn[T : IsPath] Files::walk_int_array_file_visit_option(
  start : T,
  max_depth : Int32,
  options : @JniRuntime.JObjectArray[FileVisitOption],
) -> @JavaUtilStream.Stream[Path]? raise @JniRuntime.JniError {
  let args = m_files__walk_int_array_file_visit_option.borrow_args(3)
  let held0 = start.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, max_depth)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__walk_int_array_file_visit_option.invoke_static_obj(args)
  m_files__walk_int_array_file_visit_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
let m_files__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"write", b"(Ljava/nio/file/Path;Ljava/lang/Iterable;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/lang/Iterable<+Ljava/lang/CharSequence;>;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#write(java.nio.file.Path,%20java.lang.Iterable,%20java.nio.file.OpenOption[])>
pub fn[T0 : IsPath, T1 : @JavaLang.IsIterable] Files::write(
  path : T0,
  lines : T1,
  options : @JniRuntime.JObjectArray[OpenOption],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__write.borrow_args(3)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = lines.as_iterable().as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__write.invoke_static_obj(args)
  m_files__write.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__write_array_byte_array_open_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"write", b"(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#write(java.nio.file.Path,%20byte[],%20java.nio.file.OpenOption[])>
pub fn[T : IsPath] Files::write_array_byte_array_open_option(
  path : T,
  bytes : @JniRuntime.JByteArray,
  options : @JniRuntime.JObjectArray[OpenOption],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__write_array_byte_array_open_option.borrow_args(3)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = bytes.as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_jobject()
  args.set_obj(2, held2)
  let value = m_files__write_array_byte_array_open_option.invoke_static_obj(
    args,
  )
  m_files__write_array_byte_array_open_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
let m_files__write_charset_array_open_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/Files", b"write", b"(Ljava/nio/file/Path;Ljava/lang/Iterable;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;",
  true,
)

///|
/// signature: (Ljava/nio/file/Path;Ljava/lang/Iterable<+Ljava/lang/CharSequence;>;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
/// Docs: <https://developer.android.com/reference/java/nio/file/Files#write(java.nio.file.Path,%20java.lang.Iterable,%20java.nio.charset.Charset,%20java.nio.file.OpenOption[])>
pub fn[T0 : IsPath, T1 : @JavaLang.IsIterable, T2 : @JavaNioCharset.IsCharset] Files::write_charset_array_open_option(
  path : T0,
  lines : T1,
  cs : T2,
  options : @JniRuntime.JObjectArray[OpenOption],
) -> Path? raise @JniRuntime.JniError {
  let args = m_files__write_charset_array_open_option.borrow_args(4)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = lines.as_iterable().as_jobject()
  args.set_obj(1, held1)
  let held2 = cs.as_charset().as_jobject()
  args.set_obj(2, held2)
  let held3 = options.as_jobject()
  args.set_obj(3, held3)
  let value = m_files__write_charset_array_open_option.invoke_static_obj(args)
  m_files__write_charset_array_open_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Path::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Files::cast(obj : T) -> Files? {
  @JniRuntime.cast(obj.as_jobject())
}
