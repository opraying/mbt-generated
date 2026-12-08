///|
/// java: java.nio.file.attribute.FileTime
/// shell: name only
pub struct FileTime(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileTime with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileTime with fn from_jobject(obj) {
  FileTime(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileTime with fn static_class_name() {
  Some(b"java/nio/file/attribute/FileTime")
}

///|
pub impl Eq for FileTime with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileTime with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileTime with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileTime with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileTime with Eq::{equal, not_equal}

///|
pub extend FileTime with Hash::{hash_combine, hash}

///|
pub extend FileTime with Show::{output, to_string}

///|
pub impl @debug.Debug for FileTime with fn to_repr(self) {
  @debug.Repr::opaque_("FileTime", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileTime with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileTime {
  fn as_file_time(Self) -> FileTime
}

///|
pub impl IsFileTime for FileTime with fn as_file_time(self) {
  self
}

///|
pub extend FileTime with IsFileTime::{as_file_time}
