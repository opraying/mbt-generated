///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder>
/// java: android.view.inputmethod.TextAppearanceInfo$Builder
pub struct TextAppearanceInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextAppearanceInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextAppearanceInfo_Builder with fn from_jobject(
  obj,
) {
  TextAppearanceInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextAppearanceInfo_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/TextAppearanceInfo$Builder")
}

///|
pub impl Eq for TextAppearanceInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextAppearanceInfo_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextAppearanceInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextAppearanceInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextAppearanceInfo_Builder with Eq::{equal, not_equal}

///|
pub extend TextAppearanceInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend TextAppearanceInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TextAppearanceInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextAppearanceInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextAppearanceInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextAppearanceInfo_Builder {
  fn as_text_appearance_info_builder(Self) -> TextAppearanceInfo_Builder
}

///|
pub impl IsTextAppearanceInfo_Builder for TextAppearanceInfo_Builder with fn as_text_appearance_info_builder(
  self,
) {
  self
}

///|
pub extend TextAppearanceInfo_Builder with IsTextAppearanceInfo_Builder::{
  as_text_appearance_info_builder,
}

///|
pub impl @JavaLang.IsObject for TextAppearanceInfo_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextAppearanceInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_text_appearance_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"build", b"()Landroid/view/inputmethod/TextAppearanceInfo;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#build()>
pub fn TextAppearanceInfo_Builder::build(
  self : TextAppearanceInfo_Builder,
) -> TextAppearanceInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#Builder()>
pub fn TextAppearanceInfo_Builder::new() -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_text_appearance_info_builder__new.invoke_new_0()
  match made {
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TextAppearanceInfo_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_all_caps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setAllCaps", b"(Z)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setAllCaps(boolean)>
pub fn TextAppearanceInfo_Builder::set_all_caps(
  self : TextAppearanceInfo_Builder,
  all_caps : Bool,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_all_caps.borrow_args(1)
  args.set_bool(0, all_caps)
  let value = m_text_appearance_info_builder__set_all_caps.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_all_caps.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_all_caps_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_elegant_text_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setElegantTextHeight",
  b"(Z)Landroid/view/inputmethod/TextAppearanceInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setElegantTextHeight(boolean)>
pub fn TextAppearanceInfo_Builder::set_elegant_text_height(
  self : TextAppearanceInfo_Builder,
  elegant_text_height : Bool,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_elegant_text_height.borrow_args(
    1,
  )
  args.set_bool(0, elegant_text_height)
  let value = m_text_appearance_info_builder__set_elegant_text_height.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_elegant_text_height.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_elegant_text_height_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_fallback_line_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setFallbackLineSpacing",
  b"(Z)Landroid/view/inputmethod/TextAppearanceInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setFallbackLineSpacing(boolean)>
pub fn TextAppearanceInfo_Builder::set_fallback_line_spacing(
  self : TextAppearanceInfo_Builder,
  fallback_line_spacing : Bool,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_fallback_line_spacing.borrow_args(
    1,
  )
  args.set_bool(0, fallback_line_spacing)
  let value = m_text_appearance_info_builder__set_fallback_line_spacing.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_fallback_line_spacing.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_fallback_line_spacing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_font_feature_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setFontFeatureSettings",
  b"(Ljava/lang/String;)Landroid/view/inputmethod/TextAppearanceInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setFontFeatureSettings(java.lang.String)>
pub fn TextAppearanceInfo_Builder::set_font_feature_settings(
  self : TextAppearanceInfo_Builder,
  font_feature_settings : String?,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_font_feature_settings.borrow_args(
    1,
  )
  args.set_string_opt(0, font_feature_settings)
  let value = m_text_appearance_info_builder__set_font_feature_settings.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_appearance_info_builder__set_font_feature_settings.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_font_feature_settings_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setFontVariationSettings",
  b"(Ljava/lang/String;)Landroid/view/inputmethod/TextAppearanceInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setFontVariationSettings(java.lang.String)>
pub fn TextAppearanceInfo_Builder::set_font_variation_settings(
  self : TextAppearanceInfo_Builder,
  font_variation_settings : String?,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_font_variation_settings.borrow_args(
    1,
  )
  args.set_string_opt(0, font_variation_settings)
  let value = m_text_appearance_info_builder__set_font_variation_settings.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_appearance_info_builder__set_font_variation_settings.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_font_variation_settings_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_highlight_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setHighlightTextColor",
  b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setHighlightTextColor(int)>
pub fn TextAppearanceInfo_Builder::set_highlight_text_color(
  self : TextAppearanceInfo_Builder,
  highlight_text_color : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_highlight_text_color.invoke_obj_i32(
    self.0,
    highlight_text_color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_highlight_text_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_hint_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setHintTextColor", b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setHintTextColor(int)>
pub fn TextAppearanceInfo_Builder::set_hint_text_color(
  self : TextAppearanceInfo_Builder,
  hint_text_color : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_hint_text_color.invoke_obj_i32(
    self.0,
    hint_text_color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_hint_text_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setLetterSpacing", b"(F)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setLetterSpacing(float)>
pub fn TextAppearanceInfo_Builder::set_letter_spacing(
  self : TextAppearanceInfo_Builder,
  letter_spacing : Float,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_letter_spacing.borrow_args(1)
  args.set_f32(0, letter_spacing)
  let value = m_text_appearance_info_builder__set_letter_spacing.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_letter_spacing.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_letter_spacing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_line_break_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setLineBreakStyle", b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setLineBreakStyle(int)>
pub fn TextAppearanceInfo_Builder::set_line_break_style(
  self : TextAppearanceInfo_Builder,
  line_break_style : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_line_break_style.invoke_obj_i32(
    self.0,
    line_break_style,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_line_break_style_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_line_break_word_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setLineBreakWordStyle",
  b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setLineBreakWordStyle(int)>
pub fn TextAppearanceInfo_Builder::set_line_break_word_style(
  self : TextAppearanceInfo_Builder,
  line_break_word_style : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_line_break_word_style.invoke_obj_i32(
    self.0,
    line_break_word_style,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_line_break_word_style_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_link_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setLinkTextColor", b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setLinkTextColor(int)>
pub fn TextAppearanceInfo_Builder::set_link_text_color(
  self : TextAppearanceInfo_Builder,
  link_text_color : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_link_text_color.invoke_obj_i32(
    self.0,
    link_text_color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_link_text_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setShadowColor", b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setShadowColor(int)>
pub fn TextAppearanceInfo_Builder::set_shadow_color(
  self : TextAppearanceInfo_Builder,
  shadow_color : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_shadow_color.invoke_obj_i32(
    self.0,
    shadow_color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_shadow_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_shadow_dx : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setShadowDx", b"(F)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setShadowDx(float)>
pub fn TextAppearanceInfo_Builder::set_shadow_dx(
  self : TextAppearanceInfo_Builder,
  shadow_dx : Float,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_shadow_dx.borrow_args(1)
  args.set_f32(0, shadow_dx)
  let value = m_text_appearance_info_builder__set_shadow_dx.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_shadow_dx.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_shadow_dx_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_shadow_dy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setShadowDy", b"(F)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setShadowDy(float)>
pub fn TextAppearanceInfo_Builder::set_shadow_dy(
  self : TextAppearanceInfo_Builder,
  shadow_dy : Float,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_shadow_dy.borrow_args(1)
  args.set_f32(0, shadow_dy)
  let value = m_text_appearance_info_builder__set_shadow_dy.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_shadow_dy.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_shadow_dy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_shadow_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setShadowRadius", b"(F)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setShadowRadius(float)>
pub fn TextAppearanceInfo_Builder::set_shadow_radius(
  self : TextAppearanceInfo_Builder,
  shadow_radius : Float,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_shadow_radius.borrow_args(1)
  args.set_f32(0, shadow_radius)
  let value = m_text_appearance_info_builder__set_shadow_radius.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_shadow_radius.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_shadow_radius_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_system_font_family_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setSystemFontFamilyName",
  b"(Ljava/lang/String;)Landroid/view/inputmethod/TextAppearanceInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setSystemFontFamilyName(java.lang.String)>
pub fn TextAppearanceInfo_Builder::set_system_font_family_name(
  self : TextAppearanceInfo_Builder,
  system_font_family_name : String?,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_system_font_family_name.borrow_args(
    1,
  )
  args.set_string_opt(0, system_font_family_name)
  let value = m_text_appearance_info_builder__set_system_font_family_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_appearance_info_builder__set_system_font_family_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_system_font_family_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setTextColor", b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setTextColor(int)>
pub fn TextAppearanceInfo_Builder::set_text_color(
  self : TextAppearanceInfo_Builder,
  text_color : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_text_color.invoke_obj_i32(
    self.0,
    text_color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_text_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_text_font_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setTextFontWeight", b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setTextFontWeight(int)>
pub fn TextAppearanceInfo_Builder::set_text_font_weight(
  self : TextAppearanceInfo_Builder,
  text_font_weight : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_text_font_weight.invoke_obj_i32(
    self.0,
    text_font_weight,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_text_font_weight_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_text_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setTextLocales", b"(Landroid/os/LocaleList;)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setTextLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] TextAppearanceInfo_Builder::set_text_locales(
  self : TextAppearanceInfo_Builder,
  text_locales : T,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_text_locales.invoke_obj_obj(
    self.0,
    text_locales.as_locale_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_text_locales_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_text_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setTextScaleX", b"(F)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setTextScaleX(float)>
pub fn TextAppearanceInfo_Builder::set_text_scale_x(
  self : TextAppearanceInfo_Builder,
  text_scale_x : Float,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_text_scale_x.borrow_args(1)
  args.set_f32(0, text_scale_x)
  let value = m_text_appearance_info_builder__set_text_scale_x.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_text_scale_x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_text_scale_x_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setTextSize", b"(F)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setTextSize(float)>
pub fn TextAppearanceInfo_Builder::set_text_size(
  self : TextAppearanceInfo_Builder,
  text_size : Float,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_appearance_info_builder__set_text_size.borrow_args(1)
  args.set_f32(0, text_size)
  let value = m_text_appearance_info_builder__set_text_size.invoke_obj(
    self.0,
    args,
  )
  m_text_appearance_info_builder__set_text_size.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_text_size_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info_builder__set_text_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo$Builder", b"setTextStyle", b"(I)Landroid/view/inputmethod/TextAppearanceInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo.Builder#setTextStyle(int)>
pub fn TextAppearanceInfo_Builder::set_text_style(
  self : TextAppearanceInfo_Builder,
  text_style : Int32,
) -> TextAppearanceInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info_builder__set_text_style.invoke_obj_i32(
    self.0,
    text_style,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextAppearanceInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextAppearanceInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo_Builder::set_text_style_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextAppearanceInfo_Builder::cast(
  obj : T,
) -> TextAppearanceInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
