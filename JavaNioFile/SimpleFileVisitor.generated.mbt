///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;Ljava/nio/file/FileVisitor<TT;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/SimpleFileVisitor>
/// java: java.nio.file.SimpleFileVisitor
pub struct SimpleFileVisitor[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for SimpleFileVisitor[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for SimpleFileVisitor[T] with fn from_jobject(
  obj,
) {
  SimpleFileVisitor(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for SimpleFileVisitor[T] with fn static_class_name() {
  Some(b"java/nio/file/SimpleFileVisitor")
}

///|
pub impl[T] Eq for SimpleFileVisitor[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for SimpleFileVisitor[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for SimpleFileVisitor[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleFileVisitor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleFileVisitor with Eq::{equal, not_equal}

///|
pub extend SimpleFileVisitor with Hash::{hash_combine, hash}

///|
pub extend SimpleFileVisitor with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for SimpleFileVisitor[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleFileVisitor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleFileVisitor with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleFileVisitor {
  fn as_simple_file_visitor(Self) -> SimpleFileVisitor[@JniRuntime.JObject]
}

///|
pub impl[T] IsSimpleFileVisitor for SimpleFileVisitor[T] with fn as_simple_file_visitor(
  self,
) {
  SimpleFileVisitor::from_jobject(self.0)
}

///|
pub extend SimpleFileVisitor with IsSimpleFileVisitor::{as_simple_file_visitor}

///|
pub impl[T] @JavaLang.IsObject for SimpleFileVisitor[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleFileVisitor with @JavaLang.IsObject::{as_object}

///|
pub impl[T] IsFileVisitor for SimpleFileVisitor[T] with fn as_file_visitor(self) {
  FileVisitor::from_jobject(self.0)
}

///|
pub extend SimpleFileVisitor with IsFileVisitor::{as_file_visitor}

///|
let m_simple_file_visitor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SimpleFileVisitor", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/SimpleFileVisitor#SimpleFileVisitor()>
pub fn[T] SimpleFileVisitor::new() -> SimpleFileVisitor[T] {
  let made = m_simple_file_visitor__new.invoke_new_0()
  match made {
    Some(obj) => SimpleFileVisitor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleFileVisitor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_file_visitor__post_visit_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SimpleFileVisitor", b"postVisitDirectory", b"(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;",
  false,
)

///|
/// signature: (TT;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/SimpleFileVisitor#postVisitDirectory(java.lang.Object,%20java.io.IOException)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaIo.IsIOException] SimpleFileVisitor::post_visit_directory(
  self : SimpleFileVisitor[T],
  dir : T,
  exc : W,
) -> FileVisitResult? raise @JniRuntime.JniError {
  let value = m_simple_file_visitor__post_visit_directory.invoke_obj_obj_obj(
    self.0,
    dir.as_jobject(),
    exc.as_io_exception().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
let m_simple_file_visitor__pre_visit_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SimpleFileVisitor", b"preVisitDirectory", b"(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;",
  false,
)

///|
/// signature: (TT;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/SimpleFileVisitor#preVisitDirectory(java.lang.Object,%20java.nio.file.attribute.BasicFileAttributes)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @JavaNioFileAttribute.IsBasicFileAttributes,
] SimpleFileVisitor::pre_visit_directory(
  self : SimpleFileVisitor[T],
  dir : T,
  attrs : W,
) -> FileVisitResult? raise @JniRuntime.JniError {
  let value = m_simple_file_visitor__pre_visit_directory.invoke_obj_obj_obj(
    self.0,
    dir.as_jobject(),
    attrs.as_basic_file_attributes().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
let m_simple_file_visitor__visit_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SimpleFileVisitor", b"visitFile", b"(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;",
  false,
)

///|
/// signature: (TT;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/SimpleFileVisitor#visitFile(java.lang.Object,%20java.nio.file.attribute.BasicFileAttributes)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @JavaNioFileAttribute.IsBasicFileAttributes,
] SimpleFileVisitor::visit_file(
  self : SimpleFileVisitor[T],
  file : T,
  attrs : W,
) -> FileVisitResult? raise @JniRuntime.JniError {
  let value = m_simple_file_visitor__visit_file.invoke_obj_obj_obj(
    self.0,
    file.as_jobject(),
    attrs.as_basic_file_attributes().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
let m_simple_file_visitor__visit_file_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/SimpleFileVisitor", b"visitFileFailed", b"(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;",
  false,
)

///|
/// signature: (TT;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/SimpleFileVisitor#visitFileFailed(java.lang.Object,%20java.io.IOException)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaIo.IsIOException] SimpleFileVisitor::visit_file_failed(
  self : SimpleFileVisitor[T],
  file : T,
  exc : W,
) -> FileVisitResult? raise @JniRuntime.JniError {
  let value = m_simple_file_visitor__visit_file_failed.invoke_obj_obj_obj(
    self.0,
    file.as_jobject(),
    exc.as_io_exception().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] SimpleFileVisitor::cast(
  obj : W,
) -> SimpleFileVisitor[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
