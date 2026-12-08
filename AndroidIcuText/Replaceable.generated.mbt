///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable>
/// java: android.icu.text.Replaceable
pub struct Replaceable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Replaceable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Replaceable with fn from_jobject(obj) {
  Replaceable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Replaceable with fn static_class_name() {
  Some(b"android/icu/text/Replaceable")
}

///|
pub impl Eq for Replaceable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Replaceable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Replaceable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Replaceable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Replaceable with Eq::{equal, not_equal}

///|
pub extend Replaceable with Hash::{hash_combine, hash}

///|
pub extend Replaceable with Show::{output, to_string}

///|
pub impl @debug.Debug for Replaceable with fn to_repr(self) {
  @debug.Repr::opaque_("Replaceable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Replaceable with @debug.Debug::{to_repr}

///|
pub(open) trait IsReplaceable {
  fn as_replaceable(Self) -> Replaceable
}

///|
pub impl IsReplaceable for Replaceable with fn as_replaceable(self) {
  self
}

///|
pub extend Replaceable with IsReplaceable::{as_replaceable}

///|
pub impl @JavaLang.IsObject for Replaceable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Replaceable with @JavaLang.IsObject::{as_object}

///|
let m_replaceable__char32at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Replaceable", b"char32At", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable#char32At(int)>
pub fn Replaceable::char32at(self : Replaceable, arg0 : Int32) -> Int32 {
  let value = m_replaceable__char32at.invoke_i32_i32(self.0, arg0)
  value
}

///|
let m_replaceable__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Replaceable", b"charAt", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable#charAt(int)>
pub fn Replaceable::char_at(self : Replaceable, arg0 : Int32) -> UInt16 {
  let value = m_replaceable__char_at.invoke_char_i32(self.0, arg0)
  value
}

///|
let m_replaceable__copy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Replaceable", b"copy", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable#copy(int,%20int,%20int)>
pub fn Replaceable::copy(
  self : Replaceable,
  arg0 : Int32,
  arg1 : Int32,
  arg2 : Int32,
) -> Unit {
  let args = m_replaceable__copy.borrow_args(3)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  m_replaceable__copy.invoke_void(self.0, args)
  m_replaceable__copy.release_args()
}

///|
let m_replaceable__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Replaceable", b"getChars", b"(II[CI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable#getChars(int,%20int,%20char[],%20int)>
pub fn Replaceable::get_chars(
  self : Replaceable,
  arg0 : Int32,
  arg1 : Int32,
  arg2 : @JniRuntime.JCharArray,
  arg3 : Int32,
) -> Unit {
  let args = m_replaceable__get_chars.borrow_args(4)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, arg3)
  m_replaceable__get_chars.invoke_void(self.0, args)
  m_replaceable__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_replaceable__has_meta_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Replaceable", b"hasMetaData", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable#hasMetaData()>
pub fn Replaceable::has_meta_data(self : Replaceable) -> Bool {
  let value = m_replaceable__has_meta_data.invoke_bool_0(self.0)
  value
}

///|
let m_replaceable__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Replaceable", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable#length()>
pub fn Replaceable::length(self : Replaceable) -> Int32 {
  let value = m_replaceable__length.invoke_i32_0(self.0)
  value
}

///|
let m_replaceable__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Replaceable", b"replace", b"(IILjava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable#replace(int,%20int,%20java.lang.String)>
pub fn Replaceable::replace(
  self : Replaceable,
  start : Int32,
  end : Int32,
  str : String,
) -> Unit {
  let args = m_replaceable__replace.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  args.set_string(2, str)
  m_replaceable__replace.invoke_void(self.0, args)
  args.drop_locals()
  m_replaceable__replace.release_args()
}

///|
let m_replaceable__replace_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Replaceable", b"replace", b"(II[CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Replaceable#replace(int,%20int,%20char[],%20int,%20int)>
pub fn Replaceable::replace_array_char_int_int(
  self : Replaceable,
  arg0 : Int32,
  arg1 : Int32,
  arg2 : @JniRuntime.JCharArray,
  arg3 : Int32,
  arg4 : Int32,
) -> Unit {
  let args = m_replaceable__replace_array_char_int_int.borrow_args(5)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, arg3)
  args.set_i32(4, arg4)
  m_replaceable__replace_array_char_int_int.invoke_void(self.0, args)
  m_replaceable__replace_array_char_int_int.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] Replaceable::cast(obj : T) -> Replaceable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.icu.text.Replaceable`.
pub fn Replaceable::implement(
  length? : () -> Int32 raise?,
  char_at? : (Int32) -> UInt16 raise?,
  char32at? : (Int32) -> Int32 raise?,
  get_chars? : (Int32, Int32, @JniRuntime.JCharArray?, Int32) -> Unit raise?,
  replace? : (Int32, Int32, String?) -> Unit raise?,
  replace_array_char_int_int? : (
    Int32,
    Int32,
    @JniRuntime.JCharArray?,
    Int32,
    Int32,
  ) -> Unit raise?,
  copy? : (Int32, Int32, Int32) -> Unit raise?,
  has_meta_data? : () -> Bool raise?,
) -> Replaceable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/icu/text/Replaceable"], (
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
    } else if __sig == "char32At(I)I" && __args.length() >= 1 {
      match char32at {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          Some(@JniRuntime.box_int(__cb(__a0)))
        }
      }
    } else if __sig == "getChars(II[CI)V" && __args.length() >= 4 {
      match get_chars {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 : @JniRuntime.JCharArray? = match __args[2] {
            None => None
            Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
          }
          let __a3 = @JniRuntime.unbox_int(__args[3])
          __cb(__a0, __a1, __a2, __a3)
          None
        }
      }
    } else if __sig == "replace(IILjava/lang/String;)V" && __args.length() >= 3 {
      match replace {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 : String? = match __args[2] {
            None => None
            Some(obj) => Some(obj.as_string())
          }
          __cb(__a0, __a1, __a2)
          None
        }
      }
    } else if __sig == "replace(II[CII)V" && __args.length() >= 5 {
      match replace_array_char_int_int {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 : @JniRuntime.JCharArray? = match __args[2] {
            None => None
            Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
          }
          let __a3 = @JniRuntime.unbox_int(__args[3])
          let __a4 = @JniRuntime.unbox_int(__args[4])
          __cb(__a0, __a1, __a2, __a3, __a4)
          None
        }
      }
    } else if __sig == "copy(III)V" && __args.length() >= 3 {
      match copy {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 = @JniRuntime.unbox_int(__args[2])
          __cb(__a0, __a1, __a2)
          None
        }
      }
    } else if __sig == "hasMetaData()Z" {
      match has_meta_data {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else {
      None
    }
  })
  Replaceable::from_jobject(__proxy)
}
