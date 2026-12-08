///|
/// Docs: <https://developer.android.com/reference/java/io/FileFilter>
/// java: java.io.FileFilter
pub struct FileFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileFilter with fn from_jobject(obj) {
  FileFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileFilter with fn static_class_name() {
  Some(b"java/io/FileFilter")
}

///|
pub impl Eq for FileFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileFilter with Eq::{equal, not_equal}

///|
pub extend FileFilter with Hash::{hash_combine, hash}

///|
pub extend FileFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for FileFilter with fn to_repr(self) {
  @debug.Repr::opaque_("FileFilter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileFilter {
  fn as_file_filter(Self) -> FileFilter
}

///|
pub impl IsFileFilter for FileFilter with fn as_file_filter(self) {
  self
}

///|
pub extend FileFilter with IsFileFilter::{as_file_filter}

///|
pub impl @JavaLang.IsObject for FileFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileFilter with @JavaLang.IsObject::{as_object}

///|
let m_file_filter__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FileFilter", b"accept", b"(Ljava/io/File;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FileFilter#accept(java.io.File)>
pub fn[T : IsFile] FileFilter::accept(self : FileFilter, arg0 : T) -> Bool {
  let value = m_file_filter__accept.invoke_bool_obj(
    self.0,
    arg0.as_file().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FileFilter::cast(obj : T) -> FileFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.io.FileFilter.accept`.
pub fn FileFilter::implement(
  accept : (File?) -> Bool raise?,
) -> FileFilter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/io/FileFilter"], (
    __sig,
    __args,
  ) => {
    if __sig == "accept(Ljava/io/File;)Z" && __args.length() >= 1 {
      let __a0 : File? = match __args[0] {
        None => None
        Some(obj) => Some(File::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(accept(__a0)))
    } else {
      None
    }
  })
  FileFilter::from_jobject(__proxy)
}
