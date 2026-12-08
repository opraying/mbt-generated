///|
/// A `CharSequence` is a readable sequence of `char` values.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence>
/// java: java.lang.CharSequence
pub struct CharSequence(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharSequence with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharSequence with fn from_jobject(obj) {
  CharSequence(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharSequence with fn static_class_name() {
  Some(b"java/lang/CharSequence")
}

///|
pub impl Eq for CharSequence with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharSequence with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharSequence with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharSequence with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharSequence with Eq::{equal, not_equal}

///|
pub extend CharSequence with Hash::{hash_combine, hash}

///|
pub extend CharSequence with Show::{output, to_string}

///|
pub impl @debug.Debug for CharSequence with fn to_repr(self) {
  @debug.Repr::opaque_("CharSequence", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CharSequence with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharSequence {
  fn as_char_sequence(Self) -> CharSequence
}

///|
pub impl IsCharSequence for CharSequence with fn as_char_sequence(self) {
  self
}

///|
pub extend CharSequence with IsCharSequence::{as_char_sequence}

///|
pub impl IsObject for CharSequence with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend CharSequence with IsObject::{as_object}

///|
let m_char_sequence__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/CharSequence", b"charAt", b"(I)C", false,
)

///|
/// Returns the `char` value at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#charAt(int)>
pub fn CharSequence::char_at(self : CharSequence, index : Int32) -> UInt16 {
  let value = m_char_sequence__char_at.invoke_char_i32(self.0, index)
  value
}

///|
let m_char_sequence__chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/CharSequence", b"chars", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn CharSequence::chars(self : CharSequence) -> @JavaUtilStream.IntStream {
  let value = m_char_sequence__chars.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_char_sequence__code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/CharSequence", b"codePoints", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn CharSequence::code_points(
  self : CharSequence,
) -> @JavaUtilStream.IntStream {
  let value = m_char_sequence__code_points.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_char_sequence__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/CharSequence", b"compare", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I",
  true,
)

///|
/// Compares two `CharSequence` instances lexicographically.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#compare(java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T0 : ToCharSequence, T1 : ToCharSequence] CharSequence::compare(
  cs1 : T0,
  cs2 : T1,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_char_sequence__compare.borrow_args(2)
  let held0 = cs1.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = cs2.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_char_sequence__compare.invoke_static_i32(args)
  m_char_sequence__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn CharSequence::compare_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_char_sequence__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/CharSequence", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn CharSequence::is_empty(
  self : CharSequence,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_char_sequence__is_empty.invoke_bool_0(self.0)
  value
}

///|
pub fn CharSequence::is_empty_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_char_sequence__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/CharSequence", b"length", b"()I", false,
)

///|
/// Returns the length of this character sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#length()>
pub fn CharSequence::length(self : CharSequence) -> Int32 {
  let value = m_char_sequence__length.invoke_i32_0(self.0)
  value
}

///|
let m_char_sequence__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/CharSequence", b"subSequence", b"(II)Ljava/lang/CharSequence;", false,
)

///|
/// Returns a `CharSequence` that is a subsequence of this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#subSequence(int,%20int)>
pub fn CharSequence::sub_sequence(
  self : CharSequence,
  start : Int32,
  end : Int32,
) -> CharSequence {
  let value = m_char_sequence__sub_sequence.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CharSequence::from_jobject(obj)
  }
}

///|
let m_char_sequence__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/CharSequence", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string containing the characters in this sequence in the same order as this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#toString()>
pub fn CharSequence::to_string_(self : CharSequence) -> String {
  let value = m_char_sequence__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub impl ToCharSequence for CharSequence with fn to_char_sequence(self) {
  self.0
}

///|
pub extend CharSequence with ToCharSequence::{to_char_sequence}

///|
pub fn[T : @JniRuntime.JavaObject] CharSequence::cast(obj : T) -> CharSequence? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.CharSequence`.
pub fn CharSequence::implement(
  length? : () -> Int32 raise?,
  char_at? : (Int32) -> UInt16 raise?,
  sub_sequence~ : (Int32, Int32) -> CharSequence raise?,
) -> CharSequence raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/CharSequence"], (
    __sig,
    __args,
  ) => {
    if __sig == "length()I" {
      match length {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "charAt(I)C" && __args.length() >= 1 {
      match char_at {
        None => Some(@JniRuntime.box_char((0 : UInt16)))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          Some(@JniRuntime.box_char(__cb(__a0)))
        }
      }
    } else if __sig == "subSequence(II)Ljava/lang/CharSequence;" &&
      __args.length() >= 2 {
      let __a0 = @JniRuntime.unbox_int(__args[0])
      let __a1 = @JniRuntime.unbox_int(__args[1])
      Some(sub_sequence(__a0, __a1).as_jobject())
    } else {
      None
    }
  })
  CharSequence::from_jobject(__proxy)
}
