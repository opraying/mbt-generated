///|
/// java: java.nio.file.spi.FileSystemProvider
/// shell: name only
pub struct FileSystemProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileSystemProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileSystemProvider with fn from_jobject(obj) {
  FileSystemProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileSystemProvider with fn static_class_name() {
  Some(b"java/nio/file/spi/FileSystemProvider")
}

///|
pub impl Eq for FileSystemProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileSystemProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileSystemProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileSystemProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileSystemProvider with Eq::{equal, not_equal}

///|
pub extend FileSystemProvider with Hash::{hash_combine, hash}

///|
pub extend FileSystemProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for FileSystemProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileSystemProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileSystemProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileSystemProvider {
  fn as_file_system_provider(Self) -> FileSystemProvider
}

///|
pub impl IsFileSystemProvider for FileSystemProvider with fn as_file_system_provider(
  self,
) {
  self
}

///|
pub extend FileSystemProvider with IsFileSystemProvider::{
  as_file_system_provider,
}
