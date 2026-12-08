///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan>
/// java: android.text.style.TypefaceSpan
pub struct TypefaceSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypefaceSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypefaceSpan with fn from_jobject(obj) {
  TypefaceSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypefaceSpan with fn static_class_name() {
  Some(b"android/text/style/TypefaceSpan")
}

///|
pub impl Eq for TypefaceSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypefaceSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypefaceSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypefaceSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypefaceSpan with Eq::{equal, not_equal}

///|
pub extend TypefaceSpan with Hash::{hash_combine, hash}

///|
pub extend TypefaceSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for TypefaceSpan with fn to_repr(self) {
  @debug.Repr::opaque_("TypefaceSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TypefaceSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypefaceSpan {
  fn as_typeface_span(Self) -> TypefaceSpan
}

///|
pub impl IsTypefaceSpan for TypefaceSpan with fn as_typeface_span(self) {
  self
}

///|
pub extend TypefaceSpan with IsTypefaceSpan::{as_typeface_span}

///|
pub impl @AndroidOs.IsParcelable for TypefaceSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TypefaceSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for TypefaceSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend TypefaceSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

///|
pub impl IsCharacterStyle for TypefaceSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend TypefaceSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for TypefaceSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend TypefaceSpan with IsMetricAffectingSpan::{as_metric_affecting_span}

///|
pub impl IsUpdateAppearance for TypefaceSpan with fn as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend TypefaceSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for TypefaceSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend TypefaceSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for TypefaceSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypefaceSpan with @JavaLang.IsObject::{as_object}

///|
let m_typeface_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#describeContents()>
pub fn TypefaceSpan::describe_contents(self : TypefaceSpan) -> Int32 {
  let value = m_typeface_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_typeface_span__family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"getFamily", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#getFamily()>
pub fn TypefaceSpan::family(self : TypefaceSpan) -> String? {
  let value = m_typeface_span__family.invoke_string_0(self.0)
  value
}

///|
let m_typeface_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#TypefaceSpan(java.lang.String)>
pub fn TypefaceSpan::new(family : String?) -> TypefaceSpan {
  let args = m_typeface_span__new.borrow_args(1)
  args.set_string_opt(0, family)
  let made = m_typeface_span__new.invoke_new(args)
  args.drop_locals()
  m_typeface_span__new.release_args()
  match made {
    Some(obj) => TypefaceSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypefaceSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typeface_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#TypefaceSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] TypefaceSpan::new_parcel(
  src : T,
) -> TypefaceSpan {
  let made = m_typeface_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => TypefaceSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypefaceSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typeface_span__new_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"<init>", b"(Landroid/graphics/Typeface;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#TypefaceSpan(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] TypefaceSpan::new_typeface(
  typeface : T,
) -> TypefaceSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_typeface_span__new_typeface.invoke_new_obj(
    typeface.as_typeface().as_jobject(),
  )
  match made {
    Some(obj) => TypefaceSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypefaceSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TypefaceSpan::new_typeface_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_typeface_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#getSpanTypeId()>
pub fn TypefaceSpan::span_type_id(self : TypefaceSpan) -> Int32 {
  let value = m_typeface_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_typeface_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#toString()>
pub fn TypefaceSpan::to_string_(self : TypefaceSpan) -> String? {
  let value = m_typeface_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_typeface_span__typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"getTypeface", b"()Landroid/graphics/Typeface;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#getTypeface()>
pub fn TypefaceSpan::typeface(
  self : TypefaceSpan,
) -> @AndroidGraphics.Typeface? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_typeface_span__typeface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
pub fn TypefaceSpan::typeface_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_typeface_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] TypefaceSpan::update_draw_state(
  self : TypefaceSpan,
  ds : T,
) -> Unit {
  m_typeface_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_typeface_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] TypefaceSpan::update_measure_state(
  self : TypefaceSpan,
  paint : T,
) -> Unit {
  m_typeface_span__update_measure_state.invoke_void_obj(
    self.0,
    paint.as_text_paint().as_jobject(),
  )
}

///|
let m_typeface_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/TypefaceSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/TypefaceSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TypefaceSpan::write_to_parcel(
  self : TypefaceSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_typeface_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TypefaceSpan::cast(obj : T) -> TypefaceSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn TypefaceSpan::underlying(self : TypefaceSpan) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
