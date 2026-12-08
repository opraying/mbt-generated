///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan>
/// java: android.text.style.SuggestionSpan
pub struct SuggestionSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SuggestionSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SuggestionSpan with fn from_jobject(obj) {
  SuggestionSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for SuggestionSpan with fn static_class_name() {
  Some(b"android/text/style/SuggestionSpan")
}

///|
pub impl Eq for SuggestionSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SuggestionSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SuggestionSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SuggestionSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SuggestionSpan with Eq::{equal, not_equal}

///|
pub extend SuggestionSpan with Hash::{hash_combine, hash}

///|
pub extend SuggestionSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for SuggestionSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SuggestionSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SuggestionSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsSuggestionSpan {
  fn as_suggestion_span(Self) -> SuggestionSpan
}

///|
pub impl IsSuggestionSpan for SuggestionSpan with fn as_suggestion_span(self) {
  self
}

///|
pub extend SuggestionSpan with IsSuggestionSpan::{as_suggestion_span}

///|
pub impl @AndroidOs.IsParcelable for SuggestionSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SuggestionSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for SuggestionSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend SuggestionSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for SuggestionSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend SuggestionSpan with IsCharacterStyle::{as_character_style}

///|
pub impl @JavaLang.IsObject for SuggestionSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SuggestionSpan with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#ACTION_SUGGESTION_PICKED>
pub const SuggestionSpan_ACTION_SUGGESTION_PICKED : String = "android.text.style.SUGGESTION_PICKED"

///|
let f_suggestion_span__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/style/SuggestionSpan", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/text/style/SuggestionSpan;>;
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#CREATOR>
pub fn SuggestionSpan::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_suggestion_span__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#FLAG_AUTO_CORRECTION>
pub const SuggestionSpan_FLAG_AUTO_CORRECTION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#FLAG_EASY_CORRECT>
pub const SuggestionSpan_FLAG_EASY_CORRECT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#FLAG_GRAMMAR_ERROR>
pub const SuggestionSpan_FLAG_GRAMMAR_ERROR : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#FLAG_MISSPELLED>
pub const SuggestionSpan_FLAG_MISSPELLED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#SUGGESTIONS_MAX_SIZE>
pub const SuggestionSpan_SUGGESTIONS_MAX_SIZE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#SUGGESTION_SPAN_PICKED_AFTER>
pub const SuggestionSpan_SUGGESTION_SPAN_PICKED_AFTER : String = "after"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#SUGGESTION_SPAN_PICKED_BEFORE>
pub const SuggestionSpan_SUGGESTION_SPAN_PICKED_BEFORE : String = "before"

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#SUGGESTION_SPAN_PICKED_HASHCODE>
pub const SuggestionSpan_SUGGESTION_SPAN_PICKED_HASHCODE : String = "hashcode"

///|
let m_suggestion_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#describeContents()>
pub fn SuggestionSpan::describe_contents(self : SuggestionSpan) -> Int32 {
  let value = m_suggestion_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_suggestion_span__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SuggestionSpan::equals(
  self : SuggestionSpan,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_suggestion_span__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_suggestion_span__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"getFlags", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#getFlags()>
pub fn SuggestionSpan::flags(self : SuggestionSpan) -> Int32 {
  let value = m_suggestion_span__flags.invoke_i32_0(self.0)
  value
}

///|
let m_suggestion_span__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#hashCode()>
pub fn SuggestionSpan::hash_code(self : SuggestionSpan) -> Int32 {
  let value = m_suggestion_span__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_suggestion_span__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"getLocale", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#getLocale()>
pub fn SuggestionSpan::locale(self : SuggestionSpan) -> String {
  let value = m_suggestion_span__locale.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_suggestion_span__locale_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"getLocaleObject", b"()Ljava/util/Locale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#getLocaleObject()>
pub fn SuggestionSpan::locale_object(
  self : SuggestionSpan,
) -> @JavaUtil.Locale? {
  let value = m_suggestion_span__locale_object.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_suggestion_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#SuggestionSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] SuggestionSpan::new(src : T) -> SuggestionSpan {
  let made = m_suggestion_span__new.invoke_new_obj(src.as_parcel().as_jobject())
  match made {
    Some(obj) => SuggestionSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SuggestionSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_suggestion_span__new_context_array_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"<init>", b"(Landroid/content/Context;[Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#SuggestionSpan(android.content.Context,%20java.lang.String[],%20int)>
pub fn[T : @AndroidContent.IsContext] SuggestionSpan::new_context_array_string_int(
  context : T,
  suggestions : @JniRuntime.JObjectArray[@JavaLang.JString],
  flags : Int32,
) -> SuggestionSpan {
  let args = m_suggestion_span__new_context_array_string_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = suggestions.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let made = m_suggestion_span__new_context_array_string_int.invoke_new(args)
  m_suggestion_span__new_context_array_string_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SuggestionSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SuggestionSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_suggestion_span__new_context_locale_array_string_int_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"<init>", b"(Landroid/content/Context;Ljava/util/Locale;[Ljava/lang/String;ILjava/lang/Class;)V",
  false,
)

///|
/// signature: (Landroid/content/Context;Ljava/util/Locale;[Ljava/lang/String;ILjava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#SuggestionSpan(android.content.Context,%20java.util.Locale,%20java.lang.String[],%20int,%20java.lang.Class)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaUtil.IsLocale,
  T4 : @JavaLang.IsClass,
] SuggestionSpan::new_context_locale_array_string_int_class(
  context : T0,
  locale : T1,
  suggestions : @JniRuntime.JObjectArray[@JavaLang.JString],
  flags : Int32,
  notification_target_class : T4,
) -> SuggestionSpan {
  let args = m_suggestion_span__new_context_locale_array_string_int_class.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let held2 = suggestions.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let held4 = notification_target_class.as_class().as_jobject()
  args.set_obj(4, held4)
  let made = m_suggestion_span__new_context_locale_array_string_int_class.invoke_new(
    args,
  )
  m_suggestion_span__new_context_locale_array_string_int_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => SuggestionSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SuggestionSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_suggestion_span__new_locale_array_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"<init>", b"(Ljava/util/Locale;[Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#SuggestionSpan(java.util.Locale,%20java.lang.String[],%20int)>
pub fn[T : @JavaUtil.IsLocale] SuggestionSpan::new_locale_array_string_int(
  locale : T,
  suggestions : @JniRuntime.JObjectArray[@JavaLang.JString],
  flags : Int32,
) -> SuggestionSpan {
  let args = m_suggestion_span__new_locale_array_string_int.borrow_args(3)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = suggestions.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let made = m_suggestion_span__new_locale_array_string_int.invoke_new(args)
  m_suggestion_span__new_locale_array_string_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SuggestionSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SuggestionSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_suggestion_span__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"setFlags", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#setFlags(int)>
pub fn SuggestionSpan::set_flags(self : SuggestionSpan, flags : Int32) -> Unit {
  m_suggestion_span__set_flags.invoke_void_i32(self.0, flags)
}

///|
let m_suggestion_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#getSpanTypeId()>
pub fn SuggestionSpan::span_type_id(self : SuggestionSpan) -> Int32 {
  let value = m_suggestion_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_suggestion_span__suggestions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"getSuggestions", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#getSuggestions()>
pub fn SuggestionSpan::suggestions(
  self : SuggestionSpan,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_suggestion_span__suggestions.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_suggestion_span__underline_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"getUnderlineColor", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#getUnderlineColor()>
pub fn SuggestionSpan::underline_color(
  self : SuggestionSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_suggestion_span__underline_color.invoke_i32_0(self.0)
  value
}

///|
pub fn SuggestionSpan::underline_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_suggestion_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] SuggestionSpan::update_draw_state(
  self : SuggestionSpan,
  tp : T,
) -> Unit {
  m_suggestion_span__update_draw_state.invoke_void_obj(
    self.0,
    tp.as_text_paint().as_jobject(),
  )
}

///|
let m_suggestion_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SuggestionSpan::write_to_parcel(
  self : SuggestionSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_suggestion_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SuggestionSpan::cast(
  obj : T,
) -> SuggestionSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn SuggestionSpan::underlying(self : SuggestionSpan) -> CharacterStyle? {
  self.as_character_style().underlying()
}
