///|
/// java: java.util.jar.JarFile
/// shell: name only
pub struct JarFile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JarFile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JarFile with fn from_jobject(obj) {
  JarFile(obj)
}

///|
pub impl @JniRuntime.JavaObject for JarFile with fn static_class_name() {
  Some(b"java/util/jar/JarFile")
}

///|
pub impl Eq for JarFile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JarFile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JarFile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JarFile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JarFile with Eq::{equal, not_equal}

///|
pub extend JarFile with Hash::{hash_combine, hash}

///|
pub extend JarFile with Show::{output, to_string}

///|
pub impl @debug.Debug for JarFile with fn to_repr(self) {
  @debug.Repr::opaque_("JarFile", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JarFile with @debug.Debug::{to_repr}

///|
pub(open) trait IsJarFile {
  fn as_jar_file(Self) -> JarFile
}

///|
pub impl IsJarFile for JarFile with fn as_jar_file(self) {
  self
}

///|
pub extend JarFile with IsJarFile::{as_jar_file}
