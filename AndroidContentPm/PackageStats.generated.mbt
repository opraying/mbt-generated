///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats>
/// java: android.content.pm.PackageStats
pub struct PackageStats(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageStats with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageStats with fn from_jobject(obj) {
  PackageStats(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageStats with fn static_class_name() {
  Some(b"android/content/pm/PackageStats")
}

///|
pub impl Eq for PackageStats with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageStats with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageStats with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageStats with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageStats with Eq::{equal, not_equal}

///|
pub extend PackageStats with Hash::{hash_combine, hash}

///|
pub extend PackageStats with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageStats with fn to_repr(self) {
  @debug.Repr::opaque_("PackageStats", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PackageStats with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageStats {
  fn as_package_stats(Self) -> PackageStats
}

///|
pub impl IsPackageStats for PackageStats with fn as_package_stats(self) {
  self
}

///|
pub extend PackageStats with IsPackageStats::{as_package_stats}

///|
pub impl @AndroidOs.IsParcelable for PackageStats with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageStats with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PackageStats with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageStats with @JavaLang.IsObject::{as_object}

///|
let f_package_stats__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageStats;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#CREATOR>
pub fn PackageStats::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_package_stats__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_package_stats__cache_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"cacheSize", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#cacheSize>
pub fn PackageStats::get_cache_size(self : PackageStats) -> Int64 {
  f_package_stats__cache_size.get_i64(self.0)
}

///|
pub fn PackageStats::set_cache_size(self : PackageStats, value : Int64) -> Unit {
  f_package_stats__cache_size.set_i64(self.0, value)
}

///|
let f_package_stats__code_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"codeSize", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#codeSize>
pub fn PackageStats::get_code_size(self : PackageStats) -> Int64 {
  f_package_stats__code_size.get_i64(self.0)
}

///|
pub fn PackageStats::set_code_size(self : PackageStats, value : Int64) -> Unit {
  f_package_stats__code_size.set_i64(self.0, value)
}

///|
let f_package_stats__data_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"dataSize", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#dataSize>
pub fn PackageStats::get_data_size(self : PackageStats) -> Int64 {
  f_package_stats__data_size.get_i64(self.0)
}

///|
pub fn PackageStats::set_data_size(self : PackageStats, value : Int64) -> Unit {
  f_package_stats__data_size.set_i64(self.0, value)
}

///|
let f_package_stats__external_cache_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"externalCacheSize", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#externalCacheSize>
pub fn PackageStats::get_external_cache_size(self : PackageStats) -> Int64 {
  f_package_stats__external_cache_size.get_i64(self.0)
}

///|
pub fn PackageStats::set_external_cache_size(
  self : PackageStats,
  value : Int64,
) -> Unit {
  f_package_stats__external_cache_size.set_i64(self.0, value)
}

///|
let f_package_stats__external_code_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"externalCodeSize", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#externalCodeSize>
pub fn PackageStats::get_external_code_size(self : PackageStats) -> Int64 {
  f_package_stats__external_code_size.get_i64(self.0)
}

///|
pub fn PackageStats::set_external_code_size(
  self : PackageStats,
  value : Int64,
) -> Unit {
  f_package_stats__external_code_size.set_i64(self.0, value)
}

///|
let f_package_stats__external_data_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"externalDataSize", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#externalDataSize>
pub fn PackageStats::get_external_data_size(self : PackageStats) -> Int64 {
  f_package_stats__external_data_size.get_i64(self.0)
}

///|
pub fn PackageStats::set_external_data_size(
  self : PackageStats,
  value : Int64,
) -> Unit {
  f_package_stats__external_data_size.set_i64(self.0, value)
}

///|
let f_package_stats__external_media_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"externalMediaSize", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#externalMediaSize>
pub fn PackageStats::get_external_media_size(self : PackageStats) -> Int64 {
  f_package_stats__external_media_size.get_i64(self.0)
}

///|
pub fn PackageStats::set_external_media_size(
  self : PackageStats,
  value : Int64,
) -> Unit {
  f_package_stats__external_media_size.set_i64(self.0, value)
}

///|
let f_package_stats__external_obb_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"externalObbSize", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#externalObbSize>
pub fn PackageStats::get_external_obb_size(self : PackageStats) -> Int64 {
  f_package_stats__external_obb_size.get_i64(self.0)
}

///|
pub fn PackageStats::set_external_obb_size(
  self : PackageStats,
  value : Int64,
) -> Unit {
  f_package_stats__external_obb_size.set_i64(self.0, value)
}

///|
let f_package_stats__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageStats", b"packageName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#packageName>
pub fn PackageStats::get_package_name(self : PackageStats) -> String? {
  match f_package_stats__package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn PackageStats::set_package_name(
  self : PackageStats,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_package_stats__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_package_stats__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageStats", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#describeContents()>
pub fn PackageStats::describe_contents(self : PackageStats) -> Int32 {
  let value = m_package_stats__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_package_stats__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageStats", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PackageStats::equals(
  self : PackageStats,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_package_stats__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_package_stats__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageStats", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#hashCode()>
pub fn PackageStats::hash_code(self : PackageStats) -> Int32 {
  let value = m_package_stats__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_package_stats__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageStats", b"<init>", b"(Landroid/content/pm/PackageStats;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#PackageStats(android.content.pm.PackageStats)>
pub fn[T : IsPackageStats] PackageStats::new(p_stats : T) -> PackageStats {
  let made = m_package_stats__new.invoke_new_obj(
    p_stats.as_package_stats().as_jobject(),
  )
  match made {
    Some(obj) => PackageStats::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageStats::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_stats__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageStats", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#PackageStats(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] PackageStats::new_parcel(
  source : T,
) -> PackageStats {
  let made = m_package_stats__new_parcel.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => PackageStats::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageStats::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_stats__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageStats", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#PackageStats(java.lang.String)>
pub fn PackageStats::new_string(pkg_name : String) -> PackageStats {
  let args = m_package_stats__new_string.borrow_args(1)
  args.set_string(0, pkg_name)
  let made = m_package_stats__new_string.invoke_new(args)
  args.drop_locals()
  m_package_stats__new_string.release_args()
  match made {
    Some(obj) => PackageStats::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageStats::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_stats__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageStats", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#toString()>
pub fn PackageStats::to_string_(self : PackageStats) -> String? {
  let value = m_package_stats__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_package_stats__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageStats", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageStats#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageStats::write_to_parcel(
  self : PackageStats,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_package_stats__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageStats::cast(obj : T) -> PackageStats? {
  @JniRuntime.cast(obj.as_jobject())
}
