///|
/// java: java.util.jar.JarEntry
/// shell: name only
pub struct JarEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JarEntry with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JarEntry with fn from_jobject(obj) {
  JarEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for JarEntry with fn static_class_name() {
  Some(b"java/util/jar/JarEntry")
}

///|
pub impl Eq for JarEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JarEntry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JarEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JarEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JarEntry with Eq::{equal, not_equal}

///|
pub extend JarEntry with Hash::{hash_combine, hash}

///|
pub extend JarEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for JarEntry with fn to_repr(self) {
  @debug.Repr::opaque_("JarEntry", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JarEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsJarEntry {
  fn as_jar_entry(Self) -> JarEntry
}

///|
pub impl IsJarEntry for JarEntry with fn as_jar_entry(self) {
  self
}

///|
pub extend JarEntry with IsJarEntry::{as_jar_entry}
