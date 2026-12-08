///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor>
/// java: java.nio.file.FileVisitor
pub struct FileVisitor[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for FileVisitor[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for FileVisitor[T] with fn from_jobject(obj) {
  FileVisitor(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for FileVisitor[T] with fn static_class_name() {
  Some(b"java/nio/file/FileVisitor")
}

///|
pub impl[T] Eq for FileVisitor[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for FileVisitor[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for FileVisitor[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileVisitor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileVisitor with Eq::{equal, not_equal}

///|
pub extend FileVisitor with Hash::{hash_combine, hash}

///|
pub extend FileVisitor with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for FileVisitor[T] with fn to_repr(self) {
  @debug.Repr::opaque_("FileVisitor", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileVisitor with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileVisitor {
  fn as_file_visitor(Self) -> FileVisitor[@JniRuntime.JObject]
}

///|
pub impl[T] IsFileVisitor for FileVisitor[T] with fn as_file_visitor(self) {
  FileVisitor::from_jobject(self.0)
}

///|
pub extend FileVisitor with IsFileVisitor::{as_file_visitor}

///|
pub impl[T] @JavaLang.IsObject for FileVisitor[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileVisitor with @JavaLang.IsObject::{as_object}

///|
let m_file_visitor__post_visit_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileVisitor", b"postVisitDirectory", b"(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;",
  false,
)

///|
/// signature: (TT;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor#postVisitDirectory(java.lang.Object,%20java.io.IOException)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaIo.IsIOException] FileVisitor::post_visit_directory(
  self : FileVisitor[T],
  arg0 : T,
  arg1 : W,
) -> FileVisitResult? raise @JniRuntime.JniError {
  let value = m_file_visitor__post_visit_directory.invoke_obj_obj_obj(
    self.0,
    arg0.as_jobject(),
    arg1.as_io_exception().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
let m_file_visitor__pre_visit_directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileVisitor", b"preVisitDirectory", b"(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;",
  false,
)

///|
/// signature: (TT;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor#preVisitDirectory(java.lang.Object,%20java.nio.file.attribute.BasicFileAttributes)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @JavaNioFileAttribute.IsBasicFileAttributes,
] FileVisitor::pre_visit_directory(
  self : FileVisitor[T],
  arg0 : T,
  arg1 : W,
) -> FileVisitResult? raise @JniRuntime.JniError {
  let value = m_file_visitor__pre_visit_directory.invoke_obj_obj_obj(
    self.0,
    arg0.as_jobject(),
    arg1.as_basic_file_attributes().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
let m_file_visitor__visit_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileVisitor", b"visitFile", b"(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;",
  false,
)

///|
/// signature: (TT;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor#visitFile(java.lang.Object,%20java.nio.file.attribute.BasicFileAttributes)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : @JavaNioFileAttribute.IsBasicFileAttributes,
] FileVisitor::visit_file(
  self : FileVisitor[T],
  arg0 : T,
  arg1 : W,
) -> FileVisitResult? raise @JniRuntime.JniError {
  let value = m_file_visitor__visit_file.invoke_obj_obj_obj(
    self.0,
    arg0.as_jobject(),
    arg1.as_basic_file_attributes().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
let m_file_visitor__visit_file_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileVisitor", b"visitFileFailed", b"(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;",
  false,
)

///|
/// signature: (TT;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
/// Docs: <https://developer.android.com/reference/java/nio/file/FileVisitor#visitFileFailed(java.lang.Object,%20java.io.IOException)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaIo.IsIOException] FileVisitor::visit_file_failed(
  self : FileVisitor[T],
  arg0 : T,
  arg1 : W,
) -> FileVisitResult? raise @JniRuntime.JniError {
  let value = m_file_visitor__visit_file_failed.invoke_obj_obj_obj(
    self.0,
    arg0.as_jobject(),
    arg1.as_io_exception().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileVisitResult::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] FileVisitor::cast(
  obj : W,
) -> FileVisitor[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.nio.file.FileVisitor`.
pub fn[T : @JniRuntime.JavaObject] FileVisitor::implement(
  pre_visit_directory? : (T?, @JavaNioFileAttribute.BasicFileAttributes?) -> FileVisitResult? raise?,
  visit_file? : (T?, @JavaNioFileAttribute.BasicFileAttributes?) -> FileVisitResult? raise?,
  visit_file_failed? : (T?, @JavaIo.IOException?) -> FileVisitResult? raise?,
  post_visit_directory? : (T?, @JavaIo.IOException?) -> FileVisitResult? raise?,
) -> FileVisitor[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/nio/file/FileVisitor"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "preVisitDirectory(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;" &&
      __args.length() >= 2 {
      match pre_visit_directory {
        None => None
        Some(__cb) => {
          let __a0 : T? = match __args[0] {
            None => None
            Some(obj) => Some(T::from_jobject(obj))
          }
          let __a1 : @JavaNioFileAttribute.BasicFileAttributes? = match
            __args[1] {
            None => None
            Some(obj) =>
              Some(@JavaNioFileAttribute.BasicFileAttributes::from_jobject(obj))
          }
          match __cb(__a0, __a1) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig ==
      "visitFile(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;" &&
      __args.length() >= 2 {
      match visit_file {
        None => None
        Some(__cb) => {
          let __a0 : T? = match __args[0] {
            None => None
            Some(obj) => Some(T::from_jobject(obj))
          }
          let __a1 : @JavaNioFileAttribute.BasicFileAttributes? = match
            __args[1] {
            None => None
            Some(obj) =>
              Some(@JavaNioFileAttribute.BasicFileAttributes::from_jobject(obj))
          }
          match __cb(__a0, __a1) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig ==
      "visitFileFailed(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;" &&
      __args.length() >= 2 {
      match visit_file_failed {
        None => None
        Some(__cb) => {
          let __a0 : T? = match __args[0] {
            None => None
            Some(obj) => Some(T::from_jobject(obj))
          }
          let __a1 : @JavaIo.IOException? = match __args[1] {
            None => None
            Some(obj) => Some(@JavaIo.IOException::from_jobject(obj))
          }
          match __cb(__a0, __a1) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig ==
      "postVisitDirectory(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;" &&
      __args.length() >= 2 {
      match post_visit_directory {
        None => None
        Some(__cb) => {
          let __a0 : T? = match __args[0] {
            None => None
            Some(obj) => Some(T::from_jobject(obj))
          }
          let __a1 : @JavaIo.IOException? = match __args[1] {
            None => None
            Some(obj) => Some(@JavaIo.IOException::from_jobject(obj))
          }
          match __cb(__a0, __a1) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else {
      None
    }
  })
  FileVisitor::from_jobject(__proxy)
}
