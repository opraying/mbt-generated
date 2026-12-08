///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo>
/// java: android.content.pm.ServiceInfo
pub struct ServiceInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceInfo with fn from_jobject(obj) {
  ServiceInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceInfo with fn static_class_name() {
  Some(b"android/content/pm/ServiceInfo")
}

///|
pub impl Eq for ServiceInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceInfo with Eq::{equal, not_equal}

///|
pub extend ServiceInfo with Hash::{hash_combine, hash}

///|
pub extend ServiceInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ServiceInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ServiceInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceInfo {
  fn as_service_info(Self) -> ServiceInfo
}

///|
pub impl IsServiceInfo for ServiceInfo with fn as_service_info(self) {
  self
}

///|
pub extend ServiceInfo with IsServiceInfo::{as_service_info}

///|
pub impl IsComponentInfo for ServiceInfo with fn as_component_info(self) {
  ComponentInfo::from_jobject(self.0)
}

///|
pub extend ServiceInfo with IsComponentInfo::{as_component_info}

///|
pub impl IsPackageItemInfo for ServiceInfo with fn as_package_item_info(self) {
  PackageItemInfo::from_jobject(self.0)
}

///|
pub extend ServiceInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @AndroidOs.IsParcelable for ServiceInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ServiceInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ServiceInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceInfo with @JavaLang.IsObject::{as_object}

///|
let f_service_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ServiceInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ServiceInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#CREATOR>
pub fn ServiceInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_service_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FLAG_ALLOW_SHARED_ISOLATED_PROCESS>
pub const ServiceInfo_FLAG_ALLOW_SHARED_ISOLATED_PROCESS : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FLAG_EXTERNAL_SERVICE>
pub const ServiceInfo_FLAG_EXTERNAL_SERVICE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FLAG_ISOLATED_PROCESS>
pub const ServiceInfo_FLAG_ISOLATED_PROCESS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FLAG_SINGLE_USER>
pub const ServiceInfo_FLAG_SINGLE_USER : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FLAG_STOP_WITH_TASK>
pub const ServiceInfo_FLAG_STOP_WITH_TASK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FLAG_USE_APP_ZYGOTE>
pub const ServiceInfo_FLAG_USE_APP_ZYGOTE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_CAMERA>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_CAMERA : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_DATA_SYNC>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_DATA_SYNC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_HEALTH>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_HEALTH : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_LOCATION>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_LOCATION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_MANIFEST>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_MANIFEST : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_MEDIA_PROCESSING>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_MEDIA_PROCESSING : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_MICROPHONE>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_MICROPHONE : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_NONE>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_PHONE_CALL>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_PHONE_CALL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_REMOTE_MESSAGING>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_REMOTE_MESSAGING : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_SHORT_SERVICE>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_SHORT_SERVICE : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_SPECIAL_USE>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_SPECIAL_USE : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#FOREGROUND_SERVICE_TYPE_SYSTEM_EXEMPTED>
pub const ServiceInfo_FOREGROUND_SERVICE_TYPE_SYSTEM_EXEMPTED : Int32 = 1024

///|
let f_service_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ServiceInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#flags>
pub fn ServiceInfo::get_flags(self : ServiceInfo) -> Int32 {
  f_service_info__flags.get_i32(self.0)
}

///|
pub fn ServiceInfo::set_flags(self : ServiceInfo, value : Int32) -> Unit {
  f_service_info__flags.set_i32(self.0, value)
}

///|
let f_service_info__permission : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ServiceInfo", b"permission", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#permission>
pub fn ServiceInfo::get_permission(self : ServiceInfo) -> String? {
  match f_service_info__permission.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ServiceInfo::set_permission(self : ServiceInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_service_info__permission.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_service_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ServiceInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#describeContents()>
pub fn ServiceInfo::describe_contents(self : ServiceInfo) -> Int32 {
  let value = m_service_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_service_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ServiceInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ServiceInfo::dump(
  self : ServiceInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_service_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_service_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_service_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_service_info__foreground_service_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ServiceInfo", b"getForegroundServiceType", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#getForegroundServiceType()>
pub fn ServiceInfo::foreground_service_type(
  self : ServiceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_service_info__foreground_service_type.invoke_i32_0(self.0)
  value
}

///|
pub fn ServiceInfo::foreground_service_type_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_service_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ServiceInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#ServiceInfo()>
pub fn ServiceInfo::new() -> ServiceInfo {
  let made = m_service_info__new.invoke_new_0()
  match made {
    Some(obj) => ServiceInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_info__new_service_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ServiceInfo", b"<init>", b"(Landroid/content/pm/ServiceInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#ServiceInfo(android.content.pm.ServiceInfo)>
pub fn[T : IsServiceInfo] ServiceInfo::new_service_info(
  orig : T,
) -> ServiceInfo {
  let made = m_service_info__new_service_info.invoke_new_obj(
    orig.as_service_info().as_jobject(),
  )
  match made {
    Some(obj) => ServiceInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ServiceInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#toString()>
pub fn ServiceInfo::to_string_(self : ServiceInfo) -> String? {
  let value = m_service_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_service_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ServiceInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ServiceInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ServiceInfo::write_to_parcel(
  self : ServiceInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_service_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceInfo::cast(obj : T) -> ServiceInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#isEnabled()>
pub fn ServiceInfo::is_enabled(self : ServiceInfo) -> Bool {
  self.as_component_info().is_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getIconResource()>
pub fn ServiceInfo::icon_resource(self : ServiceInfo) -> Int32 {
  self.as_component_info().icon_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getLogoResource()>
pub fn ServiceInfo::logo_resource(self : ServiceInfo) -> Int32 {
  self.as_component_info().logo_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#getBannerResource()>
pub fn ServiceInfo::banner_resource(self : ServiceInfo) -> Int32 {
  self.as_component_info().banner_resource()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ServiceInfo::dump_front(
  self : ServiceInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_component_info().dump_front(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ComponentInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ServiceInfo::dump_back(
  self : ServiceInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_component_info().dump_back(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ServiceInfo::load_label(
  self : ServiceInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  self.as_package_item_info().load_label(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ServiceInfo::load_icon(
  self : ServiceInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ServiceInfo::load_unbadged_icon(
  self : ServiceInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_unbadged_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ServiceInfo::load_banner(
  self : ServiceInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_banner(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ServiceInfo::load_logo(
  self : ServiceInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_logo(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] ServiceInfo::load_xml_meta_data(
  self : ServiceInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  self.as_package_item_info().load_xml_meta_data(pm, name)
}
