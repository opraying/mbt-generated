/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor>
/// java: java.nio.file.FileVisitor
pub struct FileVisitor[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for FileVisitor[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for FileVisitor[T] with from_jobject(obj) {
  FileVisitor(obj)
}

pub impl[T] @JniRuntime.JavaObject for FileVisitor[T] with static_class_name() {
  Some(b"java/nio/file/FileVisitor")
}

pub impl[T] Eq for FileVisitor[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for FileVisitor[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for FileVisitor[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FileVisitor with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FileVisitor with Eq::{equal, not_equal}

pub extend FileVisitor with Hash::{hash_combine, hash}

pub extend FileVisitor with Show::{output, to_string}

pub impl[T] @debug.Debug for FileVisitor[T] with to_repr(self) {
  @debug.Repr::opaque_("FileVisitor", @debug.Repr::literal(self.0.to_string()))
}

pub extend FileVisitor with @debug.Debug::{to_repr}

pub(open) trait IsFileVisitor {
  as_file_visitor(Self) -> FileVisitor[@JniRuntime.JObject]
}

pub impl[T] IsFileVisitor for FileVisitor[T] with as_file_visitor(self) {
  FileVisitor::from_jobject(self.0)
}

pub extend FileVisitor with IsFileVisitor::{as_file_visitor}

pub impl[T] @JavaLang.IsObject for FileVisitor[T] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend FileVisitor with @JavaLang.IsObject::{as_object}

let m_file_visitor__post_visit_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/nio/file/FileVisitor", b"postVisitDirectory", b"(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;", false)
/// signature: (TT;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor#postVisitDirectory(java.lang.Object,%20java.io.IOException)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaIo.IsIOException] FileVisitor::post_visit_directory(self : FileVisitor[T], arg0 : T, arg1 : W) -> FileVisitResult? raise @JniRuntime.JniError {
  let args = m_file_visitor__post_visit_directory.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_io_exception().as_jobject()
  args.set_obj(1, held1)
  let value = m_file_visitor__post_visit_directory.invoke_obj(self.0, args)
  m_file_visitor__post_visit_directory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

let m_file_visitor__pre_visit_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/nio/file/FileVisitor", b"preVisitDirectory", b"(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;", false)
/// signature: (TT;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor#preVisitDirectory(java.lang.Object,%20java.nio.file.attribute.BasicFileAttributes)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaNioFileAttribute.IsBasicFileAttributes] FileVisitor::pre_visit_directory(self : FileVisitor[T], arg0 : T, arg1 : W) -> FileVisitResult? raise @JniRuntime.JniError {
  let args = m_file_visitor__pre_visit_directory.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_basic_file_attributes().as_jobject()
  args.set_obj(1, held1)
  let value = m_file_visitor__pre_visit_directory.invoke_obj(self.0, args)
  m_file_visitor__pre_visit_directory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

let m_file_visitor__visit_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/nio/file/FileVisitor", b"visitFile", b"(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;", false)
/// signature: (TT;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor#visitFile(java.lang.Object,%20java.nio.file.attribute.BasicFileAttributes)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaNioFileAttribute.IsBasicFileAttributes] FileVisitor::visit_file(self : FileVisitor[T], arg0 : T, arg1 : W) -> FileVisitResult? raise @JniRuntime.JniError {
  let args = m_file_visitor__visit_file.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_basic_file_attributes().as_jobject()
  args.set_obj(1, held1)
  let value = m_file_visitor__visit_file.invoke_obj(self.0, args)
  m_file_visitor__visit_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

let m_file_visitor__visit_file_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/nio/file/FileVisitor", b"visitFileFailed", b"(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;", false)
/// signature: (TT;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor#visitFileFailed(java.lang.Object,%20java.io.IOException)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaIo.IsIOException] FileVisitor::visit_file_failed(self : FileVisitor[T], arg0 : T, arg1 : W) -> FileVisitResult? raise @JniRuntime.JniError {
  let args = m_file_visitor__visit_file_failed.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_io_exception().as_jobject()
  args.set_obj(1, held1)
  let value = m_file_visitor__visit_file_failed.invoke_obj(self.0, args)
  m_file_visitor__visit_file_failed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

pub fn[W : @JniRuntime.JavaObject, T] FileVisitor::cast(obj : W) -> FileVisitor[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

