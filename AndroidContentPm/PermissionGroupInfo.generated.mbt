///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo>
/// java: android.content.pm.PermissionGroupInfo
pub struct PermissionGroupInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PermissionGroupInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PermissionGroupInfo with fn from_jobject(
  obj,
) {
  PermissionGroupInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for PermissionGroupInfo with fn static_class_name() {
  Some(b"android/content/pm/PermissionGroupInfo")
}

///|
pub impl Eq for PermissionGroupInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PermissionGroupInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PermissionGroupInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PermissionGroupInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PermissionGroupInfo with Eq::{equal, not_equal}

///|
pub extend PermissionGroupInfo with Hash::{hash_combine, hash}

///|
pub extend PermissionGroupInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for PermissionGroupInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PermissionGroupInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PermissionGroupInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsPermissionGroupInfo {
  fn as_permission_group_info(Self) -> PermissionGroupInfo
}

///|
pub impl IsPermissionGroupInfo for PermissionGroupInfo with fn as_permission_group_info(
  self,
) {
  self
}

///|
pub extend PermissionGroupInfo with IsPermissionGroupInfo::{
  as_permission_group_info,
}

///|
pub impl IsPackageItemInfo for PermissionGroupInfo with fn as_package_item_info(
  self,
) {
  PackageItemInfo::from_jobject(self.0)
}

///|
pub extend PermissionGroupInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @AndroidOs.IsParcelable for PermissionGroupInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PermissionGroupInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PermissionGroupInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PermissionGroupInfo with @JavaLang.IsObject::{as_object}

///|
let f_permission_group_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionGroupInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PermissionGroupInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#CREATOR>
pub fn PermissionGroupInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_permission_group_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#FLAG_PERSONAL_INFO>
pub const PermissionGroupInfo_FLAG_PERSONAL_INFO : Int32 = 1

///|
let f_permission_group_info__description_res : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionGroupInfo", b"descriptionRes", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#descriptionRes>
pub fn PermissionGroupInfo::get_description_res(
  self : PermissionGroupInfo,
) -> Int32 {
  f_permission_group_info__description_res.get_i32(self.0)
}

///|
pub fn PermissionGroupInfo::set_description_res(
  self : PermissionGroupInfo,
  value : Int32,
) -> Unit {
  f_permission_group_info__description_res.set_i32(self.0, value)
}

///|
let f_permission_group_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionGroupInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#flags>
pub fn PermissionGroupInfo::get_flags(self : PermissionGroupInfo) -> Int32 {
  f_permission_group_info__flags.get_i32(self.0)
}

///|
pub fn PermissionGroupInfo::set_flags(
  self : PermissionGroupInfo,
  value : Int32,
) -> Unit {
  f_permission_group_info__flags.set_i32(self.0, value)
}

///|
let f_permission_group_info__non_localized_description : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionGroupInfo", b"nonLocalizedDescription", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#nonLocalizedDescription>
pub fn PermissionGroupInfo::get_non_localized_description(
  self : PermissionGroupInfo,
) -> @JavaLang.CharSequence? {
  match f_permission_group_info__non_localized_description.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn PermissionGroupInfo::set_non_localized_description(
  self : PermissionGroupInfo,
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
  f_permission_group_info__non_localized_description.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_permission_group_info__priority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PermissionGroupInfo", b"priority", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#priority>
pub fn PermissionGroupInfo::get_priority(self : PermissionGroupInfo) -> Int32 {
  f_permission_group_info__priority.get_i32(self.0)
}

///|
pub fn PermissionGroupInfo::set_priority(
  self : PermissionGroupInfo,
  value : Int32,
) -> Unit {
  f_permission_group_info__priority.set_i32(self.0, value)
}

///|
let m_permission_group_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionGroupInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#describeContents()>
pub fn PermissionGroupInfo::describe_contents(
  self : PermissionGroupInfo,
) -> Int32 {
  let value = m_permission_group_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_permission_group_info__load_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionGroupInfo", b"loadDescription", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#loadDescription(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionGroupInfo::load_description(
  self : PermissionGroupInfo,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_permission_group_info__load_description.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_permission_group_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionGroupInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#PermissionGroupInfo()>
pub fn PermissionGroupInfo::new() -> PermissionGroupInfo {
  let made = m_permission_group_info__new.invoke_new_0()
  match made {
    Some(obj) => PermissionGroupInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PermissionGroupInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_permission_group_info__new_permission_group_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionGroupInfo", b"<init>", b"(Landroid/content/pm/PermissionGroupInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#PermissionGroupInfo(android.content.pm.PermissionGroupInfo)>
pub fn[T : IsPermissionGroupInfo] PermissionGroupInfo::new_permission_group_info(
  orig : T,
) -> PermissionGroupInfo {
  let made = m_permission_group_info__new_permission_group_info.invoke_new_obj(
    orig.as_permission_group_info().as_jobject(),
  )
  match made {
    Some(obj) => PermissionGroupInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PermissionGroupInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_permission_group_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionGroupInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#toString()>
pub fn PermissionGroupInfo::to_string_(self : PermissionGroupInfo) -> String? {
  let value = m_permission_group_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_permission_group_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PermissionGroupInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PermissionGroupInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PermissionGroupInfo::write_to_parcel(
  self : PermissionGroupInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_permission_group_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PermissionGroupInfo::cast(
  obj : T,
) -> PermissionGroupInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionGroupInfo::load_label(
  self : PermissionGroupInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  self.as_package_item_info().load_label(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionGroupInfo::load_icon(
  self : PermissionGroupInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionGroupInfo::load_unbadged_icon(
  self : PermissionGroupInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_unbadged_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionGroupInfo::load_banner(
  self : PermissionGroupInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_banner(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PermissionGroupInfo::load_logo(
  self : PermissionGroupInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_logo(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] PermissionGroupInfo::load_xml_meta_data(
  self : PermissionGroupInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  self.as_package_item_info().load_xml_meta_data(pm, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] PermissionGroupInfo::dump_front(
  self : PermissionGroupInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_package_item_info().dump_front(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] PermissionGroupInfo::dump_back(
  self : PermissionGroupInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_package_item_info().dump_back(pw, prefix)
}
