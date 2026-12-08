///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo>
/// java: android.content.pm.ProviderInfo
pub struct ProviderInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProviderInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProviderInfo with fn from_jobject(obj) {
  ProviderInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProviderInfo with fn static_class_name() {
  Some(b"android/content/pm/ProviderInfo")
}

///|
pub impl Eq for ProviderInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProviderInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProviderInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProviderInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProviderInfo with Eq::{equal, not_equal}

///|
pub extend ProviderInfo with Hash::{hash_combine, hash}

///|
pub extend ProviderInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ProviderInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ProviderInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ProviderInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsProviderInfo {
  fn as_provider_info(Self) -> ProviderInfo
}

///|
pub impl IsProviderInfo for ProviderInfo with fn as_provider_info(self) {
  self
}

///|
pub extend ProviderInfo with IsProviderInfo::{as_provider_info}

///|
pub impl IsComponentInfo for ProviderInfo with fn as_component_info(self) {
  ComponentInfo::from_jobject(self.0)
}

///|
pub extend ProviderInfo with IsComponentInfo::{as_component_info}

///|
pub impl IsPackageItemInfo for ProviderInfo with fn as_package_item_info(self) {
  PackageItemInfo::from_jobject(self.0)
}

///|
pub extend ProviderInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @AndroidOs.IsParcelable for ProviderInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ProviderInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ProviderInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProviderInfo with @JavaLang.IsObject::{as_object}

///|
let f_provider_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ProviderInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#CREATOR>
pub fn ProviderInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_provider_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#FLAG_SINGLE_USER>
pub const ProviderInfo_FLAG_SINGLE_USER : Int32 = 1073741824

///|
let f_provider_info__authority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"authority", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#authority>
pub fn ProviderInfo::get_authority(self : ProviderInfo) -> String? {
  match f_provider_info__authority.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ProviderInfo::set_authority(self : ProviderInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_provider_info__authority.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_provider_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#flags>
pub fn ProviderInfo::get_flags(self : ProviderInfo) -> Int32 {
  f_provider_info__flags.get_i32(self.0)
}

///|
pub fn ProviderInfo::set_flags(self : ProviderInfo, value : Int32) -> Unit {
  f_provider_info__flags.set_i32(self.0, value)
}

///|
let f_provider_info__force_uri_permissions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"forceUriPermissions", b"Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#forceUriPermissions>
pub fn ProviderInfo::get_force_uri_permissions(
  self : ProviderInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_provider_info__force_uri_permissions.get_bool(self.0)
}

///|
pub fn ProviderInfo::force_uri_permissions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn ProviderInfo::set_force_uri_permissions(
  self : ProviderInfo,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_provider_info__force_uri_permissions.set_bool(self.0, value)
}

///|
let f_provider_info__grant_uri_permissions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"grantUriPermissions", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#grantUriPermissions>
pub fn ProviderInfo::get_grant_uri_permissions(self : ProviderInfo) -> Bool {
  f_provider_info__grant_uri_permissions.get_bool(self.0)
}

///|
pub fn ProviderInfo::set_grant_uri_permissions(
  self : ProviderInfo,
  value : Bool,
) -> Unit {
  f_provider_info__grant_uri_permissions.set_bool(self.0, value)
}

///|
let f_provider_info__init_order : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"initOrder", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#initOrder>
pub fn ProviderInfo::get_init_order(self : ProviderInfo) -> Int32 {
  f_provider_info__init_order.get_i32(self.0)
}

///|
pub fn ProviderInfo::set_init_order(self : ProviderInfo, value : Int32) -> Unit {
  f_provider_info__init_order.set_i32(self.0, value)
}

///|
let f_provider_info__is_syncable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"isSyncable", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#isSyncable>
pub fn ProviderInfo::get_is_syncable(self : ProviderInfo) -> Bool {
  f_provider_info__is_syncable.get_bool(self.0)
}

///|
pub fn ProviderInfo::set_is_syncable(self : ProviderInfo, value : Bool) -> Unit {
  f_provider_info__is_syncable.set_bool(self.0, value)
}

///|
let f_provider_info__multiprocess : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"multiprocess", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#multiprocess>
pub fn ProviderInfo::get_multiprocess(self : ProviderInfo) -> Bool {
  f_provider_info__multiprocess.get_bool(self.0)
}

///|
pub fn ProviderInfo::set_multiprocess(
  self : ProviderInfo,
  value : Bool,
) -> Unit {
  f_provider_info__multiprocess.set_bool(self.0, value)
}

///|
let f_provider_info__path_permissions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"pathPermissions", b"[Landroid/content/pm/PathPermission;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#pathPermissions>
pub fn ProviderInfo::get_path_permissions(
  self : ProviderInfo,
) -> @JniRuntime.JObjectArray[PathPermission]? {
  match f_provider_info__path_permissions.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ProviderInfo::set_path_permissions(
  self : ProviderInfo,
  value : @JniRuntime.JObjectArray[PathPermission],
) -> Unit {
  f_provider_info__path_permissions.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_provider_info__read_permission : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"readPermission", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#readPermission>
pub fn ProviderInfo::get_read_permission(self : ProviderInfo) -> String? {
  match f_provider_info__read_permission.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ProviderInfo::set_read_permission(
  self : ProviderInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_provider_info__read_permission.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_provider_info__uri_permission_patterns : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"uriPermissionPatterns", b"[Landroid/os/PatternMatcher;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#uriPermissionPatterns>
pub fn ProviderInfo::get_uri_permission_patterns(
  self : ProviderInfo,
) -> @JniRuntime.JObjectArray[@AndroidOs.PatternMatcher]? {
  match f_provider_info__uri_permission_patterns.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ProviderInfo::set_uri_permission_patterns(
  self : ProviderInfo,
  value : @JniRuntime.JObjectArray[@AndroidOs.PatternMatcher],
) -> Unit {
  f_provider_info__uri_permission_patterns.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_provider_info__write_permission : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ProviderInfo", b"writePermission", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#writePermission>
pub fn ProviderInfo::get_write_permission(self : ProviderInfo) -> String? {
  match f_provider_info__write_permission.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ProviderInfo::set_write_permission(
  self : ProviderInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_provider_info__write_permission.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_provider_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ProviderInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#describeContents()>
pub fn ProviderInfo::describe_contents(self : ProviderInfo) -> Int32 {
  let value = m_provider_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_provider_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ProviderInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ProviderInfo::dump(
  self : ProviderInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_provider_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_provider_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_provider_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_provider_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ProviderInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#ProviderInfo()>
pub fn ProviderInfo::new() -> ProviderInfo {
  let made = m_provider_info__new.invoke_new_0()
  match made {
    Some(obj) => ProviderInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProviderInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_provider_info__new_provider_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ProviderInfo", b"<init>", b"(Landroid/content/pm/ProviderInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#ProviderInfo(android.content.pm.ProviderInfo)>
pub fn[T : IsProviderInfo] ProviderInfo::new_provider_info(
  orig : T,
) -> ProviderInfo {
  let made = m_provider_info__new_provider_info.invoke_new_obj(
    orig.as_provider_info().as_jobject(),
  )
  match made {
    Some(obj) => ProviderInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProviderInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_provider_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ProviderInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#toString()>
pub fn ProviderInfo::to_string_(self : ProviderInfo) -> String? {
  let value = m_provider_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_provider_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ProviderInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ProviderInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ProviderInfo::write_to_parcel(
  self : ProviderInfo,
  out : T,
  parcelable_flags : Int32,
) -> Unit {
  m_provider_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ProviderInfo::cast(obj : T) -> ProviderInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#isEnabled()>
pub fn ProviderInfo::is_enabled(self : ProviderInfo) -> Bool {
  self.as_component_info().is_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getIconResource()>
pub fn ProviderInfo::icon_resource(self : ProviderInfo) -> Int32 {
  self.as_component_info().icon_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getLogoResource()>
pub fn ProviderInfo::logo_resource(self : ProviderInfo) -> Int32 {
  self.as_component_info().logo_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getBannerResource()>
pub fn ProviderInfo::banner_resource(self : ProviderInfo) -> Int32 {
  self.as_component_info().banner_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ProviderInfo::dump_front(
  self : ProviderInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_component_info().dump_front(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ProviderInfo::dump_back(
  self : ProviderInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_component_info().dump_back(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ProviderInfo::load_label(
  self : ProviderInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  self.as_package_item_info().load_label(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ProviderInfo::load_icon(
  self : ProviderInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ProviderInfo::load_unbadged_icon(
  self : ProviderInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_unbadged_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ProviderInfo::load_banner(
  self : ProviderInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_banner(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ProviderInfo::load_logo(
  self : ProviderInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_logo(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] ProviderInfo::load_xml_meta_data(
  self : ProviderInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  self.as_package_item_info().load_xml_meta_data(pm, name)
}
