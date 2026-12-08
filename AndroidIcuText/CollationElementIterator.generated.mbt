///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator>
/// java: android.icu.text.CollationElementIterator
pub struct CollationElementIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CollationElementIterator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollationElementIterator with fn from_jobject(
  obj,
) {
  CollationElementIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollationElementIterator with fn static_class_name() {
  Some(b"android/icu/text/CollationElementIterator")
}

///|
pub impl Eq for CollationElementIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CollationElementIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollationElementIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollationElementIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollationElementIterator with Eq::{equal, not_equal}

///|
pub extend CollationElementIterator with Hash::{hash_combine, hash}

///|
pub extend CollationElementIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for CollationElementIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CollationElementIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CollationElementIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollationElementIterator {
  fn as_collation_element_iterator(Self) -> CollationElementIterator
}

///|
pub impl IsCollationElementIterator for CollationElementIterator with fn as_collation_element_iterator(
  self,
) {
  self
}

///|
pub extend CollationElementIterator with IsCollationElementIterator::{
  as_collation_element_iterator,
}

///|
pub impl @JavaLang.IsObject for CollationElementIterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollationElementIterator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#IGNORABLE>
pub const CollationElementIterator_IGNORABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#NULLORDER>
pub const CollationElementIterator_NULLORDER : Int32 = -1

///|
let m_collation_element_iterator__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CollationElementIterator::equals(
  self : CollationElementIterator,
  that : T,
) -> Bool {
  let value = m_collation_element_iterator__equals.invoke_bool_obj(
    self.0,
    that.as_object().as_jobject(),
  )
  value
}

///|
let m_collation_element_iterator__get_max_expansion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"getMaxExpansion", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#getMaxExpansion(int)>
pub fn CollationElementIterator::get_max_expansion(
  self : CollationElementIterator,
  ce : Int32,
) -> Int32 {
  let value = m_collation_element_iterator__get_max_expansion.invoke_i32_i32(
    self.0,
    ce,
  )
  value
}

///|
let m_collation_element_iterator__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#hashCode()>
pub fn CollationElementIterator::hash_code(
  self : CollationElementIterator,
) -> Int32 {
  let value = m_collation_element_iterator__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_collation_element_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"next", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#next()>
pub fn CollationElementIterator::next(self : CollationElementIterator) -> Int32 {
  let value = m_collation_element_iterator__next.invoke_i32_0(self.0)
  value
}

///|
let m_collation_element_iterator__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"getOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#getOffset()>
pub fn CollationElementIterator::offset(
  self : CollationElementIterator,
) -> Int32 {
  let value = m_collation_element_iterator__offset.invoke_i32_0(self.0)
  value
}

///|
let m_collation_element_iterator__previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"previous", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#previous()>
pub fn CollationElementIterator::previous(
  self : CollationElementIterator,
) -> Int32 {
  let value = m_collation_element_iterator__previous.invoke_i32_0(self.0)
  value
}

///|
let m_collation_element_iterator__primary_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"primaryOrder", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#primaryOrder(int)>
pub fn CollationElementIterator::primary_order(ce : Int32) -> Int32 {
  let args = m_collation_element_iterator__primary_order.borrow_args(1)
  args.set_i32(0, ce)
  let value = m_collation_element_iterator__primary_order.invoke_static_i32(
    args,
  )
  m_collation_element_iterator__primary_order.release_args()
  value
}

///|
let m_collation_element_iterator__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#reset()>
pub fn CollationElementIterator::reset(self : CollationElementIterator) -> Unit {
  m_collation_element_iterator__reset.invoke_void_0(self.0)
}

///|
let m_collation_element_iterator__secondary_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"secondaryOrder", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#secondaryOrder(int)>
pub fn CollationElementIterator::secondary_order(ce : Int32) -> Int32 {
  let args = m_collation_element_iterator__secondary_order.borrow_args(1)
  args.set_i32(0, ce)
  let value = m_collation_element_iterator__secondary_order.invoke_static_i32(
    args,
  )
  m_collation_element_iterator__secondary_order.release_args()
  value
}

///|
let m_collation_element_iterator__set_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"setOffset", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#setOffset(int)>
pub fn CollationElementIterator::set_offset(
  self : CollationElementIterator,
  new_offset : Int32,
) -> Unit {
  m_collation_element_iterator__set_offset.invoke_void_i32(self.0, new_offset)
}

///|
let m_collation_element_iterator__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"setText", b"(Landroid/icu/text/UCharacterIterator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#setText(android.icu.text.UCharacterIterator)>
pub fn[T : IsUCharacterIterator] CollationElementIterator::set_text(
  self : CollationElementIterator,
  source : T,
) -> Unit {
  m_collation_element_iterator__set_text.invoke_void_obj(
    self.0,
    source.as_u_character_iterator().as_jobject(),
  )
}

///|
let m_collation_element_iterator__set_text_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"setText", b"(Ljava/text/CharacterIterator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#setText(java.text.CharacterIterator)>
pub fn[T : @JavaText.IsCharacterIterator] CollationElementIterator::set_text_character_iterator(
  self : CollationElementIterator,
  source : T,
) -> Unit {
  m_collation_element_iterator__set_text_character_iterator.invoke_void_obj(
    self.0,
    source.as_character_iterator().as_jobject(),
  )
}

///|
let m_collation_element_iterator__set_text_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"setText", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#setText(java.lang.String)>
pub fn CollationElementIterator::set_text_string(
  self : CollationElementIterator,
  source : String,
) -> Unit {
  let args = m_collation_element_iterator__set_text_string.borrow_args(1)
  args.set_string(0, source)
  m_collation_element_iterator__set_text_string.invoke_void(self.0, args)
  args.drop_locals()
  m_collation_element_iterator__set_text_string.release_args()
}

///|
let m_collation_element_iterator__tertiary_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CollationElementIterator", b"tertiaryOrder", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationElementIterator#tertiaryOrder(int)>
pub fn CollationElementIterator::tertiary_order(ce : Int32) -> Int32 {
  let args = m_collation_element_iterator__tertiary_order.borrow_args(1)
  args.set_i32(0, ce)
  let value = m_collation_element_iterator__tertiary_order.invoke_static_i32(
    args,
  )
  m_collation_element_iterator__tertiary_order.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CollationElementIterator::cast(
  obj : T,
) -> CollationElementIterator? {
  @JniRuntime.cast(obj.as_jobject())
}
