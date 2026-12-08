///|
/// Build information for a particular device partition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.Partition>
/// java: android.os.Build$Partition
pub struct Build_Partition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Build_Partition with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Build_Partition with fn from_jobject(obj) {
  Build_Partition(obj)
}

///|
pub impl @JniRuntime.JavaObject for Build_Partition with fn static_class_name() {
  Some(b"android/os/Build$Partition")
}

///|
pub impl Eq for Build_Partition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Build_Partition with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Build_Partition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Build_Partition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Build_Partition with Eq::{equal, not_equal}

///|
pub extend Build_Partition with Hash::{hash_combine, hash}

///|
pub extend Build_Partition with Show::{output, to_string}

///|
pub impl @debug.Debug for Build_Partition with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Build_Partition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Build_Partition with @debug.Debug::{to_repr}

///|
pub(open) trait IsBuild_Partition {
  fn as_build_partition(Self) -> Build_Partition
}

///|
pub impl IsBuild_Partition for Build_Partition with fn as_build_partition(self) {
  self
}

///|
pub extend Build_Partition with IsBuild_Partition::{as_build_partition}

///|
pub impl @JavaLang.IsObject for Build_Partition with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Build_Partition with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.Partition#PARTITION_NAME_SYSTEM>
pub const Build_Partition_PARTITION_NAME_SYSTEM : String = "system"

///|
let m_build_partition__build_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build$Partition", b"getBuildTimeMillis", b"()J", false,
)

///|
/// The time (ms since epoch), at which this partition was built, see `Build#TIME`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.Partition#getBuildTimeMillis()>
pub fn Build_Partition::build_time_millis(
  self : Build_Partition,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_build_partition__build_time_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn Build_Partition::build_time_millis_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_build_partition__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build$Partition", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.Partition#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Build_Partition::equals(
  self : Build_Partition,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_build_partition__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn Build_Partition::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_build_partition__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build$Partition", b"getFingerprint", b"()Ljava/lang/String;", false,
)

///|
/// The build fingerprint of this partition, see `Build#FINGERPRINT`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.Partition#getFingerprint()>
pub fn Build_Partition::fingerprint(
  self : Build_Partition,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_build_partition__fingerprint.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Build_Partition::fingerprint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_build_partition__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build$Partition", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.Partition#hashCode()>
pub fn Build_Partition::hash_code(
  self : Build_Partition,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_build_partition__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Build_Partition::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_build_partition__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build$Partition", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// The name of this partition, e.g.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Build.Partition#getName()>
pub fn Build_Partition::name(
  self : Build_Partition,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_build_partition__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Build_Partition::name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Build_Partition::cast(
  obj : T,
) -> Build_Partition? {
  @JniRuntime.cast(obj.as_jobject())
}
