///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan>
/// java: android.text.style.TextAppearanceSpan
pub struct TextAppearanceSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextAppearanceSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextAppearanceSpan with fn from_jobject(obj) {
  TextAppearanceSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextAppearanceSpan with fn static_class_name() {
  Some(b"android/text/style/TextAppearanceSpan")
}

///|
pub impl Eq for TextAppearanceSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextAppearanceSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextAppearanceSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextAppearanceSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextAppearanceSpan with Eq::{equal, not_equal}

///|
pub extend TextAppearanceSpan with Hash::{hash_combine, hash}

///|
pub extend TextAppearanceSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for TextAppearanceSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextAppearanceSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextAppearanceSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextAppearanceSpan {
  fn as_text_appearance_span(Self) -> TextAppearanceSpan
}

///|
pub impl IsTextAppearanceSpan for TextAppearanceSpan with fn as_text_appearance_span(
  self,
) {
  self
}

///|
pub extend TextAppearanceSpan with IsTextAppearanceSpan::{
  as_text_appearance_span,
}

///|
pub impl @AndroidOs.IsParcelable for TextAppearanceSpan with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TextAppearanceSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for TextAppearanceSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend TextAppearanceSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for TextAppearanceSpan with fn as_character_style(
  self,
) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend TextAppearanceSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for TextAppearanceSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend TextAppearanceSpan with IsMetricAffectingSpan::{
  as_metric_affecting_span,
}

///|
pub impl IsUpdateAppearance for TextAppearanceSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend TextAppearanceSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for TextAppearanceSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend TextAppearanceSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for TextAppearanceSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextAppearanceSpan with @JavaLang.IsObject::{as_object}

///|
let m_text_appearance_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#describeContents()>
pub fn TextAppearanceSpan::describe_contents(
  self : TextAppearanceSpan,
) -> Int32 {
  let value = m_text_appearance_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_text_appearance_span__family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getFamily", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getFamily()>
pub fn TextAppearanceSpan::family(self : TextAppearanceSpan) -> String? {
  let value = m_text_appearance_span__family.invoke_string_0(self.0)
  value
}

///|
let m_text_appearance_span__font_feature_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getFontFeatureSettings", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getFontFeatureSettings()>
pub fn TextAppearanceSpan::font_feature_settings(
  self : TextAppearanceSpan,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__font_feature_settings.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn TextAppearanceSpan::font_feature_settings_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getFontVariationSettings", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getFontVariationSettings()>
pub fn TextAppearanceSpan::font_variation_settings(
  self : TextAppearanceSpan,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__font_variation_settings.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn TextAppearanceSpan::font_variation_settings_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__is_elegant_text_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"isElegantTextHeight", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#isElegantTextHeight()>
pub fn TextAppearanceSpan::is_elegant_text_height(
  self : TextAppearanceSpan,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__is_elegant_text_height.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn TextAppearanceSpan::is_elegant_text_height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getLetterSpacing", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getLetterSpacing()>
pub fn TextAppearanceSpan::letter_spacing(
  self : TextAppearanceSpan,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_appearance_span__letter_spacing.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceSpan::letter_spacing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_appearance_span__link_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getLinkTextColor", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getLinkTextColor()>
pub fn TextAppearanceSpan::link_text_color(
  self : TextAppearanceSpan,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_appearance_span__link_text_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_appearance_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"<init>", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#TextAppearanceSpan(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] TextAppearanceSpan::new(
  context : T,
  appearance : Int32,
) -> TextAppearanceSpan {
  let args = m_text_appearance_span__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, appearance)
  let made = m_text_appearance_span__new.invoke_new(args)
  m_text_appearance_span__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TextAppearanceSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextAppearanceSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_appearance_span__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"<init>", b"(Landroid/content/Context;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#TextAppearanceSpan(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] TextAppearanceSpan::new_int(
  context : T,
  appearance : Int32,
  color_list : Int32,
) -> TextAppearanceSpan {
  let args = m_text_appearance_span__new_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, appearance)
  args.set_i32(2, color_list)
  let made = m_text_appearance_span__new_int.invoke_new(args)
  m_text_appearance_span__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TextAppearanceSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextAppearanceSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_appearance_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#TextAppearanceSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] TextAppearanceSpan::new_parcel(
  src : T,
) -> TextAppearanceSpan {
  let made = m_text_appearance_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => TextAppearanceSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextAppearanceSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_appearance_span__new_string_int_int_color_state_list_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"<init>", b"(Ljava/lang/String;IILandroid/content/res/ColorStateList;Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#TextAppearanceSpan(java.lang.String,%20int,%20int,%20android.content.res.ColorStateList,%20android.content.res.ColorStateList)>
pub fn[
  T3 : @AndroidContentRes.IsColorStateList,
  T4 : @AndroidContentRes.IsColorStateList,
] TextAppearanceSpan::new_string_int_int_color_state_list_color_state_list(
  family : String,
  style : Int32,
  size : Int32,
  color : T3,
  link_color : T4,
) -> TextAppearanceSpan {
  let args = m_text_appearance_span__new_string_int_int_color_state_list_color_state_list.borrow_args(
    5,
  )
  args.set_string(0, family)
  args.set_i32(1, style)
  args.set_i32(2, size)
  let held3 = color.as_color_state_list().as_jobject()
  args.set_obj(3, held3)
  let held4 = link_color.as_color_state_list().as_jobject()
  args.set_obj(4, held4)
  let made = m_text_appearance_span__new_string_int_int_color_state_list_color_state_list.invoke_new(
    args,
  )
  args.drop_locals()
  m_text_appearance_span__new_string_int_int_color_state_list_color_state_list.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => TextAppearanceSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextAppearanceSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_appearance_span__shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getShadowColor", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getShadowColor()>
pub fn TextAppearanceSpan::shadow_color(
  self : TextAppearanceSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__shadow_color.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceSpan::shadow_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__shadow_dx : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getShadowDx", b"()F", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getShadowDx()>
pub fn TextAppearanceSpan::shadow_dx(
  self : TextAppearanceSpan,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__shadow_dx.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceSpan::shadow_dx_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__shadow_dy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getShadowDy", b"()F", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getShadowDy()>
pub fn TextAppearanceSpan::shadow_dy(
  self : TextAppearanceSpan,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__shadow_dy.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceSpan::shadow_dy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__shadow_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getShadowRadius", b"()F", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getShadowRadius()>
pub fn TextAppearanceSpan::shadow_radius(
  self : TextAppearanceSpan,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__shadow_radius.invoke_f32_0(self.0)
  value
}

///|
pub fn TextAppearanceSpan::shadow_radius_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getSpanTypeId()>
pub fn TextAppearanceSpan::span_type_id(self : TextAppearanceSpan) -> Int32 {
  let value = m_text_appearance_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_text_appearance_span__text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getTextColor", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getTextColor()>
pub fn TextAppearanceSpan::text_color(
  self : TextAppearanceSpan,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_appearance_span__text_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_appearance_span__text_font_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getTextFontWeight", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getTextFontWeight()>
pub fn TextAppearanceSpan::text_font_weight(
  self : TextAppearanceSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__text_font_weight.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAppearanceSpan::text_font_weight_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__text_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getTextLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getTextLocales()>
pub fn TextAppearanceSpan::text_locales(
  self : TextAppearanceSpan,
) -> @AndroidOs.LocaleList? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__text_locales.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.LocaleList::from_jobject(obj))
  }
}

///|
pub fn TextAppearanceSpan::text_locales_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getTextSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getTextSize()>
pub fn TextAppearanceSpan::text_size(self : TextAppearanceSpan) -> Int32 {
  let value = m_text_appearance_span__text_size.invoke_i32_0(self.0)
  value
}

///|
let m_text_appearance_span__text_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getTextStyle", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getTextStyle()>
pub fn TextAppearanceSpan::text_style(self : TextAppearanceSpan) -> Int32 {
  let value = m_text_appearance_span__text_style.invoke_i32_0(self.0)
  value
}

///|
let m_text_appearance_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#toString()>
pub fn TextAppearanceSpan::to_string_(self : TextAppearanceSpan) -> String? {
  let value = m_text_appearance_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_text_appearance_span__typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"getTypeface", b"()Landroid/graphics/Typeface;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#getTypeface()>
pub fn TextAppearanceSpan::typeface(
  self : TextAppearanceSpan,
) -> @AndroidGraphics.Typeface? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_appearance_span__typeface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
pub fn TextAppearanceSpan::typeface_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_appearance_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] TextAppearanceSpan::update_draw_state(
  self : TextAppearanceSpan,
  ds : T,
) -> Unit {
  m_text_appearance_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_text_appearance_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] TextAppearanceSpan::update_measure_state(
  self : TextAppearanceSpan,
  ds : T,
) -> Unit {
  m_text_appearance_span__update_measure_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_text_appearance_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TextAppearanceSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TextAppearanceSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TextAppearanceSpan::write_to_parcel(
  self : TextAppearanceSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_text_appearance_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TextAppearanceSpan::cast(
  obj : T,
) -> TextAppearanceSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn TextAppearanceSpan::underlying(
  self : TextAppearanceSpan,
) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
