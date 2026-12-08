///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentEnabledSetting>
/// java: android.content.pm.PackageManager$ComponentEnabledSetting
pub struct PackageManager_ComponentEnabledSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageManager_ComponentEnabledSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_ComponentEnabledSetting with fn from_jobject(
  obj,
) {
  PackageManager_ComponentEnabledSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_ComponentEnabledSetting with fn static_class_name() {
  Some(b"android/content/pm/PackageManager$ComponentEnabledSetting")
}

///|
pub impl Eq for PackageManager_ComponentEnabledSetting with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PackageManager_ComponentEnabledSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageManager_ComponentEnabledSetting with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageManager_ComponentEnabledSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageManager_ComponentEnabledSetting with Eq::{equal, not_equal}

///|
pub extend PackageManager_ComponentEnabledSetting with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PackageManager_ComponentEnabledSetting with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageManager_ComponentEnabledSetting with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageManager_ComponentEnabledSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageManager_ComponentEnabledSetting with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageManager_ComponentEnabledSetting {
  fn as_package_manager_component_enabled_setting(Self) -> PackageManager_ComponentEnabledSetting
}

///|
pub impl IsPackageManager_ComponentEnabledSetting for PackageManager_ComponentEnabledSetting with fn as_package_manager_component_enabled_setting(
  self,
) {
  self
}

///|
pub extend PackageManager_ComponentEnabledSetting with IsPackageManager_ComponentEnabledSetting::{
  as_package_manager_component_enabled_setting,
}

///|
pub impl @AndroidOs.IsParcelable for PackageManager_ComponentEnabledSetting with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageManager_ComponentEnabledSetting with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PackageManager_ComponentEnabledSetting with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageManager_ComponentEnabledSetting with @JavaLang.IsObject::{
  as_object,
}

///|
let f_package_manager_component_enabled_setting__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageManager$ComponentEnabledSetting", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentEnabledSetting#CREATOR>
pub fn PackageManager_ComponentEnabledSetting::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_package_manager_component_enabled_setting__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PackageManager_ComponentEnabledSetting::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager_component_enabled_setting__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$ComponentEnabledSetting", b"getComponentName",
  b"()Landroid/content/ComponentName;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentEnabledSetting#getComponentName()>
pub fn PackageManager_ComponentEnabledSetting::component_name(
  self : PackageManager_ComponentEnabledSetting,
) -> @AndroidContent.ComponentName? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager_component_enabled_setting__component_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
pub fn PackageManager_ComponentEnabledSetting::component_name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager_component_enabled_setting__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$ComponentEnabledSetting", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentEnabledSetting#describeContents()>
pub fn PackageManager_ComponentEnabledSetting::describe_contents(
  self : PackageManager_ComponentEnabledSetting,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager_component_enabled_setting__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageManager_ComponentEnabledSetting::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager_component_enabled_setting__enabled_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$ComponentEnabledSetting", b"getEnabledFlags",
  b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentEnabledSetting#getEnabledFlags()>
pub fn PackageManager_ComponentEnabledSetting::enabled_flags(
  self : PackageManager_ComponentEnabledSetting,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager_component_enabled_setting__enabled_flags.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageManager_ComponentEnabledSetting::enabled_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager_component_enabled_setting__enabled_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$ComponentEnabledSetting", b"getEnabledState",
  b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentEnabledSetting#getEnabledState()>
pub fn PackageManager_ComponentEnabledSetting::enabled_state(
  self : PackageManager_ComponentEnabledSetting,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager_component_enabled_setting__enabled_state.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageManager_ComponentEnabledSetting::enabled_state_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager_component_enabled_setting__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$ComponentEnabledSetting", b"<init>", b"(Landroid/content/ComponentName;II)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentEnabledSetting#ComponentEnabledSetting(android.content.ComponentName,%20int,%20int)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager_ComponentEnabledSetting::new(
  component_name : T,
  new_state : Int32,
  flags : Int32,
) -> PackageManager_ComponentEnabledSetting raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager_component_enabled_setting__new.borrow_args(3)
  let held0 = component_name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_state)
  args.set_i32(2, flags)
  let made = m_package_manager_component_enabled_setting__new.invoke_new(args)
  m_package_manager_component_enabled_setting__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PackageManager_ComponentEnabledSetting::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageManager_ComponentEnabledSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn PackageManager_ComponentEnabledSetting::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager_component_enabled_setting__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$ComponentEnabledSetting", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.ComponentEnabledSetting#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageManager_ComponentEnabledSetting::write_to_parcel(
  self : PackageManager_ComponentEnabledSetting,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_package_manager_component_enabled_setting__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PackageManager_ComponentEnabledSetting::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageManager_ComponentEnabledSetting::cast(
  obj : T,
) -> PackageManager_ComponentEnabledSetting? {
  @JniRuntime.cast(obj.as_jobject())
}
