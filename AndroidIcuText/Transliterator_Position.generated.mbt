///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position>
/// java: android.icu.text.Transliterator$Position
pub struct Transliterator_Position(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Transliterator_Position with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Transliterator_Position with fn from_jobject(
  obj,
) {
  Transliterator_Position(obj)
}

///|
pub impl @JniRuntime.JavaObject for Transliterator_Position with fn static_class_name() {
  Some(b"android/icu/text/Transliterator$Position")
}

///|
pub impl Eq for Transliterator_Position with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Transliterator_Position with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Transliterator_Position with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Transliterator_Position with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Transliterator_Position with Eq::{equal, not_equal}

///|
pub extend Transliterator_Position with Hash::{hash_combine, hash}

///|
pub extend Transliterator_Position with Show::{output, to_string}

///|
pub impl @debug.Debug for Transliterator_Position with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Transliterator_Position",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Transliterator_Position with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransliterator_Position {
  fn as_transliterator_position(Self) -> Transliterator_Position
}

///|
pub impl IsTransliterator_Position for Transliterator_Position with fn as_transliterator_position(
  self,
) {
  self
}

///|
pub extend Transliterator_Position with IsTransliterator_Position::{
  as_transliterator_position,
}

///|
pub impl @JavaLang.IsObject for Transliterator_Position with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Transliterator_Position with @JavaLang.IsObject::{as_object}

///|
let f_transliterator_position__context_limit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Transliterator$Position", b"contextLimit", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#contextLimit>
pub fn Transliterator_Position::get_context_limit(
  self : Transliterator_Position,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_transliterator_position__context_limit.get_i32(self.0)
}

///|
pub fn Transliterator_Position::context_limit_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn Transliterator_Position::set_context_limit(
  self : Transliterator_Position,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_transliterator_position__context_limit.set_i32(self.0, value)
}

///|
let f_transliterator_position__context_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Transliterator$Position", b"contextStart", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#contextStart>
pub fn Transliterator_Position::get_context_start(
  self : Transliterator_Position,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_transliterator_position__context_start.get_i32(self.0)
}

///|
pub fn Transliterator_Position::context_start_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn Transliterator_Position::set_context_start(
  self : Transliterator_Position,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_transliterator_position__context_start.set_i32(self.0, value)
}

///|
let f_transliterator_position__limit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Transliterator$Position", b"limit", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#limit>
pub fn Transliterator_Position::get_limit(
  self : Transliterator_Position,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_transliterator_position__limit.get_i32(self.0)
}

///|
pub fn Transliterator_Position::limit_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn Transliterator_Position::set_limit(
  self : Transliterator_Position,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_transliterator_position__limit.set_i32(self.0, value)
}

///|
let f_transliterator_position__start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Transliterator$Position", b"start", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#start>
pub fn Transliterator_Position::get_start(
  self : Transliterator_Position,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_transliterator_position__start.get_i32(self.0)
}

///|
pub fn Transliterator_Position::start_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn Transliterator_Position::set_start(
  self : Transliterator_Position,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_transliterator_position__start.set_i32(self.0, value)
}

///|
let m_transliterator_position__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Transliterator_Position::equals(
  self : Transliterator_Position,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator_position__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn Transliterator_Position::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator_position__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#hashCode()>
pub fn Transliterator_Position::hash_code(
  self : Transliterator_Position,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator_position__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Transliterator_Position::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator_position__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#Position()>
pub fn Transliterator_Position::new() -> Transliterator_Position raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_transliterator_position__new.invoke_new_0()
  match made {
    Some(obj) => Transliterator_Position::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Transliterator_Position::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Transliterator_Position::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator_position__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"<init>", b"(III)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#Position(int,%20int,%20int)>
pub fn Transliterator_Position::new_int_int_int(
  context_start : Int32,
  context_limit : Int32,
  start : Int32,
) -> Transliterator_Position raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator_position__new_int_int_int.borrow_args(3)
  args.set_i32(0, context_start)
  args.set_i32(1, context_limit)
  args.set_i32(2, start)
  let made = m_transliterator_position__new_int_int_int.invoke_new(args)
  m_transliterator_position__new_int_int_int.release_args()
  match made {
    Some(obj) => Transliterator_Position::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Transliterator_Position::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Transliterator_Position::new_int_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator_position__new_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"<init>", b"(IIII)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#Position(int,%20int,%20int,%20int)>
pub fn Transliterator_Position::new_int_int_int_int(
  context_start : Int32,
  context_limit : Int32,
  start : Int32,
  limit : Int32,
) -> Transliterator_Position raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_transliterator_position__new_int_int_int_int.borrow_args(4)
  args.set_i32(0, context_start)
  args.set_i32(1, context_limit)
  args.set_i32(2, start)
  args.set_i32(3, limit)
  let made = m_transliterator_position__new_int_int_int_int.invoke_new(args)
  m_transliterator_position__new_int_int_int_int.release_args()
  match made {
    Some(obj) => Transliterator_Position::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Transliterator_Position::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Transliterator_Position::new_int_int_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator_position__new_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"<init>", b"(Landroid/icu/text/Transliterator$Position;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#Position(android.icu.text.Transliterator.Position)>
pub fn[T : IsTransliterator_Position] Transliterator_Position::new_position(
  pos : T,
) -> Transliterator_Position raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_transliterator_position__new_position.invoke_new_obj(
    pos.as_transliterator_position().as_jobject(),
  )
  match made {
    Some(obj) => Transliterator_Position::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Transliterator_Position::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Transliterator_Position::new_position_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator_position__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"set", b"(Landroid/icu/text/Transliterator$Position;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#set(android.icu.text.Transliterator.Position)>
pub fn[T : IsTransliterator_Position] Transliterator_Position::set(
  self : Transliterator_Position,
  pos : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_transliterator_position__set.invoke_void_obj(
    self.0,
    pos.as_transliterator_position().as_jobject(),
  )
}

///|
pub fn Transliterator_Position::set_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator_position__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#toString()>
pub fn Transliterator_Position::to_string_(
  self : Transliterator_Position,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_transliterator_position__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn Transliterator_Position::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_transliterator_position__validate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Transliterator$Position", b"validate", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Transliterator.Position#validate(int)>
pub fn Transliterator_Position::validate(
  self : Transliterator_Position,
  length : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_transliterator_position__validate.invoke_void_i32(self.0, length)
}

///|
pub fn Transliterator_Position::validate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Transliterator_Position::cast(
  obj : T,
) -> Transliterator_Position? {
  @JniRuntime.cast(obj.as_jobject())
}
