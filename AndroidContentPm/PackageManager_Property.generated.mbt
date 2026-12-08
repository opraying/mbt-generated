///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property>
/// java: android.content.pm.PackageManager$Property
pub struct PackageManager_Property(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageManager_Property with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_Property with fn from_jobject(
  obj,
) {
  PackageManager_Property(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_Property with fn static_class_name() {
  Some(b"android/content/pm/PackageManager$Property")
}

///|
pub impl Eq for PackageManager_Property with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageManager_Property with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageManager_Property with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageManager_Property with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageManager_Property with Eq::{equal, not_equal}

///|
pub extend PackageManager_Property with Hash::{hash_combine, hash}

///|
pub extend PackageManager_Property with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageManager_Property with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageManager_Property",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageManager_Property with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageManager_Property {
  fn as_package_manager_property(Self) -> PackageManager_Property
}

///|
pub impl IsPackageManager_Property for PackageManager_Property with fn as_package_manager_property(
  self,
) {
  self
}

///|
pub extend PackageManager_Property with IsPackageManager_Property::{
  as_package_manager_property,
}

///|
pub impl @AndroidOs.IsParcelable for PackageManager_Property with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageManager_Property with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PackageManager_Property with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageManager_Property with @JavaLang.IsObject::{as_object}

///|
let f_package_manager_property__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageManager$Property", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageManager$Property;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#CREATOR>
pub fn PackageManager_Property::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_package_manager_property__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PackageManager_Property::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"getBoolean", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#getBoolean()>
pub fn PackageManager_Property::boolean(
  self : PackageManager_Property,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__boolean.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageManager_Property::boolean_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#getClassName()>
pub fn PackageManager_Property::class_name(
  self : PackageManager_Property,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__class_name.invoke_string_0(self.0)
  value
}

///|
pub fn PackageManager_Property::class_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#describeContents()>
pub fn PackageManager_Property::describe_contents(
  self : PackageManager_Property,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn PackageManager_Property::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"getFloat", b"()F", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#getFloat()>
pub fn PackageManager_Property::float(
  self : PackageManager_Property,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__float.invoke_f32_0(self.0)
  value
}

///|
pub fn PackageManager_Property::float_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"getInteger", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#getInteger()>
pub fn PackageManager_Property::integer(
  self : PackageManager_Property,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__integer.invoke_i32_0(self.0)
  value
}

///|
pub fn PackageManager_Property::integer_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__is_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"isBoolean", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#isBoolean()>
pub fn PackageManager_Property::is_boolean(
  self : PackageManager_Property,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__is_boolean.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageManager_Property::is_boolean_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__is_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"isFloat", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#isFloat()>
pub fn PackageManager_Property::is_float(
  self : PackageManager_Property,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__is_float.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageManager_Property::is_float_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__is_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"isInteger", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#isInteger()>
pub fn PackageManager_Property::is_integer(
  self : PackageManager_Property,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__is_integer.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageManager_Property::is_integer_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__is_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"isResourceId", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#isResourceId()>
pub fn PackageManager_Property::is_resource_id(
  self : PackageManager_Property,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__is_resource_id.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageManager_Property::is_resource_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__is_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"isString", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#isString()>
pub fn PackageManager_Property::is_string(
  self : PackageManager_Property,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__is_string.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageManager_Property::is_string_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#getName()>
pub fn PackageManager_Property::name(
  self : PackageManager_Property,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn PackageManager_Property::name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#getPackageName()>
pub fn PackageManager_Property::package_name(
  self : PackageManager_Property,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn PackageManager_Property::package_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"getResourceId", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#getResourceId()>
pub fn PackageManager_Property::resource_id(
  self : PackageManager_Property,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__resource_id.invoke_i32_0(self.0)
  value
}

///|
pub fn PackageManager_Property::resource_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"getString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#getString()>
pub fn PackageManager_Property::string(
  self : PackageManager_Property,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_manager_property__string.invoke_string_0(self.0)
  value
}

///|
pub fn PackageManager_Property::string_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager_property__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$Property", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.Property#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageManager_Property::write_to_parcel(
  self : PackageManager_Property,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_package_manager_property__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PackageManager_Property::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageManager_Property::cast(
  obj : T,
) -> PackageManager_Property? {
  @JniRuntime.cast(obj.as_jobject())
}
