///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo>
/// java: android.view.inputmethod.TextAppearanceInfo
pub struct TextAppearanceInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextAppearanceInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextAppearanceInfo with fn from_jobject(obj) {
  TextAppearanceInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextAppearanceInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/TextAppearanceInfo")
}

///|
pub impl Eq for TextAppearanceInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextAppearanceInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextAppearanceInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextAppearanceInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextAppearanceInfo with Eq::{equal, not_equal}

///|
pub extend TextAppearanceInfo with Hash::{hash_combine, hash}

///|
pub extend TextAppearanceInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for TextAppearanceInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextAppearanceInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextAppearanceInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextAppearanceInfo {
  fn as_text_appearance_info(Self) -> TextAppearanceInfo
}

///|
pub impl IsTextAppearanceInfo for TextAppearanceInfo with fn as_text_appearance_info(
  self,
) {
  self
}

///|
pub extend TextAppearanceInfo with IsTextAppearanceInfo::{
  as_text_appearance_info,
}

///|
pub impl @AndroidOs.IsParcelable for TextAppearanceInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TextAppearanceInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for TextAppearanceInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextAppearanceInfo with @JavaLang.IsObject::{as_object}

///|
let f_text_appearance_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/TextAppearanceInfo;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#CREATOR>
pub fn TextAppearanceInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_text_appearance_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#describeContents()>
pub fn TextAppearanceInfo::describe_contents(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TextAppearanceInfo::equals(
  self : TextAppearanceInfo,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn TextAppearanceInfo::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__font_feature_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getFontFeatureSettings", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getFontFeatureSettings()>
pub fn TextAppearanceInfo::font_feature_settings(
  self : TextAppearanceInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__font_feature_settings.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn TextAppearanceInfo::font_feature_settings_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getFontVariationSettings", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getFontVariationSettings()>
pub fn TextAppearanceInfo::font_variation_settings(
  self : TextAppearanceInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__font_variation_settings.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn TextAppearanceInfo::font_variation_settings_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#hashCode()>
pub fn TextAppearanceInfo::hash_code(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__highlight_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getHighlightTextColor", b"()I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getHighlightTextColor()>
pub fn TextAppearanceInfo::highlight_text_color(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__highlight_text_color.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::highlight_text_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__hint_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getHintTextColor", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getHintTextColor()>
pub fn TextAppearanceInfo::hint_text_color(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__hint_text_color.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::hint_text_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__is_all_caps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"isAllCaps", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#isAllCaps()>
pub fn TextAppearanceInfo::is_all_caps(
  self : TextAppearanceInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__is_all_caps.invoke_bool_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::is_all_caps_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__is_elegant_text_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"isElegantTextHeight", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#isElegantTextHeight()>
pub fn TextAppearanceInfo::is_elegant_text_height(
  self : TextAppearanceInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__is_elegant_text_height.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn TextAppearanceInfo::is_elegant_text_height_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__is_fallback_line_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"isFallbackLineSpacing", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#isFallbackLineSpacing()>
pub fn TextAppearanceInfo::is_fallback_line_spacing(
  self : TextAppearanceInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__is_fallback_line_spacing.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn TextAppearanceInfo::is_fallback_line_spacing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getLetterSpacing", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getLetterSpacing()>
pub fn TextAppearanceInfo::letter_spacing(
  self : TextAppearanceInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__letter_spacing.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::letter_spacing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__line_break_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getLineBreakStyle", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getLineBreakStyle()>
pub fn TextAppearanceInfo::line_break_style(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__line_break_style.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::line_break_style_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__line_break_word_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getLineBreakWordStyle", b"()I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getLineBreakWordStyle()>
pub fn TextAppearanceInfo::line_break_word_style(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__line_break_word_style.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::line_break_word_style_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__link_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getLinkTextColor", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getLinkTextColor()>
pub fn TextAppearanceInfo::link_text_color(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__link_text_color.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::link_text_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getShadowColor", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getShadowColor()>
pub fn TextAppearanceInfo::shadow_color(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__shadow_color.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::shadow_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__shadow_dx : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getShadowDx", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getShadowDx()>
pub fn TextAppearanceInfo::shadow_dx(
  self : TextAppearanceInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__shadow_dx.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::shadow_dx_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__shadow_dy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getShadowDy", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getShadowDy()>
pub fn TextAppearanceInfo::shadow_dy(
  self : TextAppearanceInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__shadow_dy.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::shadow_dy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__shadow_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getShadowRadius", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getShadowRadius()>
pub fn TextAppearanceInfo::shadow_radius(
  self : TextAppearanceInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__shadow_radius.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::shadow_radius_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__system_font_family_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getSystemFontFamilyName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getSystemFontFamilyName()>
pub fn TextAppearanceInfo::system_font_family_name(
  self : TextAppearanceInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__system_font_family_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn TextAppearanceInfo::system_font_family_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getTextColor", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getTextColor()>
pub fn TextAppearanceInfo::text_color(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__text_color.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::text_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__text_font_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getTextFontWeight", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getTextFontWeight()>
pub fn TextAppearanceInfo::text_font_weight(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__text_font_weight.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::text_font_weight_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__text_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getTextLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getTextLocales()>
pub fn TextAppearanceInfo::text_locales(
  self : TextAppearanceInfo,
) -> @AndroidOs.LocaleList raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__text_locales.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
pub fn TextAppearanceInfo::text_locales_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__text_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getTextScaleX", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getTextScaleX()>
pub fn TextAppearanceInfo::text_scale_x(
  self : TextAppearanceInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__text_scale_x.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::text_scale_x_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getTextSize", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getTextSize()>
pub fn TextAppearanceInfo::text_size(
  self : TextAppearanceInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__text_size.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::text_size_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__text_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"getTextStyle", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#getTextStyle()>
pub fn TextAppearanceInfo::text_style(
  self : TextAppearanceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__text_style.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::text_style_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#toString()>
pub fn TextAppearanceInfo::to_string_(
  self : TextAppearanceInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn TextAppearanceInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAppearanceInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAppearanceInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TextAppearanceInfo::write_to_parcel(
  self : TextAppearanceInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_text_appearance_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn TextAppearanceInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextAppearanceInfo::cast(
  obj : T,
) -> TextAppearanceInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
