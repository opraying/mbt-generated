///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan>
/// java: android.text.style.LocaleSpan
pub struct LocaleSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleSpan with fn from_jobject(obj) {
  LocaleSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleSpan with fn static_class_name() {
  Some(b"android/text/style/LocaleSpan")
}

///|
pub impl Eq for LocaleSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleSpan with Eq::{equal, not_equal}

///|
pub extend LocaleSpan with Hash::{hash_combine, hash}

///|
pub extend LocaleSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleSpan with fn to_repr(self) {
  @debug.Repr::opaque_("LocaleSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LocaleSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleSpan {
  fn as_locale_span(Self) -> LocaleSpan
}

///|
pub impl IsLocaleSpan for LocaleSpan with fn as_locale_span(self) {
  self
}

///|
pub extend LocaleSpan with IsLocaleSpan::{as_locale_span}

///|
pub impl @AndroidOs.IsParcelable for LocaleSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LocaleSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for LocaleSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend LocaleSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

///|
pub impl IsCharacterStyle for LocaleSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend LocaleSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for LocaleSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend LocaleSpan with IsMetricAffectingSpan::{as_metric_affecting_span}

///|
pub impl IsUpdateAppearance for LocaleSpan with fn as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend LocaleSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for LocaleSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend LocaleSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for LocaleSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleSpan with @JavaLang.IsObject::{as_object}

///|
let m_locale_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#describeContents()>
pub fn LocaleSpan::describe_contents(self : LocaleSpan) -> Int32 {
  let value = m_locale_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_locale_span__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"getLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#getLocale()>
pub fn LocaleSpan::locale(self : LocaleSpan) -> @JavaUtil.Locale? {
  let value = m_locale_span__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_locale_span__locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"getLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#getLocales()>
pub fn LocaleSpan::locales(self : LocaleSpan) -> @AndroidOs.LocaleList {
  let value = m_locale_span__locales.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
let m_locale_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#LocaleSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] LocaleSpan::new(source : T) -> LocaleSpan {
  let made = m_locale_span__new.invoke_new_obj(source.as_parcel().as_jobject())
  match made {
    Some(obj) => LocaleSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocaleSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale_span__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#LocaleSpan(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] LocaleSpan::new_locale(
  locale : T?,
) -> LocaleSpan {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  let made = m_locale_span__new_locale.invoke_new_obj(held0)
  match made {
    Some(obj) => LocaleSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocaleSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale_span__new_locale_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"<init>", b"(Landroid/os/LocaleList;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#LocaleSpan(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] LocaleSpan::new_locale_list(
  locales : T,
) -> LocaleSpan {
  let made = m_locale_span__new_locale_list.invoke_new_obj(
    locales.as_locale_list().as_jobject(),
  )
  match made {
    Some(obj) => LocaleSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocaleSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#getSpanTypeId()>
pub fn LocaleSpan::span_type_id(self : LocaleSpan) -> Int32 {
  let value = m_locale_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_locale_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#toString()>
pub fn LocaleSpan::to_string_(self : LocaleSpan) -> String? {
  let value = m_locale_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_locale_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] LocaleSpan::update_draw_state(
  self : LocaleSpan,
  ds : T,
) -> Unit {
  m_locale_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_locale_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] LocaleSpan::update_measure_state(
  self : LocaleSpan,
  paint : T,
) -> Unit {
  m_locale_span__update_measure_state.invoke_void_obj(
    self.0,
    paint.as_text_paint().as_jobject(),
  )
}

///|
let m_locale_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LocaleSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LocaleSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LocaleSpan::write_to_parcel(
  self : LocaleSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_locale_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleSpan::cast(obj : T) -> LocaleSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn LocaleSpan::underlying(self : LocaleSpan) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
