///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator>
/// java: android.icu.text.UCharacterIterator
pub struct UCharacterIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UCharacterIterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UCharacterIterator with fn from_jobject(obj) {
  UCharacterIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for UCharacterIterator with fn static_class_name() {
  Some(b"android/icu/text/UCharacterIterator")
}

///|
pub impl Eq for UCharacterIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UCharacterIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UCharacterIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UCharacterIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UCharacterIterator with Eq::{equal, not_equal}

///|
pub extend UCharacterIterator with Hash::{hash_combine, hash}

///|
pub extend UCharacterIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for UCharacterIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UCharacterIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UCharacterIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsUCharacterIterator {
  fn as_u_character_iterator(Self) -> UCharacterIterator
}

///|
pub impl IsUCharacterIterator for UCharacterIterator with fn as_u_character_iterator(
  self,
) {
  self
}

///|
pub extend UCharacterIterator with IsUCharacterIterator::{
  as_u_character_iterator,
}

///|
pub impl @JavaLang.IsCloneable for UCharacterIterator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend UCharacterIterator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for UCharacterIterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UCharacterIterator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#DONE>
pub const UCharacterIterator_DONE : Int32 = -1

///|
let m_u_character_iterator__character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getCharacterIterator", b"()Ljava/text/CharacterIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getCharacterIterator()>
pub fn UCharacterIterator::character_iterator(
  self : UCharacterIterator,
) -> @JavaText.CharacterIterator? {
  let value = m_u_character_iterator__character_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaText.CharacterIterator::from_jobject(obj))
  }
}

///|
let m_u_character_iterator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#clone()>
pub fn UCharacterIterator::clone(
  self : UCharacterIterator,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_u_character_iterator__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_u_character_iterator__current : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"current", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#current()>
pub fn UCharacterIterator::current(self : UCharacterIterator) -> Int32 {
  let value = m_u_character_iterator__current.invoke_i32_0(self.0)
  value
}

///|
let m_u_character_iterator__current_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"currentCodePoint", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#currentCodePoint()>
pub fn UCharacterIterator::current_code_point(
  self : UCharacterIterator,
) -> Int32 {
  let value = m_u_character_iterator__current_code_point.invoke_i32_0(self.0)
  value
}

///|
let m_u_character_iterator__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getInstance", b"(Landroid/icu/text/Replaceable;)Landroid/icu/text/UCharacterIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getInstance(android.icu.text.Replaceable)>
pub fn[T : IsReplaceable] UCharacterIterator::get_instance(
  source : T,
) -> UCharacterIterator? {
  let value = m_u_character_iterator__get_instance.invoke_static_obj_obj(
    source.as_replaceable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UCharacterIterator::from_jobject(obj))
  }
}

///|
let m_u_character_iterator__get_instance_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getInstance", b"([C)Landroid/icu/text/UCharacterIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getInstance(char[])>
pub fn UCharacterIterator::get_instance_array_char(
  source : @JniRuntime.JCharArray,
) -> UCharacterIterator? {
  let value = m_u_character_iterator__get_instance_array_char.invoke_static_obj_obj(
    source.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UCharacterIterator::from_jobject(obj))
  }
}

///|
let m_u_character_iterator__get_instance_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getInstance", b"([CII)Landroid/icu/text/UCharacterIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getInstance(char[],%20int,%20int)>
pub fn UCharacterIterator::get_instance_array_char_int_int(
  source : @JniRuntime.JCharArray,
  start : Int32,
  limit : Int32,
) -> UCharacterIterator? {
  let args = m_u_character_iterator__get_instance_array_char_int_int.borrow_args(
    3,
  )
  let held0 = source.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, limit)
  let value = m_u_character_iterator__get_instance_array_char_int_int.invoke_static_obj(
    args,
  )
  m_u_character_iterator__get_instance_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(UCharacterIterator::from_jobject(obj))
  }
}

///|
let m_u_character_iterator__get_instance_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getInstance", b"(Ljava/text/CharacterIterator;)Landroid/icu/text/UCharacterIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getInstance(java.text.CharacterIterator)>
pub fn[T : @JavaText.IsCharacterIterator] UCharacterIterator::get_instance_character_iterator(
  source : T,
) -> UCharacterIterator? {
  let value = m_u_character_iterator__get_instance_character_iterator.invoke_static_obj_obj(
    source.as_character_iterator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UCharacterIterator::from_jobject(obj))
  }
}

///|
let m_u_character_iterator__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getInstance", b"(Ljava/lang/String;)Landroid/icu/text/UCharacterIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getInstance(java.lang.String)>
pub fn UCharacterIterator::get_instance_string(
  source : String,
) -> UCharacterIterator? {
  let args = m_u_character_iterator__get_instance_string.borrow_args(1)
  args.set_string(0, source)
  let value = m_u_character_iterator__get_instance_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_u_character_iterator__get_instance_string.release_args()
  match value {
    None => None
    Some(obj) => Some(UCharacterIterator::from_jobject(obj))
  }
}

///|
let m_u_character_iterator__get_instance_string_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getInstance", b"(Ljava/lang/StringBuffer;)Landroid/icu/text/UCharacterIterator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getInstance(java.lang.StringBuffer)>
pub fn[T : @JavaLang.IsStringBuffer] UCharacterIterator::get_instance_string_buffer(
  source : T,
) -> UCharacterIterator? {
  let value = m_u_character_iterator__get_instance_string_buffer.invoke_static_obj_obj(
    source.as_string_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UCharacterIterator::from_jobject(obj))
  }
}

///|
let m_u_character_iterator__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getText", b"([C)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getText(char[])>
pub fn UCharacterIterator::get_text(
  self : UCharacterIterator,
  fill_in : @JniRuntime.JCharArray,
) -> Int32 {
  let value = m_u_character_iterator__get_text.invoke_i32_obj(
    self.0,
    fill_in.as_jobject(),
  )
  value
}

///|
let m_u_character_iterator__get_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getText", b"([CI)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getText(char[],%20int)>
pub fn UCharacterIterator::get_text_int(
  self : UCharacterIterator,
  arg0 : @JniRuntime.JCharArray,
  arg1 : Int32,
) -> Int32 {
  let value = m_u_character_iterator__get_text_int.invoke_i32_obj_i32(
    self.0,
    arg0.as_jobject(),
    arg1,
  )
  value
}

///|
let m_u_character_iterator__index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getIndex()>
pub fn UCharacterIterator::index(self : UCharacterIterator) -> Int32 {
  let value = m_u_character_iterator__index.invoke_i32_0(self.0)
  value
}

///|
let m_u_character_iterator__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getLength()>
pub fn UCharacterIterator::length(self : UCharacterIterator) -> Int32 {
  let value = m_u_character_iterator__length.invoke_i32_0(self.0)
  value
}

///|
let m_u_character_iterator__move_code_point_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"moveCodePointIndex", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#moveCodePointIndex(int)>
pub fn UCharacterIterator::move_code_point_index(
  self : UCharacterIterator,
  delta : Int32,
) -> Int32 {
  let value = m_u_character_iterator__move_code_point_index.invoke_i32_i32(
    self.0,
    delta,
  )
  value
}

///|
let m_u_character_iterator__move_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"moveIndex", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#moveIndex(int)>
pub fn UCharacterIterator::move_index(
  self : UCharacterIterator,
  delta : Int32,
) -> Int32 {
  let value = m_u_character_iterator__move_index.invoke_i32_i32(self.0, delta)
  value
}

///|
let m_u_character_iterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#UCharacterIterator()>
pub fn UCharacterIterator::new() -> UCharacterIterator {
  let made = m_u_character_iterator__new.invoke_new_0()
  match made {
    Some(obj) => UCharacterIterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UCharacterIterator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_u_character_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"next", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#next()>
pub fn UCharacterIterator::next(self : UCharacterIterator) -> Int32 {
  let value = m_u_character_iterator__next.invoke_i32_0(self.0)
  value
}

///|
let m_u_character_iterator__next_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"nextCodePoint", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#nextCodePoint()>
pub fn UCharacterIterator::next_code_point(self : UCharacterIterator) -> Int32 {
  let value = m_u_character_iterator__next_code_point.invoke_i32_0(self.0)
  value
}

///|
let m_u_character_iterator__previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"previous", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#previous()>
pub fn UCharacterIterator::previous(self : UCharacterIterator) -> Int32 {
  let value = m_u_character_iterator__previous.invoke_i32_0(self.0)
  value
}

///|
let m_u_character_iterator__previous_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"previousCodePoint", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#previousCodePoint()>
pub fn UCharacterIterator::previous_code_point(
  self : UCharacterIterator,
) -> Int32 {
  let value = m_u_character_iterator__previous_code_point.invoke_i32_0(self.0)
  value
}

///|
let m_u_character_iterator__set_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"setIndex", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#setIndex(int)>
pub fn UCharacterIterator::set_index(
  self : UCharacterIterator,
  arg0 : Int32,
) -> Unit {
  m_u_character_iterator__set_index.invoke_void_i32(self.0, arg0)
}

///|
let m_u_character_iterator__set_to_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"setToLimit", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#setToLimit()>
pub fn UCharacterIterator::set_to_limit(self : UCharacterIterator) -> Unit {
  m_u_character_iterator__set_to_limit.invoke_void_0(self.0)
}

///|
let m_u_character_iterator__set_to_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"setToStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#setToStart()>
pub fn UCharacterIterator::set_to_start(self : UCharacterIterator) -> Unit {
  m_u_character_iterator__set_to_start.invoke_void_0(self.0)
}

///|
let m_u_character_iterator__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UCharacterIterator", b"getText", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UCharacterIterator#getText()>
pub fn UCharacterIterator::text(self : UCharacterIterator) -> String? {
  let value = m_u_character_iterator__text.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UCharacterIterator::cast(
  obj : T,
) -> UCharacterIterator? {
  @JniRuntime.cast(obj.as_jobject())
}
