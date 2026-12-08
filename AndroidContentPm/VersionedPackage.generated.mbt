///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage>
/// java: android.content.pm.VersionedPackage
pub struct VersionedPackage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VersionedPackage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VersionedPackage with fn from_jobject(obj) {
  VersionedPackage(obj)
}

///|
pub impl @JniRuntime.JavaObject for VersionedPackage with fn static_class_name() {
  Some(b"android/content/pm/VersionedPackage")
}

///|
pub impl Eq for VersionedPackage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VersionedPackage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VersionedPackage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VersionedPackage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VersionedPackage with Eq::{equal, not_equal}

///|
pub extend VersionedPackage with Hash::{hash_combine, hash}

///|
pub extend VersionedPackage with Show::{output, to_string}

///|
pub impl @debug.Debug for VersionedPackage with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VersionedPackage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VersionedPackage with @debug.Debug::{to_repr}

///|
pub(open) trait IsVersionedPackage {
  fn as_versioned_package(Self) -> VersionedPackage
}

///|
pub impl IsVersionedPackage for VersionedPackage with fn as_versioned_package(
  self,
) {
  self
}

///|
pub extend VersionedPackage with IsVersionedPackage::{as_versioned_package}

///|
pub impl @AndroidOs.IsParcelable for VersionedPackage with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VersionedPackage with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for VersionedPackage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VersionedPackage with @JavaLang.IsObject::{as_object}

///|
let f_versioned_package__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/VersionedPackage", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/VersionedPackage;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#CREATOR>
pub fn VersionedPackage::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_versioned_package__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_versioned_package__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#describeContents()>
pub fn VersionedPackage::describe_contents(self : VersionedPackage) -> Int32 {
  let value = m_versioned_package__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_versioned_package__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VersionedPackage::equals(
  self : VersionedPackage,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_versioned_package__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_versioned_package__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#hashCode()>
pub fn VersionedPackage::hash_code(self : VersionedPackage) -> Int32 {
  let value = m_versioned_package__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_versioned_package__long_version_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"getLongVersionCode", b"()J", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#getLongVersionCode()>
pub fn VersionedPackage::long_version_code(
  self : VersionedPackage,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_versioned_package__long_version_code.invoke_i64_0(self.0)
  value
}

///|
pub fn VersionedPackage::long_version_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_versioned_package__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#VersionedPackage(java.lang.String,%20int)>
pub fn VersionedPackage::new(
  package_name : String,
  version_code : Int32,
) -> VersionedPackage {
  let args = m_versioned_package__new.borrow_args(2)
  args.set_string(0, package_name)
  args.set_i32(1, version_code)
  let made = m_versioned_package__new.invoke_new(args)
  args.drop_locals()
  m_versioned_package__new.release_args()
  match made {
    Some(obj) => VersionedPackage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VersionedPackage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_versioned_package__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"<init>", b"(Ljava/lang/String;J)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#VersionedPackage(java.lang.String,%20long)>
pub fn VersionedPackage::new_long(
  package_name : String,
  version_code : Int64,
) -> VersionedPackage raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_versioned_package__new_long.borrow_args(2)
  args.set_string(0, package_name)
  args.set_i64(1, version_code)
  let made = m_versioned_package__new_long.invoke_new(args)
  args.drop_locals()
  m_versioned_package__new_long.release_args()
  match made {
    Some(obj) => VersionedPackage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VersionedPackage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn VersionedPackage::new_long_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_versioned_package__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#getPackageName()>
pub fn VersionedPackage::package_name(self : VersionedPackage) -> String {
  let value = m_versioned_package__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_versioned_package__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#toString()>
pub fn VersionedPackage::to_string_(self : VersionedPackage) -> String? {
  let value = m_versioned_package__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_versioned_package__version_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"getVersionCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#getVersionCode()>
pub fn VersionedPackage::version_code(self : VersionedPackage) -> Int32 {
  let value = m_versioned_package__version_code.invoke_i32_0(self.0)
  value
}

///|
let m_versioned_package__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/VersionedPackage", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/VersionedPackage#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VersionedPackage::write_to_parcel(
  self : VersionedPackage,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_versioned_package__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VersionedPackage::cast(
  obj : T,
) -> VersionedPackage? {
  @JniRuntime.cast(obj.as_jobject())
}
