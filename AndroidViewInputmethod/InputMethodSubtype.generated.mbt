///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype>
/// java: android.view.inputmethod.InputMethodSubtype
pub struct InputMethodSubtype(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMethodSubtype with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMethodSubtype with fn from_jobject(obj) {
  InputMethodSubtype(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMethodSubtype with fn static_class_name() {
  Some(b"android/view/inputmethod/InputMethodSubtype")
}

///|
pub impl Eq for InputMethodSubtype with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMethodSubtype with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMethodSubtype with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMethodSubtype with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMethodSubtype with Eq::{equal, not_equal}

///|
pub extend InputMethodSubtype with Hash::{hash_combine, hash}

///|
pub extend InputMethodSubtype with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMethodSubtype with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMethodSubtype",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMethodSubtype with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMethodSubtype {
  fn as_input_method_subtype(Self) -> InputMethodSubtype
}

///|
pub impl IsInputMethodSubtype for InputMethodSubtype with fn as_input_method_subtype(
  self,
) {
  self
}

///|
pub extend InputMethodSubtype with IsInputMethodSubtype::{
  as_input_method_subtype,
}

///|
pub impl @AndroidOs.IsParcelable for InputMethodSubtype with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InputMethodSubtype with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InputMethodSubtype with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMethodSubtype with @JavaLang.IsObject::{as_object}

///|
let f_input_method_subtype__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InputMethodSubtype;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#CREATOR>
pub fn InputMethodSubtype::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_input_method_subtype__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_input_method_subtype__contains_extra_value_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"containsExtraValueKey", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#containsExtraValueKey(java.lang.String)>
pub fn InputMethodSubtype::contains_extra_value_key(
  self : InputMethodSubtype,
  key : String,
) -> Bool {
  let args = m_input_method_subtype__contains_extra_value_key.borrow_args(1)
  args.set_string(0, key)
  let value = m_input_method_subtype__contains_extra_value_key.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_subtype__contains_extra_value_key.release_args()
  value
}

///|
let m_input_method_subtype__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#describeContents()>
pub fn InputMethodSubtype::describe_contents(
  self : InputMethodSubtype,
) -> Int32 {
  let value = m_input_method_subtype__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_input_method_subtype__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InputMethodSubtype::equals(
  self : InputMethodSubtype,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_input_method_subtype__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_input_method_subtype__extra_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getExtraValue", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getExtraValue()>
pub fn InputMethodSubtype::extra_value(self : InputMethodSubtype) -> String? {
  let value = m_input_method_subtype__extra_value.invoke_string_0(self.0)
  value
}

///|
let m_input_method_subtype__get_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getDisplayName", b"(Landroid/content/Context;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getDisplayName(android.content.Context,%20java.lang.String,%20android.content.pm.ApplicationInfo)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContentPm.IsApplicationInfo] InputMethodSubtype::get_display_name(
  self : InputMethodSubtype,
  context : T0,
  package_name : String,
  app_info : T2,
) -> @JavaLang.CharSequence {
  let args = m_input_method_subtype__get_display_name.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  let held2 = app_info.as_application_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_input_method_subtype__get_display_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_input_method_subtype__get_display_name.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_input_method_subtype__get_extra_value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getExtraValueOf", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getExtraValueOf(java.lang.String)>
pub fn InputMethodSubtype::get_extra_value_of(
  self : InputMethodSubtype,
  key : String,
) -> String? {
  let args = m_input_method_subtype__get_extra_value_of.borrow_args(1)
  args.set_string(0, key)
  let value = m_input_method_subtype__get_extra_value_of.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_subtype__get_extra_value_of.release_args()
  value
}

///|
let m_input_method_subtype__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#hashCode()>
pub fn InputMethodSubtype::hash_code(self : InputMethodSubtype) -> Int32 {
  let value = m_input_method_subtype__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_input_method_subtype__icon_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getIconResId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getIconResId()>
pub fn InputMethodSubtype::icon_res_id(self : InputMethodSubtype) -> Int32 {
  let value = m_input_method_subtype__icon_res_id.invoke_i32_0(self.0)
  value
}

///|
let m_input_method_subtype__is_ascii_capable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"isAsciiCapable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#isAsciiCapable()>
pub fn InputMethodSubtype::is_ascii_capable(self : InputMethodSubtype) -> Bool {
  let value = m_input_method_subtype__is_ascii_capable.invoke_bool_0(self.0)
  value
}

///|
let m_input_method_subtype__is_auxiliary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"isAuxiliary", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#isAuxiliary()>
pub fn InputMethodSubtype::is_auxiliary(self : InputMethodSubtype) -> Bool {
  let value = m_input_method_subtype__is_auxiliary.invoke_bool_0(self.0)
  value
}

///|
let m_input_method_subtype__language_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getLanguageTag", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getLanguageTag()>
pub fn InputMethodSubtype::language_tag(self : InputMethodSubtype) -> String {
  let value = m_input_method_subtype__language_tag.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_input_method_subtype__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getLocale", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getLocale()>
pub fn InputMethodSubtype::locale(self : InputMethodSubtype) -> String {
  let value = m_input_method_subtype__locale.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_input_method_subtype__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getMode", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getMode()>
pub fn InputMethodSubtype::mode(self : InputMethodSubtype) -> String? {
  let value = m_input_method_subtype__mode.invoke_string_0(self.0)
  value
}

///|
let m_input_method_subtype__name_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getNameOverride", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getNameOverride()>
pub fn InputMethodSubtype::name_override(
  self : InputMethodSubtype,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_input_method_subtype__name_override.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn InputMethodSubtype::name_override_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_subtype__name_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getNameResId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getNameResId()>
pub fn InputMethodSubtype::name_res_id(self : InputMethodSubtype) -> Int32 {
  let value = m_input_method_subtype__name_res_id.invoke_i32_0(self.0)
  value
}

///|
let m_input_method_subtype__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"<init>", b"(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#InputMethodSubtype(int,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20boolean,%20boolean)>
pub fn InputMethodSubtype::new(
  name_id : Int32,
  icon_id : Int32,
  locale : String,
  mode : String,
  extra_value : String,
  is_auxiliary : Bool,
  overrides_implicitly_enabled_subtype : Bool,
) -> InputMethodSubtype {
  let args = m_input_method_subtype__new.borrow_args(7)
  args.set_i32(0, name_id)
  args.set_i32(1, icon_id)
  args.set_string(2, locale)
  args.set_string(3, mode)
  args.set_string(4, extra_value)
  args.set_bool(5, is_auxiliary)
  args.set_bool(6, overrides_implicitly_enabled_subtype)
  let made = m_input_method_subtype__new.invoke_new(args)
  args.drop_locals()
  m_input_method_subtype__new.release_args()
  match made {
    Some(obj) => InputMethodSubtype::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_method_subtype__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"<init>", b"(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZI)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#InputMethodSubtype(int,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20boolean,%20boolean,%20int)>
pub fn InputMethodSubtype::new_int(
  name_id : Int32,
  icon_id : Int32,
  locale : String,
  mode : String,
  extra_value : String,
  is_auxiliary : Bool,
  overrides_implicitly_enabled_subtype : Bool,
  id : Int32,
) -> InputMethodSubtype {
  let args = m_input_method_subtype__new_int.borrow_args(8)
  args.set_i32(0, name_id)
  args.set_i32(1, icon_id)
  args.set_string(2, locale)
  args.set_string(3, mode)
  args.set_string(4, extra_value)
  args.set_bool(5, is_auxiliary)
  args.set_bool(6, overrides_implicitly_enabled_subtype)
  args.set_i32(7, id)
  let made = m_input_method_subtype__new_int.invoke_new(args)
  args.drop_locals()
  m_input_method_subtype__new_int.release_args()
  match made {
    Some(obj) => InputMethodSubtype::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_method_subtype__overrides_implicitly_enabled_subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"overridesImplicitlyEnabledSubtype",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#overridesImplicitlyEnabledSubtype()>
pub fn InputMethodSubtype::overrides_implicitly_enabled_subtype(
  self : InputMethodSubtype,
) -> Bool {
  let value = m_input_method_subtype__overrides_implicitly_enabled_subtype.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_input_method_subtype__physical_keyboard_hint_language_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getPhysicalKeyboardHintLanguageTag",
  b"()Landroid/icu/util/ULocale;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getPhysicalKeyboardHintLanguageTag()>
pub fn InputMethodSubtype::physical_keyboard_hint_language_tag(
  self : InputMethodSubtype,
) -> @AndroidIcuUtil.ULocale? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_input_method_subtype__physical_keyboard_hint_language_tag.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
pub fn InputMethodSubtype::physical_keyboard_hint_language_tag_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_subtype__physical_keyboard_hint_layout_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"getPhysicalKeyboardHintLayoutType",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#getPhysicalKeyboardHintLayoutType()>
pub fn InputMethodSubtype::physical_keyboard_hint_layout_type(
  self : InputMethodSubtype,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_input_method_subtype__physical_keyboard_hint_layout_type.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn InputMethodSubtype::physical_keyboard_hint_layout_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_subtype__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InputMethodSubtype::write_to_parcel(
  self : InputMethodSubtype,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_input_method_subtype__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMethodSubtype::cast(
  obj : T,
) -> InputMethodSubtype? {
  @JniRuntime.cast(obj.as_jobject())
}
