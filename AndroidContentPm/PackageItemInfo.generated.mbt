///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo>
/// java: android.content.pm.PackageItemInfo
pub struct PackageItemInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageItemInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageItemInfo with fn from_jobject(obj) {
  PackageItemInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageItemInfo with fn static_class_name() {
  Some(b"android/content/pm/PackageItemInfo")
}

///|
pub impl Eq for PackageItemInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageItemInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageItemInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageItemInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageItemInfo with Eq::{equal, not_equal}

///|
pub extend PackageItemInfo with Hash::{hash_combine, hash}

///|
pub extend PackageItemInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageItemInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageItemInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageItemInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageItemInfo {
  fn as_package_item_info(Self) -> PackageItemInfo
}

///|
pub impl IsPackageItemInfo for PackageItemInfo with fn as_package_item_info(
  self,
) {
  self
}

///|
pub extend PackageItemInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @JavaLang.IsObject for PackageItemInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageItemInfo with @JavaLang.IsObject::{as_object}

///|
let f_package_item_info__banner : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"banner", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#banner>
pub fn PackageItemInfo::get_banner(self : PackageItemInfo) -> Int32 {
  f_package_item_info__banner.get_i32(self.0)
}

///|
pub fn PackageItemInfo::set_banner(
  self : PackageItemInfo,
  value : Int32,
) -> Unit {
  f_package_item_info__banner.set_i32(self.0, value)
}

///|
let f_package_item_info__icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"icon", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#icon>
pub fn PackageItemInfo::get_icon(self : PackageItemInfo) -> Int32 {
  f_package_item_info__icon.get_i32(self.0)
}

///|
pub fn PackageItemInfo::set_icon(self : PackageItemInfo, value : Int32) -> Unit {
  f_package_item_info__icon.set_i32(self.0, value)
}

///|
let f_package_item_info__is_archived : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"isArchived", b"Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#isArchived>
pub fn PackageItemInfo::get_is_archived(
  self : PackageItemInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  f_package_item_info__is_archived.get_bool(self.0)
}

///|
pub fn PackageItemInfo::is_archived_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn PackageItemInfo::set_is_archived(
  self : PackageItemInfo,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  f_package_item_info__is_archived.set_bool(self.0, value)
}

///|
let f_package_item_info__label_res : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"labelRes", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#labelRes>
pub fn PackageItemInfo::get_label_res(self : PackageItemInfo) -> Int32 {
  f_package_item_info__label_res.get_i32(self.0)
}

///|
pub fn PackageItemInfo::set_label_res(
  self : PackageItemInfo,
  value : Int32,
) -> Unit {
  f_package_item_info__label_res.set_i32(self.0, value)
}

///|
let f_package_item_info__logo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"logo", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#logo>
pub fn PackageItemInfo::get_logo(self : PackageItemInfo) -> Int32 {
  f_package_item_info__logo.get_i32(self.0)
}

///|
pub fn PackageItemInfo::set_logo(self : PackageItemInfo, value : Int32) -> Unit {
  f_package_item_info__logo.set_i32(self.0, value)
}

///|
let f_package_item_info__meta_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"metaData", b"Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#metaData>
pub fn PackageItemInfo::get_meta_data(
  self : PackageItemInfo,
) -> @AndroidOs.Bundle? {
  match f_package_item_info__meta_data.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn PackageItemInfo::set_meta_data(
  self : PackageItemInfo,
  value : @AndroidOs.Bundle,
) -> Unit {
  f_package_item_info__meta_data.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_package_item_info__name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"name", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#name>
pub fn PackageItemInfo::get_name(self : PackageItemInfo) -> String? {
  match f_package_item_info__name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn PackageItemInfo::set_name(
  self : PackageItemInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_package_item_info__name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_package_item_info__non_localized_label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"nonLocalizedLabel", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#nonLocalizedLabel>
pub fn PackageItemInfo::get_non_localized_label(
  self : PackageItemInfo,
) -> @JavaLang.CharSequence? {
  match f_package_item_info__non_localized_label.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn PackageItemInfo::set_non_localized_label(
  self : PackageItemInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_package_item_info__non_localized_label.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_package_item_info__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageItemInfo", b"packageName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#packageName>
pub fn PackageItemInfo::get_package_name(self : PackageItemInfo) -> String? {
  match f_package_item_info__package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn PackageItemInfo::set_package_name(
  self : PackageItemInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_package_item_info__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_package_item_info__dump_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"dumpBack", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] PackageItemInfo::dump_back(
  self : PackageItemInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_package_item_info__dump_back.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_package_item_info__dump_back.invoke_void(self.0, args)
  args.drop_locals()
  m_package_item_info__dump_back.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_package_item_info__dump_front : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"dumpFront", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] PackageItemInfo::dump_front(
  self : PackageItemInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_package_item_info__dump_front.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_package_item_info__dump_front.invoke_void(self.0, args)
  args.drop_locals()
  m_package_item_info__dump_front.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_package_item_info__load_banner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"loadBanner", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PackageItemInfo::load_banner(
  self : PackageItemInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_package_item_info__load_banner.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_item_info__load_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"loadIcon", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PackageItemInfo::load_icon(
  self : PackageItemInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_package_item_info__load_icon.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_item_info__load_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"loadLabel", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PackageItemInfo::load_label(
  self : PackageItemInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  let value = m_package_item_info__load_label.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_package_item_info__load_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"loadLogo", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PackageItemInfo::load_logo(
  self : PackageItemInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_package_item_info__load_logo.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_item_info__load_unbadged_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"loadUnbadgedIcon", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PackageItemInfo::load_unbadged_icon(
  self : PackageItemInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_package_item_info__load_unbadged_icon.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_item_info__load_xml_meta_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"loadXmlMetaData", b"(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/XmlResourceParser;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] PackageItemInfo::load_xml_meta_data(
  self : PackageItemInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  let args = m_package_item_info__load_xml_meta_data.borrow_args(2)
  let held0 = pm.as_package_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_package_item_info__load_xml_meta_data.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_item_info__load_xml_meta_data.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.XmlResourceParser::from_jobject(obj))
  }
}

///|
let m_package_item_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#PackageItemInfo()>
pub fn PackageItemInfo::new() -> PackageItemInfo {
  let made = m_package_item_info__new.invoke_new_0()
  match made {
    Some(obj) => PackageItemInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageItemInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_item_info__new_package_item_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"<init>", b"(Landroid/content/pm/PackageItemInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#PackageItemInfo(android.content.pm.PackageItemInfo)>
pub fn[T : IsPackageItemInfo] PackageItemInfo::new_package_item_info(
  orig : T,
) -> PackageItemInfo {
  let made = m_package_item_info__new_package_item_info.invoke_new_obj(
    orig.as_package_item_info().as_jobject(),
  )
  match made {
    Some(obj) => PackageItemInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageItemInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_item_info__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#PackageItemInfo(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] PackageItemInfo::new_parcel(
  source : T,
) -> PackageItemInfo {
  let made = m_package_item_info__new_parcel.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => PackageItemInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageItemInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_item_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageItemInfo::write_to_parcel(
  self : PackageItemInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_package_item_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageItemInfo::cast(
  obj : T,
) -> PackageItemInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
