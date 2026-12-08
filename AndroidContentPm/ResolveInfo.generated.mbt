///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo>
/// java: android.content.pm.ResolveInfo
pub struct ResolveInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResolveInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResolveInfo with fn from_jobject(obj) {
  ResolveInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResolveInfo with fn static_class_name() {
  Some(b"android/content/pm/ResolveInfo")
}

///|
pub impl Eq for ResolveInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResolveInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResolveInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResolveInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResolveInfo with Eq::{equal, not_equal}

///|
pub extend ResolveInfo with Hash::{hash_combine, hash}

///|
pub extend ResolveInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ResolveInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ResolveInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ResolveInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsResolveInfo {
  fn as_resolve_info(Self) -> ResolveInfo
}

///|
pub impl IsResolveInfo for ResolveInfo with fn as_resolve_info(self) {
  self
}

///|
pub extend ResolveInfo with IsResolveInfo::{as_resolve_info}

///|
pub impl @AndroidOs.IsParcelable for ResolveInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ResolveInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ResolveInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResolveInfo with @JavaLang.IsObject::{as_object}

///|
let f_resolve_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ResolveInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#CREATOR>
pub fn ResolveInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_resolve_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_resolve_info__activity_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"activityInfo", b"Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#activityInfo>
pub fn ResolveInfo::get_activity_info(self : ResolveInfo) -> ActivityInfo? {
  match f_resolve_info__activity_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(ActivityInfo::from_jobject(obj))
  }
}

///|
pub fn ResolveInfo::set_activity_info(
  self : ResolveInfo,
  value : ActivityInfo,
) -> Unit {
  f_resolve_info__activity_info.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_resolve_info__filter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"filter", b"Landroid/content/IntentFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#filter>
pub fn ResolveInfo::get_filter(
  self : ResolveInfo,
) -> @AndroidContent.IntentFilter? {
  match f_resolve_info__filter.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.IntentFilter::from_jobject(obj))
  }
}

///|
pub fn ResolveInfo::set_filter(
  self : ResolveInfo,
  value : @AndroidContent.IntentFilter,
) -> Unit {
  f_resolve_info__filter.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_resolve_info__icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"icon", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#icon>
pub fn ResolveInfo::get_icon(self : ResolveInfo) -> Int32 {
  f_resolve_info__icon.get_i32(self.0)
}

///|
pub fn ResolveInfo::set_icon(self : ResolveInfo, value : Int32) -> Unit {
  f_resolve_info__icon.set_i32(self.0, value)
}

///|
let f_resolve_info__is_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"isDefault", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#isDefault>
pub fn ResolveInfo::get_is_default(self : ResolveInfo) -> Bool {
  f_resolve_info__is_default.get_bool(self.0)
}

///|
pub fn ResolveInfo::set_is_default(self : ResolveInfo, value : Bool) -> Unit {
  f_resolve_info__is_default.set_bool(self.0, value)
}

///|
let f_resolve_info__is_instant_app_available : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"isInstantAppAvailable", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#isInstantAppAvailable>
pub fn ResolveInfo::get_is_instant_app_available(self : ResolveInfo) -> Bool {
  f_resolve_info__is_instant_app_available.get_bool(self.0)
}

///|
pub fn ResolveInfo::set_is_instant_app_available(
  self : ResolveInfo,
  value : Bool,
) -> Unit {
  f_resolve_info__is_instant_app_available.set_bool(self.0, value)
}

///|
let f_resolve_info__label_res : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"labelRes", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#labelRes>
pub fn ResolveInfo::get_label_res(self : ResolveInfo) -> Int32 {
  f_resolve_info__label_res.get_i32(self.0)
}

///|
pub fn ResolveInfo::set_label_res(self : ResolveInfo, value : Int32) -> Unit {
  f_resolve_info__label_res.set_i32(self.0, value)
}

///|
let f_resolve_info__match : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"match", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#match>
pub fn ResolveInfo::get_match(self : ResolveInfo) -> Int32 {
  f_resolve_info__match.get_i32(self.0)
}

///|
pub fn ResolveInfo::set_match(self : ResolveInfo, value : Int32) -> Unit {
  f_resolve_info__match.set_i32(self.0, value)
}

///|
let f_resolve_info__non_localized_label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"nonLocalizedLabel", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#nonLocalizedLabel>
pub fn ResolveInfo::get_non_localized_label(
  self : ResolveInfo,
) -> @JavaLang.CharSequence? {
  match f_resolve_info__non_localized_label.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn ResolveInfo::set_non_localized_label(
  self : ResolveInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_resolve_info__non_localized_label.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_resolve_info__preferred_order : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"preferredOrder", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#preferredOrder>
pub fn ResolveInfo::get_preferred_order(self : ResolveInfo) -> Int32 {
  f_resolve_info__preferred_order.get_i32(self.0)
}

///|
pub fn ResolveInfo::set_preferred_order(
  self : ResolveInfo,
  value : Int32,
) -> Unit {
  f_resolve_info__preferred_order.set_i32(self.0, value)
}

///|
let f_resolve_info__priority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"priority", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#priority>
pub fn ResolveInfo::get_priority(self : ResolveInfo) -> Int32 {
  f_resolve_info__priority.get_i32(self.0)
}

///|
pub fn ResolveInfo::set_priority(self : ResolveInfo, value : Int32) -> Unit {
  f_resolve_info__priority.set_i32(self.0, value)
}

///|
let f_resolve_info__provider_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"providerInfo", b"Landroid/content/pm/ProviderInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#providerInfo>
pub fn ResolveInfo::get_provider_info(self : ResolveInfo) -> ProviderInfo? {
  match f_resolve_info__provider_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(ProviderInfo::from_jobject(obj))
  }
}

///|
pub fn ResolveInfo::set_provider_info(
  self : ResolveInfo,
  value : ProviderInfo,
) -> Unit {
  f_resolve_info__provider_info.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_resolve_info__resolve_package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"resolvePackageName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#resolvePackageName>
pub fn ResolveInfo::get_resolve_package_name(self : ResolveInfo) -> String? {
  match f_resolve_info__resolve_package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ResolveInfo::set_resolve_package_name(
  self : ResolveInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_resolve_info__resolve_package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_resolve_info__service_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"serviceInfo", b"Landroid/content/pm/ServiceInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#serviceInfo>
pub fn ResolveInfo::get_service_info(self : ResolveInfo) -> ServiceInfo? {
  match f_resolve_info__service_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(ServiceInfo::from_jobject(obj))
  }
}

///|
pub fn ResolveInfo::set_service_info(
  self : ResolveInfo,
  value : ServiceInfo,
) -> Unit {
  f_resolve_info__service_info.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_resolve_info__specific_index : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ResolveInfo", b"specificIndex", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#specificIndex>
pub fn ResolveInfo::get_specific_index(self : ResolveInfo) -> Int32 {
  f_resolve_info__specific_index.get_i32(self.0)
}

///|
pub fn ResolveInfo::set_specific_index(
  self : ResolveInfo,
  value : Int32,
) -> Unit {
  f_resolve_info__specific_index.set_i32(self.0, value)
}

///|
let m_resolve_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#describeContents()>
pub fn ResolveInfo::describe_contents(self : ResolveInfo) -> Int32 {
  let value = m_resolve_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_resolve_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ResolveInfo::dump(
  self : ResolveInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_resolve_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_resolve_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_resolve_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_resolve_info__icon_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"getIconResource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#getIconResource()>
pub fn ResolveInfo::icon_resource(self : ResolveInfo) -> Int32 {
  let value = m_resolve_info__icon_resource.invoke_i32_0(self.0)
  value
}

///|
let m_resolve_info__is_cross_profile_intent_forwarder_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"isCrossProfileIntentForwarderActivity", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#isCrossProfileIntentForwarderActivity()>
pub fn ResolveInfo::is_cross_profile_intent_forwarder_activity(
  self : ResolveInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_resolve_info__is_cross_profile_intent_forwarder_activity.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ResolveInfo::is_cross_profile_intent_forwarder_activity_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_resolve_info__load_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"loadIcon", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ResolveInfo::load_icon(
  self : ResolveInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_resolve_info__load_icon.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_resolve_info__load_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"loadLabel", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ResolveInfo::load_label(
  self : ResolveInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  let value = m_resolve_info__load_label.invoke_obj_obj(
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
let m_resolve_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#ResolveInfo()>
pub fn ResolveInfo::new() -> ResolveInfo {
  let made = m_resolve_info__new.invoke_new_0()
  match made {
    Some(obj) => ResolveInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResolveInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resolve_info__new_resolve_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"<init>", b"(Landroid/content/pm/ResolveInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#ResolveInfo(android.content.pm.ResolveInfo)>
pub fn[T : IsResolveInfo] ResolveInfo::new_resolve_info(
  orig : T,
) -> ResolveInfo {
  let made = m_resolve_info__new_resolve_info.invoke_new_obj(
    orig.as_resolve_info().as_jobject(),
  )
  match made {
    Some(obj) => ResolveInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResolveInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resolve_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#toString()>
pub fn ResolveInfo::to_string_(self : ResolveInfo) -> String? {
  let value = m_resolve_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_resolve_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ResolveInfo::write_to_parcel(
  self : ResolveInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_resolve_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ResolveInfo::cast(obj : T) -> ResolveInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
