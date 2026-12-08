///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo>
/// java: android.content.pm.ComponentInfo
pub struct ComponentInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentInfo with fn from_jobject(obj) {
  ComponentInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentInfo with fn static_class_name() {
  Some(b"android/content/pm/ComponentInfo")
}

///|
pub impl Eq for ComponentInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentInfo with Eq::{equal, not_equal}

///|
pub extend ComponentInfo with Hash::{hash_combine, hash}

///|
pub extend ComponentInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ComponentInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComponentInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsComponentInfo {
  fn as_component_info(Self) -> ComponentInfo
}

///|
pub impl IsComponentInfo for ComponentInfo with fn as_component_info(self) {
  self
}

///|
pub extend ComponentInfo with IsComponentInfo::{as_component_info}

///|
pub impl IsPackageItemInfo for ComponentInfo with fn as_package_item_info(self) {
  PackageItemInfo::from_jobject(self.0)
}

///|
pub extend ComponentInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @JavaLang.IsObject for ComponentInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentInfo with @JavaLang.IsObject::{as_object}

///|
let f_component_info__application_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ComponentInfo", b"applicationInfo", b"Landroid/content/pm/ApplicationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#applicationInfo>
pub fn ComponentInfo::get_application_info(
  self : ComponentInfo,
) -> ApplicationInfo? {
  match f_component_info__application_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(ApplicationInfo::from_jobject(obj))
  }
}

///|
pub fn ComponentInfo::set_application_info(
  self : ComponentInfo,
  value : ApplicationInfo,
) -> Unit {
  f_component_info__application_info.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_component_info__attribution_tags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ComponentInfo", b"attributionTags", b"[Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#attributionTags>
pub fn ComponentInfo::get_attribution_tags(
  self : ComponentInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_component_info__attribution_tags.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ComponentInfo::attribution_tags_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn ComponentInfo::set_attribution_tags(
  self : ComponentInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  f_component_info__attribution_tags.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_component_info__description_res : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ComponentInfo", b"descriptionRes", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#descriptionRes>
pub fn ComponentInfo::get_description_res(self : ComponentInfo) -> Int32 {
  f_component_info__description_res.get_i32(self.0)
}

///|
pub fn ComponentInfo::set_description_res(
  self : ComponentInfo,
  value : Int32,
) -> Unit {
  f_component_info__description_res.set_i32(self.0, value)
}

///|
let f_component_info__direct_boot_aware : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ComponentInfo", b"directBootAware", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#directBootAware>
pub fn ComponentInfo::get_direct_boot_aware(self : ComponentInfo) -> Bool {
  f_component_info__direct_boot_aware.get_bool(self.0)
}

///|
pub fn ComponentInfo::set_direct_boot_aware(
  self : ComponentInfo,
  value : Bool,
) -> Unit {
  f_component_info__direct_boot_aware.set_bool(self.0, value)
}

///|
let f_component_info__enabled : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ComponentInfo", b"enabled", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#enabled>
pub fn ComponentInfo::get_enabled(self : ComponentInfo) -> Bool {
  f_component_info__enabled.get_bool(self.0)
}

///|
pub fn ComponentInfo::set_enabled(self : ComponentInfo, value : Bool) -> Unit {
  f_component_info__enabled.set_bool(self.0, value)
}

///|
let f_component_info__exported : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ComponentInfo", b"exported", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#exported>
pub fn ComponentInfo::get_exported(self : ComponentInfo) -> Bool {
  f_component_info__exported.get_bool(self.0)
}

///|
pub fn ComponentInfo::set_exported(self : ComponentInfo, value : Bool) -> Unit {
  f_component_info__exported.set_bool(self.0, value)
}

///|
let f_component_info__process_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ComponentInfo", b"processName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#processName>
pub fn ComponentInfo::get_process_name(self : ComponentInfo) -> String? {
  match f_component_info__process_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ComponentInfo::set_process_name(
  self : ComponentInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_component_info__process_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_component_info__split_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ComponentInfo", b"splitName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#splitName>
pub fn ComponentInfo::get_split_name(self : ComponentInfo) -> String? {
  match f_component_info__split_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ComponentInfo::set_split_name(
  self : ComponentInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_component_info__split_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_component_info__banner_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"getBannerResource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getBannerResource()>
pub fn ComponentInfo::banner_resource(self : ComponentInfo) -> Int32 {
  let value = m_component_info__banner_resource.invoke_i32_0(self.0)
  value
}

///|
let m_component_info__dump_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"dumpBack", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ComponentInfo::dump_back(
  self : ComponentInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_component_info__dump_back.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_component_info__dump_back.invoke_void(self.0, args)
  args.drop_locals()
  m_component_info__dump_back.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_component_info__dump_front : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"dumpFront", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ComponentInfo::dump_front(
  self : ComponentInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_component_info__dump_front.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_component_info__dump_front.invoke_void(self.0, args)
  args.drop_locals()
  m_component_info__dump_front.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_component_info__icon_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"getIconResource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getIconResource()>
pub fn ComponentInfo::icon_resource(self : ComponentInfo) -> Int32 {
  let value = m_component_info__icon_resource.invoke_i32_0(self.0)
  value
}

///|
let m_component_info__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#isEnabled()>
pub fn ComponentInfo::is_enabled(self : ComponentInfo) -> Bool {
  let value = m_component_info__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_component_info__logo_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"getLogoResource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getLogoResource()>
pub fn ComponentInfo::logo_resource(self : ComponentInfo) -> Int32 {
  let value = m_component_info__logo_resource.invoke_i32_0(self.0)
  value
}

///|
let m_component_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#ComponentInfo()>
pub fn ComponentInfo::new() -> ComponentInfo {
  let made = m_component_info__new.invoke_new_0()
  match made {
    Some(obj) => ComponentInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_info__new_component_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"<init>", b"(Landroid/content/pm/ComponentInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#ComponentInfo(android.content.pm.ComponentInfo)>
pub fn[T : IsComponentInfo] ComponentInfo::new_component_info(
  orig : T,
) -> ComponentInfo {
  let made = m_component_info__new_component_info.invoke_new_obj(
    orig.as_component_info().as_jobject(),
  )
  match made {
    Some(obj) => ComponentInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_info__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#ComponentInfo(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ComponentInfo::new_parcel(
  source : T,
) -> ComponentInfo {
  let made = m_component_info__new_parcel.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ComponentInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ComponentInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ComponentInfo::write_to_parcel(
  self : ComponentInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_component_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentInfo::cast(
  obj : T,
) -> ComponentInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ComponentInfo::load_label(
  self : ComponentInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  self.as_package_item_info().load_label(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ComponentInfo::load_icon(
  self : ComponentInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ComponentInfo::load_unbadged_icon(
  self : ComponentInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_unbadged_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ComponentInfo::load_banner(
  self : ComponentInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_banner(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ComponentInfo::load_logo(
  self : ComponentInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_logo(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] ComponentInfo::load_xml_meta_data(
  self : ComponentInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  self.as_package_item_info().load_xml_meta_data(pm, name)
}
