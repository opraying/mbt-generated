///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator>
/// java: android.icu.text.BreakIterator
pub struct BreakIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BreakIterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BreakIterator with fn from_jobject(obj) {
  BreakIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for BreakIterator with fn static_class_name() {
  Some(b"android/icu/text/BreakIterator")
}

///|
pub impl Eq for BreakIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BreakIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BreakIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BreakIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BreakIterator with Eq::{equal, not_equal}

///|
pub extend BreakIterator with Hash::{hash_combine, hash}

///|
pub extend BreakIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for BreakIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BreakIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BreakIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsBreakIterator {
  fn as_break_iterator(Self) -> BreakIterator
}

///|
pub impl IsBreakIterator for BreakIterator with fn as_break_iterator(self) {
  self
}

///|
pub extend BreakIterator with IsBreakIterator::{as_break_iterator}

///|
pub impl @JavaLang.IsCloneable for BreakIterator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend BreakIterator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for BreakIterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BreakIterator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#DONE>
pub const BreakIterator_DONE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#KIND_CHARACTER>
pub const BreakIterator_KIND_CHARACTER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#KIND_LINE>
pub const BreakIterator_KIND_LINE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#KIND_SENTENCE>
pub const BreakIterator_KIND_SENTENCE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#KIND_TITLE>
pub const BreakIterator_KIND_TITLE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#KIND_WORD>
pub const BreakIterator_KIND_WORD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_IDEO>
pub const BreakIterator_WORD_IDEO : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_IDEO_LIMIT>
pub const BreakIterator_WORD_IDEO_LIMIT : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_KANA>
pub const BreakIterator_WORD_KANA : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_KANA_LIMIT>
pub const BreakIterator_WORD_KANA_LIMIT : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_LETTER>
pub const BreakIterator_WORD_LETTER : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_LETTER_LIMIT>
pub const BreakIterator_WORD_LETTER_LIMIT : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_NONE>
pub const BreakIterator_WORD_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_NONE_LIMIT>
pub const BreakIterator_WORD_NONE_LIMIT : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_NUMBER>
pub const BreakIterator_WORD_NUMBER : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#WORD_NUMBER_LIMIT>
pub const BreakIterator_WORD_NUMBER_LIMIT : Int32 = 200

///|
let m_break_iterator__available_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getAvailableLocales", b"()[Ljava/util/Locale;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getAvailableLocales()>
pub fn BreakIterator::available_locales() -> @JniRuntime.JObjectArray[
  @JavaUtil.Locale,
]? {
  let value = m_break_iterator__available_locales.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_break_iterator__character_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getCharacterInstance", b"()Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getCharacterInstance()>
pub fn BreakIterator::character_instance() -> BreakIterator? {
  let value = m_break_iterator__character_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#clone()>
pub fn BreakIterator::clone(self : BreakIterator) -> @JavaLang.Object? {
  let value = m_break_iterator__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_break_iterator__current : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"current", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#current()>
pub fn BreakIterator::current(self : BreakIterator) -> Int32 {
  let value = m_break_iterator__current.invoke_i32_0(self.0)
  value
}

///|
let m_break_iterator__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"first", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#first()>
pub fn BreakIterator::first(self : BreakIterator) -> Int32 {
  let value = m_break_iterator__first.invoke_i32_0(self.0)
  value
}

///|
let m_break_iterator__following : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"following", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#following(int)>
pub fn BreakIterator::following(
  self : BreakIterator,
  position : Int32,
) -> Int32 {
  let value = m_break_iterator__following.invoke_i32_i32(self.0, position)
  value
}

///|
let m_break_iterator__get_character_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getCharacterInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getCharacterInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] BreakIterator::get_character_instance(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_character_instance.invoke_static_obj_obj(
    where_.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_character_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getCharacterInstance", b"(Ljava/util/Locale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getCharacterInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] BreakIterator::get_character_instance_locale(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_character_instance_locale.invoke_static_obj_obj(
    where_.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_line_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getLineInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getLineInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] BreakIterator::get_line_instance(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_line_instance.invoke_static_obj_obj(
    where_.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_line_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getLineInstance", b"(Ljava/util/Locale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getLineInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] BreakIterator::get_line_instance_locale(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_line_instance_locale.invoke_static_obj_obj(
    where_.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_rule_status_vec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getRuleStatusVec", b"([I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getRuleStatusVec(int[])>
pub fn BreakIterator::get_rule_status_vec(
  self : BreakIterator,
  fill_in_array : @JniRuntime.JIntArray,
) -> Int32 {
  let value = m_break_iterator__get_rule_status_vec.invoke_i32_obj(
    self.0,
    fill_in_array.as_jobject(),
  )
  value
}

///|
let m_break_iterator__get_sentence_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getSentenceInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getSentenceInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] BreakIterator::get_sentence_instance(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_sentence_instance.invoke_static_obj_obj(
    where_.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_sentence_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getSentenceInstance", b"(Ljava/util/Locale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getSentenceInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] BreakIterator::get_sentence_instance_locale(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_sentence_instance_locale.invoke_static_obj_obj(
    where_.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_title_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getTitleInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getTitleInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] BreakIterator::get_title_instance(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_title_instance.invoke_static_obj_obj(
    where_.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_title_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getTitleInstance", b"(Ljava/util/Locale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getTitleInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] BreakIterator::get_title_instance_locale(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_title_instance_locale.invoke_static_obj_obj(
    where_.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_word_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getWordInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getWordInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] BreakIterator::get_word_instance(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_word_instance.invoke_static_obj_obj(
    where_.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__get_word_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getWordInstance", b"(Ljava/util/Locale;)Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getWordInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] BreakIterator::get_word_instance_locale(
  where_ : T,
) -> BreakIterator? {
  let value = m_break_iterator__get_word_instance_locale.invoke_static_obj_obj(
    where_.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__is_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"isBoundary", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#isBoundary(int)>
pub fn BreakIterator::is_boundary(self : BreakIterator, offset : Int32) -> Bool {
  let value = m_break_iterator__is_boundary.invoke_bool_i32(self.0, offset)
  value
}

///|
let m_break_iterator__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"last", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#last()>
pub fn BreakIterator::last(self : BreakIterator) -> Int32 {
  let value = m_break_iterator__last.invoke_i32_0(self.0)
  value
}

///|
let m_break_iterator__line_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getLineInstance", b"()Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getLineInstance()>
pub fn BreakIterator::line_instance() -> BreakIterator? {
  let value = m_break_iterator__line_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#BreakIterator()>
pub fn BreakIterator::new() -> BreakIterator {
  let made = m_break_iterator__new.invoke_new_0()
  match made {
    Some(obj) => BreakIterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BreakIterator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_break_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"next", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#next()>
pub fn BreakIterator::next(self : BreakIterator) -> Int32 {
  let value = m_break_iterator__next.invoke_i32_0(self.0)
  value
}

///|
let m_break_iterator__next_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"next", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#next(int)>
pub fn BreakIterator::next_int(self : BreakIterator, bits : Int32) -> Int32 {
  let value = m_break_iterator__next_int.invoke_i32_i32(self.0, bits)
  value
}

///|
let m_break_iterator__preceding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"preceding", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#preceding(int)>
pub fn BreakIterator::preceding(self : BreakIterator, offset : Int32) -> Int32 {
  let value = m_break_iterator__preceding.invoke_i32_i32(self.0, offset)
  value
}

///|
let m_break_iterator__previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"previous", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#previous()>
pub fn BreakIterator::previous(self : BreakIterator) -> Int32 {
  let value = m_break_iterator__previous.invoke_i32_0(self.0)
  value
}

///|
let m_break_iterator__rule_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getRuleStatus", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getRuleStatus()>
pub fn BreakIterator::rule_status(self : BreakIterator) -> Int32 {
  let value = m_break_iterator__rule_status.invoke_i32_0(self.0)
  value
}

///|
let m_break_iterator__sentence_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getSentenceInstance", b"()Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getSentenceInstance()>
pub fn BreakIterator::sentence_instance() -> BreakIterator? {
  let value = m_break_iterator__sentence_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"setText", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#setText(java.lang.String)>
pub fn BreakIterator::set_text(self : BreakIterator, new_text : String) -> Unit {
  let args = m_break_iterator__set_text.borrow_args(1)
  args.set_string(0, new_text)
  m_break_iterator__set_text.invoke_void(self.0, args)
  args.drop_locals()
  m_break_iterator__set_text.release_args()
}

///|
let m_break_iterator__set_text_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"setText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BreakIterator::set_text_char_sequence(
  self : BreakIterator,
  new_text : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_break_iterator__set_text_char_sequence.invoke_void_obj(
    self.0,
    new_text.to_char_sequence(),
  )
}

///|
pub fn BreakIterator::set_text_char_sequence_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_break_iterator__set_text_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"setText", b"(Ljava/text/CharacterIterator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#setText(java.text.CharacterIterator)>
pub fn[T : @JavaText.IsCharacterIterator] BreakIterator::set_text_character_iterator(
  self : BreakIterator,
  arg0 : T,
) -> Unit {
  m_break_iterator__set_text_character_iterator.invoke_void_obj(
    self.0,
    arg0.as_character_iterator().as_jobject(),
  )
}

///|
let m_break_iterator__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getText", b"()Ljava/text/CharacterIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getText()>
pub fn BreakIterator::text(
  self : BreakIterator,
) -> @JavaText.CharacterIterator? {
  let value = m_break_iterator__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaText.CharacterIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__title_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getTitleInstance", b"()Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getTitleInstance()>
pub fn BreakIterator::title_instance() -> BreakIterator? {
  let value = m_break_iterator__title_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_break_iterator__word_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/BreakIterator", b"getWordInstance", b"()Landroid/icu/text/BreakIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/BreakIterator#getWordInstance()>
pub fn BreakIterator::word_instance() -> BreakIterator? {
  let value = m_break_iterator__word_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BreakIterator::cast(
  obj : T,
) -> BreakIterator? {
  @JniRuntime.cast(obj.as_jobject())
}
