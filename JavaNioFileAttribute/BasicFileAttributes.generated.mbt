///|
/// java: java.nio.file.attribute.BasicFileAttributes
/// shell: name only
pub struct BasicFileAttributes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BasicFileAttributes with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BasicFileAttributes with fn from_jobject(
  obj,
) {
  BasicFileAttributes(obj)
}

///|
pub impl @JniRuntime.JavaObject for BasicFileAttributes with fn static_class_name() {
  Some(b"java/nio/file/attribute/BasicFileAttributes")
}

///|
pub impl Eq for BasicFileAttributes with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BasicFileAttributes with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BasicFileAttributes with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BasicFileAttributes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BasicFileAttributes with Eq::{equal, not_equal}

///|
pub extend BasicFileAttributes with Hash::{hash_combine, hash}

///|
pub extend BasicFileAttributes with Show::{output, to_string}

///|
pub impl @debug.Debug for BasicFileAttributes with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BasicFileAttributes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BasicFileAttributes with @debug.Debug::{to_repr}

///|
pub(open) trait IsBasicFileAttributes {
  fn as_basic_file_attributes(Self) -> BasicFileAttributes
}

///|
pub impl IsBasicFileAttributes for BasicFileAttributes with fn as_basic_file_attributes(
  self,
) {
  self
}

///|
pub extend BasicFileAttributes with IsBasicFileAttributes::{
  as_basic_file_attributes,
}
