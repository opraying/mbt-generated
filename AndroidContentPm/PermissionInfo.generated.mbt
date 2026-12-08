///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo>
/// java: android.content.pm.PermissionInfo
pub struct PermissionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PermissionInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PermissionInfo with fn from_jobject(obj) {
  PermissionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for PermissionInfo with fn static_class_name() {
  Some(b"android/content/pm/PermissionInfo")
}

///|
pub impl Eq for PermissionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PermissionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PermissionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PermissionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PermissionInfo with Eq::{equal, not_equal}

///|
pub extend PermissionInfo with Hash::{hash_combine, hash}

///|
pub extend PermissionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for PermissionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PermissionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PermissionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsPermissionInfo {
  fn as_permission_info(Self) -> PermissionInfo
}

///|
pub impl IsPermissionInfo for PermissionInfo with fn as_permission_info(self) {
  self
}

///|
pub extend PermissionInfo with IsPermissionInfo::{as_permission_info}

///|
pub impl IsPackageItemInfo for PermissionInfo with fn as_package_item_info(self) {
  PackageItemInfo::from_jobject(self.0)
}

///|
pub extend PermissionInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @AndroidOs.IsParcelable for PermissionInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PermissionInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PermissionInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PermissionInfo with @JavaLang.IsObject::{as_object}

///|
let f_permission_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PermissionInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#CREATOR>
pub fn PermissionInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_permission_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#FLAG_COSTS_MONEY>
pub const PermissionInfo_FLAG_COSTS_MONEY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#FLAG_HARD_RESTRICTED>
pub const PermissionInfo_FLAG_HARD_RESTRICTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#FLAG_IMMUTABLY_RESTRICTED>
pub const PermissionInfo_FLAG_IMMUTABLY_RESTRICTED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#FLAG_INSTALLED>
pub const PermissionInfo_FLAG_INSTALLED : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#FLAG_SOFT_RESTRICTED>
pub const PermissionInfo_FLAG_SOFT_RESTRICTED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_DANGEROUS>
pub const PermissionInfo_PROTECTION_DANGEROUS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_APPOP>
pub const PermissionInfo_PROTECTION_FLAG_APPOP : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_DEVELOPMENT>
pub const PermissionInfo_PROTECTION_FLAG_DEVELOPMENT : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_INSTALLER>
pub const PermissionInfo_PROTECTION_FLAG_INSTALLER : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_INSTANT>
pub const PermissionInfo_PROTECTION_FLAG_INSTANT : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_PRE23>
pub const PermissionInfo_PROTECTION_FLAG_PRE23 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_PREINSTALLED>
pub const PermissionInfo_PROTECTION_FLAG_PREINSTALLED : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_PRIVILEGED>
pub const PermissionInfo_PROTECTION_FLAG_PRIVILEGED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_RUNTIME_ONLY>
pub const PermissionInfo_PROTECTION_FLAG_RUNTIME_ONLY : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_SETUP>
pub const PermissionInfo_PROTECTION_FLAG_SETUP : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_SYSTEM>
pub const PermissionInfo_PROTECTION_FLAG_SYSTEM : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_FLAG_VERIFIER>
pub const PermissionInfo_PROTECTION_FLAG_VERIFIER : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_INTERNAL>
pub const PermissionInfo_PROTECTION_INTERNAL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_MASK_BASE>
pub const PermissionInfo_PROTECTION_MASK_BASE : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_MASK_FLAGS>
pub const PermissionInfo_PROTECTION_MASK_FLAGS : Int32 = 65520

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_NORMAL>
pub const PermissionInfo_PROTECTION_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_SIGNATURE>
pub const PermissionInfo_PROTECTION_SIGNATURE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PROTECTION_SIGNATURE_OR_SYSTEM>
pub const PermissionInfo_PROTECTION_SIGNATURE_OR_SYSTEM : Int32 = 3

///|
let f_permission_info__description_res : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionInfo", b"descriptionRes", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#descriptionRes>
pub fn PermissionInfo::get_description_res(self : PermissionInfo) -> Int32 {
  f_permission_info__description_res.get_i32(self.0)
}

///|
pub fn PermissionInfo::set_description_res(
  self : PermissionInfo,
  value : Int32,
) -> Unit {
  f_permission_info__description_res.set_i32(self.0, value)
}

///|
let f_permission_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#flags>
pub fn PermissionInfo::get_flags(self : PermissionInfo) -> Int32 {
  f_permission_info__flags.get_i32(self.0)
}

///|
pub fn PermissionInfo::set_flags(self : PermissionInfo, value : Int32) -> Unit {
  f_permission_info__flags.set_i32(self.0, value)
}

///|
let f_permission_info__group : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionInfo", b"group", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#group>
pub fn PermissionInfo::get_group(self : PermissionInfo) -> String? {
  match f_permission_info__group.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn PermissionInfo::set_group(
  self : PermissionInfo,
  value : String?,
) -> Unit {
  let held = match value {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  f_permission_info__group.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_permission_info__non_localized_description : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionInfo", b"nonLocalizedDescription", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#nonLocalizedDescription>
pub fn PermissionInfo::get_non_localized_description(
  self : PermissionInfo,
) -> @JavaLang.CharSequence? {
  match f_permission_info__non_localized_description.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn PermissionInfo::set_non_localized_description(
  self : PermissionInfo,
  value : String?,
) -> Unit {
  let held = match value {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  f_permission_info__non_localized_description.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_permission_info__protection_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionInfo", b"protectionLevel", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#protectionLevel>
pub fn PermissionInfo::get_protection_level(self : PermissionInfo) -> Int32 {
  f_permission_info__protection_level.get_i32(self.0)
}

///|
pub fn PermissionInfo::set_protection_level(
  self : PermissionInfo,
  value : Int32,
) -> Unit {
  f_permission_info__protection_level.set_i32(self.0, value)
}

///|
let m_permission_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#describeContents()>
pub fn PermissionInfo::describe_contents(self : PermissionInfo) -> Int32 {
  let value = m_permission_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_permission_info__load_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionInfo", b"loadDescription", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#loadDescription(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionInfo::load_description(
  self : PermissionInfo,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_permission_info__load_description.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_permission_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PermissionInfo()>
pub fn PermissionInfo::new() -> PermissionInfo {
  let made = m_permission_info__new.invoke_new_0()
  match made {
    Some(obj) => PermissionInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PermissionInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_permission_info__new_permission_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionInfo", b"<init>", b"(Landroid/content/pm/PermissionInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#PermissionInfo(android.content.pm.PermissionInfo)>
pub fn[T : IsPermissionInfo] PermissionInfo::new_permission_info(
  orig : T,
) -> PermissionInfo {
  let made = m_permission_info__new_permission_info.invoke_new_obj(
    orig.as_permission_info().as_jobject(),
  )
  match made {
    Some(obj) => PermissionInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PermissionInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_permission_info__protection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionInfo", b"getProtection", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#getProtection()>
pub fn PermissionInfo::protection(
  self : PermissionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_permission_info__protection.invoke_i32_0(self.0)
  value
}

///|
pub fn PermissionInfo::protection_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_permission_info__protection_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionInfo", b"getProtectionFlags", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#getProtectionFlags()>
pub fn PermissionInfo::protection_flags(
  self : PermissionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_permission_info__protection_flags.invoke_i32_0(self.0)
  value
}

///|
pub fn PermissionInfo::protection_flags_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_permission_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#toString()>
pub fn PermissionInfo::to_string_(self : PermissionInfo) -> String? {
  let value = m_permission_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_permission_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PermissionInfo::write_to_parcel(
  self : PermissionInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_permission_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PermissionInfo::cast(
  obj : T,
) -> PermissionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionInfo::load_label(
  self : PermissionInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  self.as_package_item_info().load_label(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionInfo::load_icon(
  self : PermissionInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionInfo::load_unbadged_icon(
  self : PermissionInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_unbadged_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionInfo::load_banner(
  self : PermissionInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_banner(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionInfo::load_logo(
  self : PermissionInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_logo(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] PermissionInfo::load_xml_meta_data(
  self : PermissionInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  self.as_package_item_info().load_xml_meta_data(pm, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] PermissionInfo::dump_front(
  self : PermissionInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_package_item_info().dump_front(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] PermissionInfo::dump_back(
  self : PermissionInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_package_item_info().dump_back(pw, prefix)
}
