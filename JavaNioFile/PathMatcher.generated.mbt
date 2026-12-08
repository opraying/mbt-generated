///|
/// Docs: <https://developer.android.com/reference/java/nio/file/PathMatcher>
/// java: java.nio.file.PathMatcher
pub struct PathMatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathMatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathMatcher with fn from_jobject(obj) {
  PathMatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathMatcher with fn static_class_name() {
  Some(b"java/nio/file/PathMatcher")
}

///|
pub impl Eq for PathMatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathMatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathMatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathMatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathMatcher with Eq::{equal, not_equal}

///|
pub extend PathMatcher with Hash::{hash_combine, hash}

///|
pub extend PathMatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for PathMatcher with fn to_repr(self) {
  @debug.Repr::opaque_("PathMatcher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PathMatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathMatcher {
  fn as_path_matcher(Self) -> PathMatcher
}

///|
pub impl IsPathMatcher for PathMatcher with fn as_path_matcher(self) {
  self
}

///|
pub extend PathMatcher with IsPathMatcher::{as_path_matcher}

///|
pub impl @JavaLang.IsObject for PathMatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathMatcher with @JavaLang.IsObject::{as_object}

///|
let m_path_matcher__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/PathMatcher", b"matches", b"(Ljava/nio/file/Path;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/PathMatcher#matches(java.nio.file.Path)>
pub fn[T : IsPath] PathMatcher::matches(self : PathMatcher, arg0 : T) -> Bool {
  let value = m_path_matcher__matches.invoke_bool_obj(
    self.0,
    arg0.as_path().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PathMatcher::cast(obj : T) -> PathMatcher? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.nio.file.PathMatcher.matches`.
pub fn PathMatcher::implement(
  matches : (Path?) -> Bool raise?,
) -> PathMatcher raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/nio/file/PathMatcher"], (
    __sig,
    __args,
  ) => {
    if __sig == "matches(Ljava/nio/file/Path;)Z" && __args.length() >= 1 {
      let __a0 : Path? = match __args[0] {
        None => None
        Some(obj) => Some(Path::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(matches(__a0)))
    } else {
      None
    }
  })
  PathMatcher::from_jobject(__proxy)
}
