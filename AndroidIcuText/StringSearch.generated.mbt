///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch>
/// java: android.icu.text.StringSearch
pub struct StringSearch(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringSearch with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringSearch with fn from_jobject(obj) {
  StringSearch(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringSearch with fn static_class_name() {
  Some(b"android/icu/text/StringSearch")
}

///|
pub impl Eq for StringSearch with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringSearch with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringSearch with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringSearch with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringSearch with Eq::{equal, not_equal}

///|
pub extend StringSearch with Hash::{hash_combine, hash}

///|
pub extend StringSearch with Show::{output, to_string}

///|
pub impl @debug.Debug for StringSearch with fn to_repr(self) {
  @debug.Repr::opaque_("StringSearch", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StringSearch with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringSearch {
  fn as_string_search(Self) -> StringSearch
}

///|
pub impl IsStringSearch for StringSearch with fn as_string_search(self) {
  self
}

///|
pub extend StringSearch with IsStringSearch::{as_string_search}

///|
pub impl IsSearchIterator for StringSearch with fn as_search_iterator(self) {
  SearchIterator::from_jobject(self.0)
}

///|
pub extend StringSearch with IsSearchIterator::{as_search_iterator}

///|
pub impl @JavaLang.IsObject for StringSearch with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StringSearch with @JavaLang.IsObject::{as_object}

///|
let m_string_search__collator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"getCollator", b"()Landroid/icu/text/RuleBasedCollator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#getCollator()>
pub fn StringSearch::collator(self : StringSearch) -> RuleBasedCollator? {
  let value = m_string_search__collator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RuleBasedCollator::from_jobject(obj))
  }
}

///|
let m_string_search__handle_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"handleNext", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#handleNext(int)>
pub fn StringSearch::handle_next(
  self : StringSearch,
  position : Int32,
) -> Int32 {
  let value = m_string_search__handle_next.invoke_i32_i32(self.0, position)
  value
}

///|
let m_string_search__handle_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"handlePrevious", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#handlePrevious(int)>
pub fn StringSearch::handle_previous(
  self : StringSearch,
  position : Int32,
) -> Int32 {
  let value = m_string_search__handle_previous.invoke_i32_i32(self.0, position)
  value
}

///|
let m_string_search__index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"getIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#getIndex()>
pub fn StringSearch::index(self : StringSearch) -> Int32 {
  let value = m_string_search__index.invoke_i32_0(self.0)
  value
}

///|
let m_string_search__is_canonical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"isCanonical", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#isCanonical()>
pub fn StringSearch::is_canonical(self : StringSearch) -> Bool {
  let value = m_string_search__is_canonical.invoke_bool_0(self.0)
  value
}

///|
let m_string_search__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#StringSearch(java.lang.String,%20java.lang.String)>
pub fn StringSearch::new(pattern : String, target : String) -> StringSearch {
  let args = m_string_search__new.borrow_args(2)
  args.set_string(0, pattern)
  args.set_string(1, target)
  let made = m_string_search__new.invoke_new(args)
  args.drop_locals()
  m_string_search__new.release_args()
  match made {
    Some(obj) => StringSearch::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringSearch::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_search__new_character_iterator_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"<init>", b"(Ljava/lang/String;Ljava/text/CharacterIterator;Ljava/util/Locale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#StringSearch(java.lang.String,%20java.text.CharacterIterator,%20java.util.Locale)>
pub fn[T1 : @JavaText.IsCharacterIterator, T2 : @JavaUtil.IsLocale] StringSearch::new_character_iterator_locale(
  pattern : String,
  target : T1,
  locale : T2,
) -> StringSearch {
  let args = m_string_search__new_character_iterator_locale.borrow_args(3)
  args.set_string(0, pattern)
  let held1 = target.as_character_iterator().as_jobject()
  args.set_obj(1, held1)
  let held2 = locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_string_search__new_character_iterator_locale.invoke_new(args)
  args.drop_locals()
  m_string_search__new_character_iterator_locale.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => StringSearch::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringSearch::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_search__new_character_iterator_rule_based_collator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"<init>", b"(Ljava/lang/String;Ljava/text/CharacterIterator;Landroid/icu/text/RuleBasedCollator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#StringSearch(java.lang.String,%20java.text.CharacterIterator,%20android.icu.text.RuleBasedCollator)>
pub fn[T1 : @JavaText.IsCharacterIterator, T2 : IsRuleBasedCollator] StringSearch::new_character_iterator_rule_based_collator(
  pattern : String,
  target : T1,
  collator : T2,
) -> StringSearch {
  let args = m_string_search__new_character_iterator_rule_based_collator.borrow_args(
    3,
  )
  args.set_string(0, pattern)
  let held1 = target.as_character_iterator().as_jobject()
  args.set_obj(1, held1)
  let held2 = collator.as_rule_based_collator().as_jobject()
  args.set_obj(2, held2)
  let made = m_string_search__new_character_iterator_rule_based_collator.invoke_new(
    args,
  )
  args.drop_locals()
  m_string_search__new_character_iterator_rule_based_collator.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => StringSearch::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringSearch::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_search__new_character_iterator_rule_based_collator_break_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"<init>", b"(Ljava/lang/String;Ljava/text/CharacterIterator;Landroid/icu/text/RuleBasedCollator;Landroid/icu/text/BreakIterator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#StringSearch(java.lang.String,%20java.text.CharacterIterator,%20android.icu.text.RuleBasedCollator,%20android.icu.text.BreakIterator)>
pub fn[
  T1 : @JavaText.IsCharacterIterator,
  T2 : IsRuleBasedCollator,
  T3 : IsBreakIterator,
] StringSearch::new_character_iterator_rule_based_collator_break_iterator(
  pattern : String,
  target : T1,
  collator : T2,
  breakiter : T3,
) -> StringSearch {
  let args = m_string_search__new_character_iterator_rule_based_collator_break_iterator.borrow_args(
    4,
  )
  args.set_string(0, pattern)
  let held1 = target.as_character_iterator().as_jobject()
  args.set_obj(1, held1)
  let held2 = collator.as_rule_based_collator().as_jobject()
  args.set_obj(2, held2)
  let held3 = breakiter.as_break_iterator().as_jobject()
  args.set_obj(3, held3)
  let made = m_string_search__new_character_iterator_rule_based_collator_break_iterator.invoke_new(
    args,
  )
  args.drop_locals()
  m_string_search__new_character_iterator_rule_based_collator_break_iterator.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => StringSearch::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringSearch::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_search__new_character_iterator_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"<init>", b"(Ljava/lang/String;Ljava/text/CharacterIterator;Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#StringSearch(java.lang.String,%20java.text.CharacterIterator,%20android.icu.util.ULocale)>
pub fn[T1 : @JavaText.IsCharacterIterator, T2 : @AndroidIcuUtil.IsULocale] StringSearch::new_character_iterator_u_locale(
  pattern : String,
  target : T1,
  locale : T2,
) -> StringSearch {
  let args = m_string_search__new_character_iterator_u_locale.borrow_args(3)
  args.set_string(0, pattern)
  let held1 = target.as_character_iterator().as_jobject()
  args.set_obj(1, held1)
  let held2 = locale.as_u_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_string_search__new_character_iterator_u_locale.invoke_new(args)
  args.drop_locals()
  m_string_search__new_character_iterator_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => StringSearch::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringSearch::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_search__pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"getPattern", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#getPattern()>
pub fn StringSearch::pattern(self : StringSearch) -> String? {
  let value = m_string_search__pattern.invoke_string_0(self.0)
  value
}

///|
let m_string_search__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#reset()>
pub fn StringSearch::reset(self : StringSearch) -> Unit {
  m_string_search__reset.invoke_void_0(self.0)
}

///|
let m_string_search__set_canonical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"setCanonical", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#setCanonical(boolean)>
pub fn StringSearch::set_canonical(
  self : StringSearch,
  allow_canonical : Bool,
) -> Unit {
  m_string_search__set_canonical.invoke_void_bool(self.0, allow_canonical)
}

///|
let m_string_search__set_collator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"setCollator", b"(Landroid/icu/text/RuleBasedCollator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#setCollator(android.icu.text.RuleBasedCollator)>
pub fn[T : IsRuleBasedCollator] StringSearch::set_collator(
  self : StringSearch,
  collator : T,
) -> Unit {
  m_string_search__set_collator.invoke_void_obj(
    self.0,
    collator.as_rule_based_collator().as_jobject(),
  )
}

///|
let m_string_search__set_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"setIndex", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#setIndex(int)>
pub fn StringSearch::set_index(self : StringSearch, position : Int32) -> Unit {
  m_string_search__set_index.invoke_void_i32(self.0, position)
}

///|
let m_string_search__set_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"setPattern", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#setPattern(java.lang.String)>
pub fn StringSearch::set_pattern(self : StringSearch, pattern : String) -> Unit {
  let args = m_string_search__set_pattern.borrow_args(1)
  args.set_string(0, pattern)
  m_string_search__set_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_string_search__set_pattern.release_args()
}

///|
let m_string_search__set_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/StringSearch", b"setTarget", b"(Ljava/text/CharacterIterator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/StringSearch#setTarget(java.text.CharacterIterator)>
pub fn[T : @JavaText.IsCharacterIterator] StringSearch::set_target(
  self : StringSearch,
  text : T,
) -> Unit {
  m_string_search__set_target.invoke_void_obj(
    self.0,
    text.as_character_iterator().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] StringSearch::cast(obj : T) -> StringSearch? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setOverlapping(boolean)>
pub fn StringSearch::set_overlapping(
  self : StringSearch,
  allow_overlap : Bool,
) -> Unit {
  self.as_search_iterator().set_overlapping(allow_overlap)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setBreakIterator(android.icu.text.BreakIterator)>
pub fn[T : IsBreakIterator] StringSearch::set_break_iterator(
  self : StringSearch,
  breakiter : T,
) -> Unit {
  self.as_search_iterator().set_break_iterator(breakiter)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getMatchStart()>
pub fn StringSearch::match_start(self : StringSearch) -> Int32 {
  self.as_search_iterator().match_start()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getMatchLength()>
pub fn StringSearch::match_length(self : StringSearch) -> Int32 {
  self.as_search_iterator().match_length()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getBreakIterator()>
pub fn StringSearch::break_iterator(self : StringSearch) -> BreakIterator? {
  self.as_search_iterator().break_iterator()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getTarget()>
pub fn StringSearch::target(
  self : StringSearch,
) -> @JavaText.CharacterIterator? {
  self.as_search_iterator().target()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getMatchedText()>
pub fn StringSearch::matched_text(self : StringSearch) -> String? {
  self.as_search_iterator().matched_text()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#next()>
pub fn StringSearch::next(self : StringSearch) -> Int32 {
  self.as_search_iterator().next()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#previous()>
pub fn StringSearch::previous(self : StringSearch) -> Int32 {
  self.as_search_iterator().previous()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#isOverlapping()>
pub fn StringSearch::is_overlapping(self : StringSearch) -> Bool {
  self.as_search_iterator().is_overlapping()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#first()>
pub fn StringSearch::first(self : StringSearch) -> Int32 {
  self.as_search_iterator().first()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#following(int)>
pub fn StringSearch::following(self : StringSearch, position : Int32) -> Int32 {
  self.as_search_iterator().following(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#last()>
pub fn StringSearch::last(self : StringSearch) -> Int32 {
  self.as_search_iterator().last()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#preceding(int)>
pub fn StringSearch::preceding(self : StringSearch, position : Int32) -> Int32 {
  self.as_search_iterator().preceding(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setMatchLength(int)>
pub fn StringSearch::set_match_length(
  self : StringSearch,
  length : Int32,
) -> Unit {
  self.as_search_iterator().set_match_length(length)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setElementComparisonType(android.icu.text.SearchIterator.ElementComparisonType)>
pub fn[T : IsSearchIterator_ElementComparisonType] StringSearch::set_element_comparison_type(
  self : StringSearch,
  type_ : T,
) -> Unit {
  self.as_search_iterator().set_element_comparison_type(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getElementComparisonType()>
pub fn StringSearch::element_comparison_type(
  self : StringSearch,
) -> SearchIterator_ElementComparisonType? {
  self.as_search_iterator().element_comparison_type()
}
