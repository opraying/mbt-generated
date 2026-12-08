///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo>
/// java: android.content.pm.InstrumentationInfo
pub struct InstrumentationInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InstrumentationInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InstrumentationInfo with fn from_jobject(
  obj,
) {
  InstrumentationInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for InstrumentationInfo with fn static_class_name() {
  Some(b"android/content/pm/InstrumentationInfo")
}

///|
pub impl Eq for InstrumentationInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InstrumentationInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InstrumentationInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InstrumentationInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InstrumentationInfo with Eq::{equal, not_equal}

///|
pub extend InstrumentationInfo with Hash::{hash_combine, hash}

///|
pub extend InstrumentationInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for InstrumentationInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InstrumentationInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InstrumentationInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstrumentationInfo {
  fn as_instrumentation_info(Self) -> InstrumentationInfo
}

///|
pub impl IsInstrumentationInfo for InstrumentationInfo with fn as_instrumentation_info(
  self,
) {
  self
}

///|
pub extend InstrumentationInfo with IsInstrumentationInfo::{
  as_instrumentation_info,
}

///|
pub impl IsPackageItemInfo for InstrumentationInfo with fn as_package_item_info(
  self,
) {
  PackageItemInfo::from_jobject(self.0)
}

///|
pub extend InstrumentationInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @AndroidOs.IsParcelable for InstrumentationInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InstrumentationInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InstrumentationInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InstrumentationInfo with @JavaLang.IsObject::{as_object}

///|
let f_instrumentation_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/InstrumentationInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#CREATOR>
pub fn InstrumentationInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_instrumentation_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_instrumentation_info__data_dir : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"dataDir", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#dataDir>
pub fn InstrumentationInfo::get_data_dir(self : InstrumentationInfo) -> String? {
  match f_instrumentation_info__data_dir.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn InstrumentationInfo::set_data_dir(
  self : InstrumentationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_instrumentation_info__data_dir.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_instrumentation_info__functional_test : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"functionalTest", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#functionalTest>
pub fn InstrumentationInfo::get_functional_test(
  self : InstrumentationInfo,
) -> Bool {
  f_instrumentation_info__functional_test.get_bool(self.0)
}

///|
pub fn InstrumentationInfo::set_functional_test(
  self : InstrumentationInfo,
  value : Bool,
) -> Unit {
  f_instrumentation_info__functional_test.set_bool(self.0, value)
}

///|
let f_instrumentation_info__handle_profiling : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"handleProfiling", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#handleProfiling>
pub fn InstrumentationInfo::get_handle_profiling(
  self : InstrumentationInfo,
) -> Bool {
  f_instrumentation_info__handle_profiling.get_bool(self.0)
}

///|
pub fn InstrumentationInfo::set_handle_profiling(
  self : InstrumentationInfo,
  value : Bool,
) -> Unit {
  f_instrumentation_info__handle_profiling.set_bool(self.0, value)
}

///|
let f_instrumentation_info__public_source_dir : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"publicSourceDir", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#publicSourceDir>
pub fn InstrumentationInfo::get_public_source_dir(
  self : InstrumentationInfo,
) -> String? {
  match f_instrumentation_info__public_source_dir.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn InstrumentationInfo::set_public_source_dir(
  self : InstrumentationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_instrumentation_info__public_source_dir.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_instrumentation_info__source_dir : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"sourceDir", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#sourceDir>
pub fn InstrumentationInfo::get_source_dir(
  self : InstrumentationInfo,
) -> String? {
  match f_instrumentation_info__source_dir.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn InstrumentationInfo::set_source_dir(
  self : InstrumentationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_instrumentation_info__source_dir.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_instrumentation_info__split_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"splitNames", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#splitNames>
pub fn InstrumentationInfo::get_split_names(
  self : InstrumentationInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_instrumentation_info__split_names.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn InstrumentationInfo::set_split_names(
  self : InstrumentationInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  f_instrumentation_info__split_names.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_instrumentation_info__split_public_source_dirs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"splitPublicSourceDirs", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#splitPublicSourceDirs>
pub fn InstrumentationInfo::get_split_public_source_dirs(
  self : InstrumentationInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_instrumentation_info__split_public_source_dirs.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn InstrumentationInfo::set_split_public_source_dirs(
  self : InstrumentationInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  f_instrumentation_info__split_public_source_dirs.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_instrumentation_info__split_source_dirs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"splitSourceDirs", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#splitSourceDirs>
pub fn InstrumentationInfo::get_split_source_dirs(
  self : InstrumentationInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_instrumentation_info__split_source_dirs.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn InstrumentationInfo::set_split_source_dirs(
  self : InstrumentationInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  f_instrumentation_info__split_source_dirs.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_instrumentation_info__target_package : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"targetPackage", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#targetPackage>
pub fn InstrumentationInfo::get_target_package(
  self : InstrumentationInfo,
) -> String? {
  match f_instrumentation_info__target_package.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn InstrumentationInfo::set_target_package(
  self : InstrumentationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_instrumentation_info__target_package.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_instrumentation_info__target_processes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstrumentationInfo", b"targetProcesses", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#targetProcesses>
pub fn InstrumentationInfo::get_target_processes(
  self : InstrumentationInfo,
) -> String? {
  match f_instrumentation_info__target_processes.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn InstrumentationInfo::set_target_processes(
  self : InstrumentationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_instrumentation_info__target_processes.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_instrumentation_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstrumentationInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#describeContents()>
pub fn InstrumentationInfo::describe_contents(
  self : InstrumentationInfo,
) -> Int32 {
  let value = m_instrumentation_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_instrumentation_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstrumentationInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#InstrumentationInfo()>
pub fn InstrumentationInfo::new() -> InstrumentationInfo {
  let made = m_instrumentation_info__new.invoke_new_0()
  match made {
    Some(obj) => InstrumentationInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InstrumentationInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instrumentation_info__new_instrumentation_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstrumentationInfo", b"<init>", b"(Landroid/content/pm/InstrumentationInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#InstrumentationInfo(android.content.pm.InstrumentationInfo)>
pub fn[T : IsInstrumentationInfo] InstrumentationInfo::new_instrumentation_info(
  orig : T,
) -> InstrumentationInfo {
  let made = m_instrumentation_info__new_instrumentation_info.invoke_new_obj(
    orig.as_instrumentation_info().as_jobject(),
  )
  match made {
    Some(obj) => InstrumentationInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InstrumentationInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instrumentation_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstrumentationInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#toString()>
pub fn InstrumentationInfo::to_string_(self : InstrumentationInfo) -> String? {
  let value = m_instrumentation_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_instrumentation_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstrumentationInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/InstrumentationInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InstrumentationInfo::write_to_parcel(
  self : InstrumentationInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_instrumentation_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InstrumentationInfo::cast(
  obj : T,
) -> InstrumentationInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] InstrumentationInfo::load_label(
  self : InstrumentationInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  self.as_package_item_info().load_label(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] InstrumentationInfo::load_icon(
  self : InstrumentationInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] InstrumentationInfo::load_unbadged_icon(
  self : InstrumentationInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_unbadged_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] InstrumentationInfo::load_banner(
  self : InstrumentationInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_banner(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] InstrumentationInfo::load_logo(
  self : InstrumentationInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_logo(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] InstrumentationInfo::load_xml_meta_data(
  self : InstrumentationInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  self.as_package_item_info().load_xml_meta_data(pm, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] InstrumentationInfo::dump_front(
  self : InstrumentationInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_package_item_info().dump_front(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] InstrumentationInfo::dump_back(
  self : InstrumentationInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_package_item_info().dump_back(pw, prefix)
}
