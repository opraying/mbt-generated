///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator>
/// java: android.icu.text.SearchIterator
pub struct SearchIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchIterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchIterator with fn from_jobject(obj) {
  SearchIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchIterator with fn static_class_name() {
  Some(b"android/icu/text/SearchIterator")
}

///|
pub impl Eq for SearchIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchIterator with Eq::{equal, not_equal}

///|
pub extend SearchIterator with Hash::{hash_combine, hash}

///|
pub extend SearchIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchIterator {
  fn as_search_iterator(Self) -> SearchIterator
}

///|
pub impl IsSearchIterator for SearchIterator with fn as_search_iterator(self) {
  self
}

///|
pub extend SearchIterator with IsSearchIterator::{as_search_iterator}

///|
pub impl @JavaLang.IsObject for SearchIterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchIterator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#DONE>
pub const SearchIterator_DONE : Int32 = -1

///|
let f_search_iterator__break_iterator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/SearchIterator", b"breakIterator", b"Landroid/icu/text/BreakIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#breakIterator>
pub fn SearchIterator::get_break_iterator(
  self : SearchIterator,
) -> BreakIterator? {
  match f_search_iterator__break_iterator.get_obj(self.0) {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
pub fn SearchIterator::set_break_iterator_field(
  self : SearchIterator,
  value : BreakIterator,
) -> Unit {
  f_search_iterator__break_iterator.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_search_iterator__match_length : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/SearchIterator", b"matchLength", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#matchLength>
pub fn SearchIterator::get_match_length(self : SearchIterator) -> Int32 {
  f_search_iterator__match_length.get_i32(self.0)
}

///|
pub fn SearchIterator::set_match_length_field(
  self : SearchIterator,
  value : Int32,
) -> Unit {
  f_search_iterator__match_length.set_i32(self.0, value)
}

///|
let f_search_iterator__target_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/SearchIterator", b"targetText", b"Ljava/text/CharacterIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#targetText>
pub fn SearchIterator::get_target_text(
  self : SearchIterator,
) -> @JavaText.CharacterIterator? {
  match f_search_iterator__target_text.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaText.CharacterIterator::from_jobject(obj))
  }
}

///|
pub fn SearchIterator::set_target_text(
  self : SearchIterator,
  value : @JavaText.CharacterIterator,
) -> Unit {
  f_search_iterator__target_text.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_search_iterator__break_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"getBreakIterator", b"()Landroid/icu/text/BreakIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getBreakIterator()>
pub fn SearchIterator::break_iterator(self : SearchIterator) -> BreakIterator? {
  let value = m_search_iterator__break_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BreakIterator::from_jobject(obj))
  }
}

///|
let m_search_iterator__element_comparison_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"getElementComparisonType", b"()Landroid/icu/text/SearchIterator$ElementComparisonType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getElementComparisonType()>
pub fn SearchIterator::element_comparison_type(
  self : SearchIterator,
) -> SearchIterator_ElementComparisonType? {
  let value = m_search_iterator__element_comparison_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SearchIterator_ElementComparisonType::from_jobject(obj))
  }
}

///|
let m_search_iterator__first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"first", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#first()>
pub fn SearchIterator::first(self : SearchIterator) -> Int32 {
  let value = m_search_iterator__first.invoke_i32_0(self.0)
  value
}

///|
let m_search_iterator__following : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"following", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#following(int)>
pub fn SearchIterator::following(
  self : SearchIterator,
  position : Int32,
) -> Int32 {
  let value = m_search_iterator__following.invoke_i32_i32(self.0, position)
  value
}

///|
let m_search_iterator__handle_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"handleNext", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#handleNext(int)>
pub fn SearchIterator::handle_next(
  self : SearchIterator,
  arg0 : Int32,
) -> Int32 {
  let value = m_search_iterator__handle_next.invoke_i32_i32(self.0, arg0)
  value
}

///|
let m_search_iterator__handle_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"handlePrevious", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#handlePrevious(int)>
pub fn SearchIterator::handle_previous(
  self : SearchIterator,
  arg0 : Int32,
) -> Int32 {
  let value = m_search_iterator__handle_previous.invoke_i32_i32(self.0, arg0)
  value
}

///|
let m_search_iterator__index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"getIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getIndex()>
pub fn SearchIterator::index(self : SearchIterator) -> Int32 {
  let value = m_search_iterator__index.invoke_i32_0(self.0)
  value
}

///|
let m_search_iterator__is_overlapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"isOverlapping", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#isOverlapping()>
pub fn SearchIterator::is_overlapping(self : SearchIterator) -> Bool {
  let value = m_search_iterator__is_overlapping.invoke_bool_0(self.0)
  value
}

///|
let m_search_iterator__last : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"last", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#last()>
pub fn SearchIterator::last(self : SearchIterator) -> Int32 {
  let value = m_search_iterator__last.invoke_i32_0(self.0)
  value
}

///|
let m_search_iterator__match_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"getMatchLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getMatchLength()>
pub fn SearchIterator::match_length(self : SearchIterator) -> Int32 {
  let value = m_search_iterator__match_length.invoke_i32_0(self.0)
  value
}

///|
let m_search_iterator__match_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"getMatchStart", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getMatchStart()>
pub fn SearchIterator::match_start(self : SearchIterator) -> Int32 {
  let value = m_search_iterator__match_start.invoke_i32_0(self.0)
  value
}

///|
let m_search_iterator__matched_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"getMatchedText", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getMatchedText()>
pub fn SearchIterator::matched_text(self : SearchIterator) -> String? {
  let value = m_search_iterator__matched_text.invoke_string_0(self.0)
  value
}

///|
let m_search_iterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"<init>", b"(Ljava/text/CharacterIterator;Landroid/icu/text/BreakIterator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#SearchIterator(java.text.CharacterIterator,%20android.icu.text.BreakIterator)>
pub fn[T0 : @JavaText.IsCharacterIterator, T1 : IsBreakIterator] SearchIterator::new(
  target : T0,
  breaker : T1,
) -> SearchIterator {
  let args = m_search_iterator__new.borrow_args(2)
  let held0 = target.as_character_iterator().as_jobject()
  args.set_obj(0, held0)
  let held1 = breaker.as_break_iterator().as_jobject()
  args.set_obj(1, held1)
  let made = m_search_iterator__new.invoke_new(args)
  m_search_iterator__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SearchIterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SearchIterator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_search_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"next", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#next()>
pub fn SearchIterator::next(self : SearchIterator) -> Int32 {
  let value = m_search_iterator__next.invoke_i32_0(self.0)
  value
}

///|
let m_search_iterator__preceding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"preceding", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#preceding(int)>
pub fn SearchIterator::preceding(
  self : SearchIterator,
  position : Int32,
) -> Int32 {
  let value = m_search_iterator__preceding.invoke_i32_i32(self.0, position)
  value
}

///|
let m_search_iterator__previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"previous", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#previous()>
pub fn SearchIterator::previous(self : SearchIterator) -> Int32 {
  let value = m_search_iterator__previous.invoke_i32_0(self.0)
  value
}

///|
let m_search_iterator__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#reset()>
pub fn SearchIterator::reset(self : SearchIterator) -> Unit {
  m_search_iterator__reset.invoke_void_0(self.0)
}

///|
let m_search_iterator__set_break_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"setBreakIterator", b"(Landroid/icu/text/BreakIterator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setBreakIterator(android.icu.text.BreakIterator)>
pub fn[T : IsBreakIterator] SearchIterator::set_break_iterator(
  self : SearchIterator,
  breakiter : T,
) -> Unit {
  m_search_iterator__set_break_iterator.invoke_void_obj(
    self.0,
    breakiter.as_break_iterator().as_jobject(),
  )
}

///|
let m_search_iterator__set_element_comparison_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"setElementComparisonType", b"(Landroid/icu/text/SearchIterator$ElementComparisonType;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setElementComparisonType(android.icu.text.SearchIterator.ElementComparisonType)>
pub fn[T : IsSearchIterator_ElementComparisonType] SearchIterator::set_element_comparison_type(
  self : SearchIterator,
  type_ : T,
) -> Unit {
  m_search_iterator__set_element_comparison_type.invoke_void_obj(
    self.0,
    type_.as_search_iterator_element_comparison_type().as_jobject(),
  )
}

///|
let m_search_iterator__set_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"setIndex", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setIndex(int)>
pub fn SearchIterator::set_index(
  self : SearchIterator,
  position : Int32,
) -> Unit {
  m_search_iterator__set_index.invoke_void_i32(self.0, position)
}

///|
let m_search_iterator__set_match_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"setMatchLength", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setMatchLength(int)>
pub fn SearchIterator::set_match_length(
  self : SearchIterator,
  length : Int32,
) -> Unit {
  m_search_iterator__set_match_length.invoke_void_i32(self.0, length)
}

///|
let m_search_iterator__set_overlapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"setOverlapping", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setOverlapping(boolean)>
pub fn SearchIterator::set_overlapping(
  self : SearchIterator,
  allow_overlap : Bool,
) -> Unit {
  m_search_iterator__set_overlapping.invoke_void_bool(self.0, allow_overlap)
}

///|
let m_search_iterator__set_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"setTarget", b"(Ljava/text/CharacterIterator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#setTarget(java.text.CharacterIterator)>
pub fn[T : @JavaText.IsCharacterIterator] SearchIterator::set_target(
  self : SearchIterator,
  text : T,
) -> Unit {
  m_search_iterator__set_target.invoke_void_obj(
    self.0,
    text.as_character_iterator().as_jobject(),
  )
}

///|
let m_search_iterator__target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator", b"getTarget", b"()Ljava/text/CharacterIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator#getTarget()>
pub fn SearchIterator::target(
  self : SearchIterator,
) -> @JavaText.CharacterIterator? {
  let value = m_search_iterator__target.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaText.CharacterIterator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchIterator::cast(
  obj : T,
) -> SearchIterator? {
  @JniRuntime.cast(obj.as_jobject())
}
