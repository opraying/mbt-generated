///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo>
/// java: android.view.inputmethod.InputMethodInfo
pub struct InputMethodInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMethodInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMethodInfo with fn from_jobject(obj) {
  InputMethodInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMethodInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/InputMethodInfo")
}

///|
pub impl Eq for InputMethodInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMethodInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMethodInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMethodInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMethodInfo with Eq::{equal, not_equal}

///|
pub extend InputMethodInfo with Hash::{hash_combine, hash}

///|
pub extend InputMethodInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMethodInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMethodInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMethodInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMethodInfo {
  fn as_input_method_info(Self) -> InputMethodInfo
}

///|
pub impl IsInputMethodInfo for InputMethodInfo with fn as_input_method_info(
  self,
) {
  self
}

///|
pub extend InputMethodInfo with IsInputMethodInfo::{as_input_method_info}

///|
pub impl @AndroidOs.IsParcelable for InputMethodInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InputMethodInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InputMethodInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMethodInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#ACTION_STYLUS_HANDWRITING_SETTINGS>
pub const InputMethodInfo_ACTION_STYLUS_HANDWRITING_SETTINGS : String = "android.view.inputmethod.action.STYLUS_HANDWRITING_SETTINGS"

///|
let f_input_method_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InputMethodInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#CREATOR>
pub fn InputMethodInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_input_method_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_input_method_info__component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getComponent", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getComponent()>
pub fn InputMethodInfo::component(
  self : InputMethodInfo,
) -> @AndroidContent.ComponentName? {
  let value = m_input_method_info__component.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_input_method_info__config_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getConfigChanges", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getConfigChanges()>
pub fn InputMethodInfo::config_changes(
  self : InputMethodInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_method_info__config_changes.invoke_i32_0(self.0)
  value
}

///|
pub fn InputMethodInfo::config_changes_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_method_info__create_stylus_handwriting_settings_activity_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"createStylusHandwritingSettingsActivityIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#createStylusHandwritingSettingsActivityIntent()>
pub fn InputMethodInfo::create_stylus_handwriting_settings_activity_intent(
  self : InputMethodInfo,
) -> @AndroidContent.Intent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_input_method_info__create_stylus_handwriting_settings_activity_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
pub fn InputMethodInfo::create_stylus_handwriting_settings_activity_intent_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#describeContents()>
pub fn InputMethodInfo::describe_contents(self : InputMethodInfo) -> Int32 {
  let value = m_input_method_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_input_method_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] InputMethodInfo::dump(
  self : InputMethodInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_input_method_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_input_method_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_input_method_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_input_method_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InputMethodInfo::equals(
  self : InputMethodInfo,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_input_method_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_input_method_info__get_is_default_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getIsDefaultResourceId", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getIsDefaultResourceId()>
pub fn InputMethodInfo::get_is_default_resource_id(
  self : InputMethodInfo,
) -> Int32 {
  let value = m_input_method_info__get_is_default_resource_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_input_method_info__get_subtype_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getSubtypeAt", b"(I)Landroid/view/inputmethod/InputMethodSubtype;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getSubtypeAt(int)>
pub fn InputMethodInfo::get_subtype_at(
  self : InputMethodInfo,
  index : Int32,
) -> InputMethodSubtype? {
  let value = m_input_method_info__get_subtype_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(InputMethodSubtype::from_jobject(obj))
  }
}

///|
let m_input_method_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#hashCode()>
pub fn InputMethodInfo::hash_code(self : InputMethodInfo) -> Int32 {
  let value = m_input_method_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_input_method_info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getId", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getId()>
pub fn InputMethodInfo::id(self : InputMethodInfo) -> String? {
  let value = m_input_method_info__id.invoke_string_0(self.0)
  value
}

///|
let m_input_method_info__load_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"loadIcon", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] InputMethodInfo::load_icon(
  self : InputMethodInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_input_method_info__load_icon.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_input_method_info__load_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"loadLabel", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] InputMethodInfo::load_label(
  self : InputMethodInfo,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_input_method_info__load_label.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_input_method_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"<init>", b"(Landroid/content/Context;Landroid/content/pm/ResolveInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#InputMethodInfo(android.content.Context,%20android.content.pm.ResolveInfo)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentPm.IsResolveInfo] InputMethodInfo::new(
  context : T0,
  service : T1,
) -> InputMethodInfo raise @JniRuntime.JniError {
  let args = m_input_method_info__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = service.as_resolve_info().as_jobject()
  args.set_obj(1, held1)
  let made = m_input_method_info__new.invoke_new(args)
  m_input_method_info__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InputMethodInfo::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_input_method_info__new_string_string_char_sequence_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#InputMethodInfo(java.lang.String,%20java.lang.String,%20java.lang.CharSequence,%20java.lang.String)>
pub fn[T : @JavaLang.ToCharSequence] InputMethodInfo::new_string_string_char_sequence_string(
  package_name : String,
  class_name : String,
  label : T,
  settings_activity : String,
) -> InputMethodInfo {
  let args = m_input_method_info__new_string_string_char_sequence_string.borrow_args(
    4,
  )
  args.set_string(0, package_name)
  args.set_string(1, class_name)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  args.set_string(3, settings_activity)
  let made = m_input_method_info__new_string_string_char_sequence_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_input_method_info__new_string_string_char_sequence_string.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => InputMethodInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputMethodInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_method_info__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getPackageName()>
pub fn InputMethodInfo::package_name(self : InputMethodInfo) -> String? {
  let value = m_input_method_info__package_name.invoke_string_0(self.0)
  value
}

///|
let m_input_method_info__service_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getServiceInfo", b"()Landroid/content/pm/ServiceInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getServiceInfo()>
pub fn InputMethodInfo::service_info(
  self : InputMethodInfo,
) -> @AndroidContentPm.ServiceInfo? {
  let value = m_input_method_info__service_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentPm.ServiceInfo::from_jobject(obj))
  }
}

///|
let m_input_method_info__service_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getServiceName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getServiceName()>
pub fn InputMethodInfo::service_name(self : InputMethodInfo) -> String? {
  let value = m_input_method_info__service_name.invoke_string_0(self.0)
  value
}

///|
let m_input_method_info__settings_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getSettingsActivity", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getSettingsActivity()>
pub fn InputMethodInfo::settings_activity(self : InputMethodInfo) -> String? {
  let value = m_input_method_info__settings_activity.invoke_string_0(self.0)
  value
}

///|
let m_input_method_info__should_show_in_input_method_picker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"shouldShowInInputMethodPicker",
  b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#shouldShowInInputMethodPicker()>
pub fn InputMethodInfo::should_show_in_input_method_picker(
  self : InputMethodInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_method_info__should_show_in_input_method_picker.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn InputMethodInfo::should_show_in_input_method_picker_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_method_info__subtype_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"getSubtypeCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#getSubtypeCount()>
pub fn InputMethodInfo::subtype_count(self : InputMethodInfo) -> Int32 {
  let value = m_input_method_info__subtype_count.invoke_i32_0(self.0)
  value
}

///|
let m_input_method_info__supports_connectionless_stylus_handwriting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"supportsConnectionlessStylusHandwriting",
  b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#supportsConnectionlessStylusHandwriting()>
pub fn InputMethodInfo::supports_connectionless_stylus_handwriting(
  self : InputMethodInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_input_method_info__supports_connectionless_stylus_handwriting.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn InputMethodInfo::supports_connectionless_stylus_handwriting_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_input_method_info__supports_stylus_handwriting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"supportsStylusHandwriting", b"()Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#supportsStylusHandwriting()>
pub fn InputMethodInfo::supports_stylus_handwriting(
  self : InputMethodInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_input_method_info__supports_stylus_handwriting.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn InputMethodInfo::supports_stylus_handwriting_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_method_info__suppresses_spell_checker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"suppressesSpellChecker", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#suppressesSpellChecker()>
pub fn InputMethodInfo::suppresses_spell_checker(
  self : InputMethodInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_method_info__suppresses_spell_checker.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn InputMethodInfo::suppresses_spell_checker_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_method_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#toString()>
pub fn InputMethodInfo::to_string_(self : InputMethodInfo) -> String? {
  let value = m_input_method_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_input_method_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InputMethodInfo::write_to_parcel(
  self : InputMethodInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_input_method_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMethodInfo::cast(
  obj : T,
) -> InputMethodInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
