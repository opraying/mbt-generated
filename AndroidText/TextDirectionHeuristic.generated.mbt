///|
/// Interface for objects that use a heuristic for guessing at the paragraph direction by examining text.
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristic>
/// java: android.text.TextDirectionHeuristic
pub struct TextDirectionHeuristic(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextDirectionHeuristic with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextDirectionHeuristic with fn from_jobject(
  obj,
) {
  TextDirectionHeuristic(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextDirectionHeuristic with fn static_class_name() {
  Some(b"android/text/TextDirectionHeuristic")
}

///|
pub impl Eq for TextDirectionHeuristic with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextDirectionHeuristic with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextDirectionHeuristic with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextDirectionHeuristic with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextDirectionHeuristic with Eq::{equal, not_equal}

///|
pub extend TextDirectionHeuristic with Hash::{hash_combine, hash}

///|
pub extend TextDirectionHeuristic with Show::{output, to_string}

///|
pub impl @debug.Debug for TextDirectionHeuristic with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextDirectionHeuristic",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextDirectionHeuristic with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextDirectionHeuristic {
  fn as_text_direction_heuristic(Self) -> TextDirectionHeuristic
}

///|
pub impl IsTextDirectionHeuristic for TextDirectionHeuristic with fn as_text_direction_heuristic(
  self,
) {
  self
}

///|
pub extend TextDirectionHeuristic with IsTextDirectionHeuristic::{
  as_text_direction_heuristic,
}

///|
pub impl @JavaLang.IsObject for TextDirectionHeuristic with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextDirectionHeuristic with @JavaLang.IsObject::{as_object}

///|
let m_text_direction_heuristic__is_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextDirectionHeuristic", b"isRtl", b"(Ljava/lang/CharSequence;II)Z",
  false,
)

///|
/// Guess if a `CharSequence` is in the RTL direction or not.
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristic#isRtl(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextDirectionHeuristic::is_rtl(
  self : TextDirectionHeuristic,
  cs : T,
  start : Int32,
  count : Int32,
) -> Bool {
  let args = m_text_direction_heuristic__is_rtl.borrow_args(3)
  let held0 = cs.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  let value = m_text_direction_heuristic__is_rtl.invoke_bool(self.0, args)
  m_text_direction_heuristic__is_rtl.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_direction_heuristic__is_rtl_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextDirectionHeuristic", b"isRtl", b"([CII)Z", false,
)

///|
/// Guess if a chars array is in the RTL direction or not.
/// Docs: <https://developer.android.com/reference/android/text/TextDirectionHeuristic#isRtl(char[],%20int,%20int)>
pub fn TextDirectionHeuristic::is_rtl_array_char_int_int(
  self : TextDirectionHeuristic,
  array : @JniRuntime.JCharArray,
  start : Int32,
  count : Int32,
) -> Bool {
  let args = m_text_direction_heuristic__is_rtl_array_char_int_int.borrow_args(
    3,
  )
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  let value = m_text_direction_heuristic__is_rtl_array_char_int_int.invoke_bool(
    self.0,
    args,
  )
  m_text_direction_heuristic__is_rtl_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TextDirectionHeuristic::cast(
  obj : T,
) -> TextDirectionHeuristic? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.TextDirectionHeuristic`.
pub fn TextDirectionHeuristic::implement(
  is_rtl_array_char_int_int? : (@JniRuntime.JCharArray?, Int32, Int32) -> Bool raise?,
  is_rtl? : (@JavaLang.CharSequence?, Int32, Int32) -> Bool raise?,
) -> TextDirectionHeuristic raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/TextDirectionHeuristic"],
    (__sig, __args) => {
      if __sig == "isRtl([CII)Z" && __args.length() >= 3 {
        match is_rtl_array_char_int_int {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @JniRuntime.JCharArray? = match __args[0] {
              None => None
              Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig == "isRtl(Ljava/lang/CharSequence;II)Z" &&
        __args.length() >= 3 {
        match is_rtl {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else {
        None
      }
    },
  )
  TextDirectionHeuristic::from_jobject(__proxy)
}
