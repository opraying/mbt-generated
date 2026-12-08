///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo>
/// java: android.content.pm.SharedLibraryInfo
pub struct SharedLibraryInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SharedLibraryInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedLibraryInfo with fn from_jobject(obj) {
  SharedLibraryInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedLibraryInfo with fn static_class_name() {
  Some(b"android/content/pm/SharedLibraryInfo")
}

///|
pub impl Eq for SharedLibraryInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SharedLibraryInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedLibraryInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedLibraryInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedLibraryInfo with Eq::{equal, not_equal}

///|
pub extend SharedLibraryInfo with Hash::{hash_combine, hash}

///|
pub extend SharedLibraryInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for SharedLibraryInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SharedLibraryInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedLibraryInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsSharedLibraryInfo {
  fn as_shared_library_info(Self) -> SharedLibraryInfo
}

///|
pub impl IsSharedLibraryInfo for SharedLibraryInfo with fn as_shared_library_info(
  self,
) {
  self
}

///|
pub extend SharedLibraryInfo with IsSharedLibraryInfo::{as_shared_library_info}

///|
pub impl @AndroidOs.IsParcelable for SharedLibraryInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SharedLibraryInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SharedLibraryInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedLibraryInfo with @JavaLang.IsObject::{as_object}

///|
let f_shared_library_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/SharedLibraryInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/SharedLibraryInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#CREATOR>
pub fn SharedLibraryInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_shared_library_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#TYPE_BUILTIN>
pub const SharedLibraryInfo_TYPE_BUILTIN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#TYPE_DYNAMIC>
pub const SharedLibraryInfo_TYPE_DYNAMIC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#TYPE_SDK_PACKAGE>
pub const SharedLibraryInfo_TYPE_SDK_PACKAGE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#TYPE_STATIC>
pub const SharedLibraryInfo_TYPE_STATIC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#VERSION_UNDEFINED>
pub const SharedLibraryInfo_VERSION_UNDEFINED : Int32 = -1

///|
let m_shared_library_info__declaring_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"getDeclaringPackage", b"()Landroid/content/pm/VersionedPackage;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#getDeclaringPackage()>
pub fn SharedLibraryInfo::declaring_package(
  self : SharedLibraryInfo,
) -> VersionedPackage {
  let value = m_shared_library_info__declaring_package.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VersionedPackage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VersionedPackage::from_jobject(obj)
  }
}

///|
let m_shared_library_info__dependent_packages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"getDependentPackages", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/VersionedPackage;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#getDependentPackages()>
pub fn SharedLibraryInfo::dependent_packages(
  self : SharedLibraryInfo,
) -> @JavaUtil.List[VersionedPackage] {
  let value = m_shared_library_info__dependent_packages.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_shared_library_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#describeContents()>
pub fn SharedLibraryInfo::describe_contents(self : SharedLibraryInfo) -> Int32 {
  let value = m_shared_library_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_shared_library_info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#getType()>
pub fn SharedLibraryInfo::get_type(self : SharedLibraryInfo) -> Int32 {
  let value = m_shared_library_info__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_shared_library_info__long_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"getLongVersion", b"()J", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#getLongVersion()>
pub fn SharedLibraryInfo::long_version(
  self : SharedLibraryInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_shared_library_info__long_version.invoke_i64_0(self.0)
  value
}

///|
pub fn SharedLibraryInfo::long_version_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_shared_library_info__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#getName()>
pub fn SharedLibraryInfo::name(self : SharedLibraryInfo) -> String? {
  let value = m_shared_library_info__name.invoke_string_0(self.0)
  value
}

///|
let m_shared_library_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#toString()>
pub fn SharedLibraryInfo::to_string_(self : SharedLibraryInfo) -> String? {
  let value = m_shared_library_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_shared_library_info__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"getVersion", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#getVersion()>
pub fn SharedLibraryInfo::version(self : SharedLibraryInfo) -> Int32 {
  let value = m_shared_library_info__version.invoke_i32_0(self.0)
  value
}

///|
let m_shared_library_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SharedLibraryInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/SharedLibraryInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SharedLibraryInfo::write_to_parcel(
  self : SharedLibraryInfo,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_shared_library_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedLibraryInfo::cast(
  obj : T,
) -> SharedLibraryInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
