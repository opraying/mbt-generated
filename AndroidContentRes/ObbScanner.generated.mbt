///|
/// Class to scan Opaque Binary Blob (OBB) files.
/// Docs: <https://developer.android.com/reference/android/content/res/ObbScanner>
/// java: android.content.res.ObbScanner
pub struct ObbScanner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObbScanner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObbScanner with fn from_jobject(obj) {
  ObbScanner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObbScanner with fn static_class_name() {
  Some(b"android/content/res/ObbScanner")
}

///|
pub impl Eq for ObbScanner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObbScanner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObbScanner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObbScanner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObbScanner with Eq::{equal, not_equal}

///|
pub extend ObbScanner with Hash::{hash_combine, hash}

///|
pub extend ObbScanner with Show::{output, to_string}

///|
pub impl @debug.Debug for ObbScanner with fn to_repr(self) {
  @debug.Repr::opaque_("ObbScanner", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ObbScanner with @debug.Debug::{to_repr}

///|
pub(open) trait IsObbScanner {
  fn as_obb_scanner(Self) -> ObbScanner
}

///|
pub impl IsObbScanner for ObbScanner with fn as_obb_scanner(self) {
  self
}

///|
pub extend ObbScanner with IsObbScanner::{as_obb_scanner}

///|
pub impl @JavaLang.IsObject for ObbScanner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObbScanner with @JavaLang.IsObject::{as_object}

///|
let m_obb_scanner__get_obb_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ObbScanner", b"getObbInfo", b"(Ljava/lang/String;)Landroid/content/res/ObbInfo;",
  true,
)

///|
/// Scan a file for OBB information.
/// Docs: <https://developer.android.com/reference/android/content/res/ObbScanner#getObbInfo(java.lang.String)>
pub fn ObbScanner::get_obb_info(
  file_path : String,
) -> ObbInfo? raise @JniRuntime.JniError {
  let args = m_obb_scanner__get_obb_info.borrow_args(1)
  args.set_string(0, file_path)
  let value = m_obb_scanner__get_obb_info.invoke_static_obj(args)
  args.drop_locals()
  m_obb_scanner__get_obb_info.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ObbInfo::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ObbScanner::cast(obj : T) -> ObbScanner? {
  @JniRuntime.cast(obj.as_jobject())
}
