///|
/// Docs: <https://developer.android.com/reference/android/Manifest>
/// java: android.Manifest
pub struct Manifest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Manifest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Manifest with fn from_jobject(obj) {
  Manifest(obj)
}

///|
pub impl @JniRuntime.JavaObject for Manifest with fn static_class_name() {
  Some(b"android/Manifest")
}

///|
pub impl Eq for Manifest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Manifest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Manifest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Manifest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Manifest with Eq::{equal, not_equal}

///|
pub extend Manifest with Hash::{hash_combine, hash}

///|
pub extend Manifest with Show::{output, to_string}

///|
pub impl @debug.Debug for Manifest with fn to_repr(self) {
  @debug.Repr::opaque_("Manifest", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Manifest with @debug.Debug::{to_repr}

///|
pub(open) trait IsManifest {
  fn as_manifest(Self) -> Manifest
}

///|
pub impl IsManifest for Manifest with fn as_manifest(self) {
  self
}

///|
pub extend Manifest with IsManifest::{as_manifest}

///|
pub impl @JavaLang.IsObject for Manifest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Manifest with @JavaLang.IsObject::{as_object}

///|
let m_manifest__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/Manifest", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/Manifest#Manifest()>
pub fn Manifest::new() -> Manifest {
  let made = m_manifest__new.invoke_new_0()
  match made {
    Some(obj) => Manifest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Manifest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Manifest::cast(obj : T) -> Manifest? {
  @JniRuntime.cast(obj.as_jobject())
}
