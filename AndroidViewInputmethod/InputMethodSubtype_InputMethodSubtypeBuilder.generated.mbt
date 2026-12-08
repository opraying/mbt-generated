///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder>
/// java: android.view.inputmethod.InputMethodSubtype$InputMethodSubtypeBuilder
pub struct InputMethodSubtype_InputMethodSubtypeBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMethodSubtype_InputMethodSubtypeBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMethodSubtype_InputMethodSubtypeBuilder with fn from_jobject(
  obj,
) {
  InputMethodSubtype_InputMethodSubtypeBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMethodSubtype_InputMethodSubtypeBuilder with fn static_class_name() {
  Some(b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder")
}

///|
pub impl Eq for InputMethodSubtype_InputMethodSubtypeBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for InputMethodSubtype_InputMethodSubtypeBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMethodSubtype_InputMethodSubtypeBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMethodSubtype_InputMethodSubtypeBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMethodSubtype_InputMethodSubtypeBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend InputMethodSubtype_InputMethodSubtypeBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend InputMethodSubtype_InputMethodSubtypeBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for InputMethodSubtype_InputMethodSubtypeBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "InputMethodSubtype_InputMethodSubtypeBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMethodSubtype_InputMethodSubtypeBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsInputMethodSubtype_InputMethodSubtypeBuilder {
  fn as_input_method_subtype_input_method_subtype_builder(Self) -> InputMethodSubtype_InputMethodSubtypeBuilder
}

///|
pub impl IsInputMethodSubtype_InputMethodSubtypeBuilder for InputMethodSubtype_InputMethodSubtypeBuilder with fn as_input_method_subtype_input_method_subtype_builder(
  self,
) {
  self
}

///|
pub extend InputMethodSubtype_InputMethodSubtypeBuilder with IsInputMethodSubtype_InputMethodSubtypeBuilder::{
  as_input_method_subtype_input_method_subtype_builder,
}

///|
pub impl @JavaLang.IsObject for InputMethodSubtype_InputMethodSubtypeBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMethodSubtype_InputMethodSubtypeBuilder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_input_method_subtype_input_method_subtype_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"build",
  b"()Landroid/view/inputmethod/InputMethodSubtype;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#build()>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::build(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
) -> InputMethodSubtype? {
  let value = m_input_method_subtype_input_method_subtype_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(InputMethodSubtype::from_jobject(obj))
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#InputMethodSubtypeBuilder()>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::new() -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let made = m_input_method_subtype_input_method_subtype_builder__new.invoke_new_0()
  match made {
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_is_ascii_capable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setIsAsciiCapable",
  b"(Z)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setIsAsciiCapable(boolean)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_is_ascii_capable(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  is_ascii_capable : Bool,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let args = m_input_method_subtype_input_method_subtype_builder__set_is_ascii_capable.borrow_args(
    1,
  )
  args.set_bool(0, is_ascii_capable)
  let value = m_input_method_subtype_input_method_subtype_builder__set_is_ascii_capable.invoke_obj(
    self.0,
    args,
  )
  m_input_method_subtype_input_method_subtype_builder__set_is_ascii_capable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_is_auxiliary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setIsAuxiliary",
  b"(Z)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setIsAuxiliary(boolean)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_is_auxiliary(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  is_auxiliary : Bool,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let args = m_input_method_subtype_input_method_subtype_builder__set_is_auxiliary.borrow_args(
    1,
  )
  args.set_bool(0, is_auxiliary)
  let value = m_input_method_subtype_input_method_subtype_builder__set_is_auxiliary.invoke_obj(
    self.0,
    args,
  )
  m_input_method_subtype_input_method_subtype_builder__set_is_auxiliary.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_language_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setLanguageTag",
  b"(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setLanguageTag(java.lang.String)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_language_tag(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  language_tag : String,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let args = m_input_method_subtype_input_method_subtype_builder__set_language_tag.borrow_args(
    1,
  )
  args.set_string(0, language_tag)
  let value = m_input_method_subtype_input_method_subtype_builder__set_language_tag.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_subtype_input_method_subtype_builder__set_language_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_overrides_implicitly_enabled_subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setOverridesImplicitlyEnabledSubtype",
  b"(Z)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setOverridesImplicitlyEnabledSubtype(boolean)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_overrides_implicitly_enabled_subtype(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  overrides_implicitly_enabled_subtype : Bool,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let args = m_input_method_subtype_input_method_subtype_builder__set_overrides_implicitly_enabled_subtype.borrow_args(
    1,
  )
  args.set_bool(0, overrides_implicitly_enabled_subtype)
  let value = m_input_method_subtype_input_method_subtype_builder__set_overrides_implicitly_enabled_subtype.invoke_obj(
    self.0,
    args,
  )
  m_input_method_subtype_input_method_subtype_builder__set_overrides_implicitly_enabled_subtype.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_physical_keyboard_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setPhysicalKeyboardHint",
  b"(Landroid/icu/util/ULocale;Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setPhysicalKeyboardHint(android.icu.util.ULocale,%20java.lang.String)>
pub fn[T : @AndroidIcuUtil.IsULocale] InputMethodSubtype_InputMethodSubtypeBuilder::set_physical_keyboard_hint(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  language_tag : T?,
  layout_type : String,
) -> InputMethodSubtype_InputMethodSubtypeBuilder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_input_method_subtype_input_method_subtype_builder__set_physical_keyboard_hint.borrow_args(
    2,
  )
  let held0 = match language_tag {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_u_locale().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, layout_type)
  let value = m_input_method_subtype_input_method_subtype_builder__set_physical_keyboard_hint.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_subtype_input_method_subtype_builder__set_physical_keyboard_hint.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_physical_keyboard_hint_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_subtype_extra_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setSubtypeExtraValue",
  b"(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setSubtypeExtraValue(java.lang.String)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_subtype_extra_value(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  subtype_extra_value : String,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let args = m_input_method_subtype_input_method_subtype_builder__set_subtype_extra_value.borrow_args(
    1,
  )
  args.set_string(0, subtype_extra_value)
  let value = m_input_method_subtype_input_method_subtype_builder__set_subtype_extra_value.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_subtype_input_method_subtype_builder__set_subtype_extra_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_subtype_icon_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setSubtypeIconResId",
  b"(I)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setSubtypeIconResId(int)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_subtype_icon_res_id(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  subtype_icon_res_id : Int32,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let value = m_input_method_subtype_input_method_subtype_builder__set_subtype_icon_res_id.invoke_obj_i32(
    self.0,
    subtype_icon_res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_subtype_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setSubtypeId",
  b"(I)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setSubtypeId(int)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_subtype_id(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  subtype_id : Int32,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let value = m_input_method_subtype_input_method_subtype_builder__set_subtype_id.invoke_obj_i32(
    self.0,
    subtype_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_subtype_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setSubtypeLocale",
  b"(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setSubtypeLocale(java.lang.String)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_subtype_locale(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  subtype_locale : String,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let args = m_input_method_subtype_input_method_subtype_builder__set_subtype_locale.borrow_args(
    1,
  )
  args.set_string(0, subtype_locale)
  let value = m_input_method_subtype_input_method_subtype_builder__set_subtype_locale.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_subtype_input_method_subtype_builder__set_subtype_locale.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_subtype_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setSubtypeMode",
  b"(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setSubtypeMode(java.lang.String)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_subtype_mode(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  subtype_mode : String,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let args = m_input_method_subtype_input_method_subtype_builder__set_subtype_mode.borrow_args(
    1,
  )
  args.set_string(0, subtype_mode)
  let value = m_input_method_subtype_input_method_subtype_builder__set_subtype_mode.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_method_subtype_input_method_subtype_builder__set_subtype_mode.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_subtype_name_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setSubtypeNameOverride",
  b"(Ljava/lang/CharSequence;)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setSubtypeNameOverride(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] InputMethodSubtype_InputMethodSubtypeBuilder::set_subtype_name_override(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  name_override : T,
) -> InputMethodSubtype_InputMethodSubtypeBuilder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_input_method_subtype_input_method_subtype_builder__set_subtype_name_override.invoke_obj_obj(
    self.0,
    name_override.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_subtype_name_override_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_method_subtype_input_method_subtype_builder__set_subtype_name_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder", b"setSubtypeNameResId",
  b"(I)Landroid/view/inputmethod/InputMethodSubtype$InputMethodSubtypeBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSubtype.InputMethodSubtypeBuilder#setSubtypeNameResId(int)>
pub fn InputMethodSubtype_InputMethodSubtypeBuilder::set_subtype_name_res_id(
  self : InputMethodSubtype_InputMethodSubtypeBuilder,
  subtype_name_res_id : Int32,
) -> InputMethodSubtype_InputMethodSubtypeBuilder {
  let value = m_input_method_subtype_input_method_subtype_builder__set_subtype_name_res_id.invoke_obj_i32(
    self.0,
    subtype_name_res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => InputMethodSubtype_InputMethodSubtypeBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMethodSubtype_InputMethodSubtypeBuilder::cast(
  obj : T,
) -> InputMethodSubtype_InputMethodSubtypeBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
