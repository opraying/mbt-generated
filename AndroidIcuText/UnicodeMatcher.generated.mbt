///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher>
/// java: android.icu.text.UnicodeMatcher
pub struct UnicodeMatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeMatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeMatcher with fn from_jobject(obj) {
  UnicodeMatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeMatcher with fn static_class_name() {
  Some(b"android/icu/text/UnicodeMatcher")
}

///|
pub impl Eq for UnicodeMatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeMatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeMatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeMatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeMatcher with Eq::{equal, not_equal}

///|
pub extend UnicodeMatcher with Hash::{hash_combine, hash}

///|
pub extend UnicodeMatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeMatcher with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnicodeMatcher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnicodeMatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeMatcher {
  fn as_unicode_matcher(Self) -> UnicodeMatcher
}

///|
pub impl IsUnicodeMatcher for UnicodeMatcher with fn as_unicode_matcher(self) {
  self
}

///|
pub extend UnicodeMatcher with IsUnicodeMatcher::{as_unicode_matcher}

///|
pub impl @JavaLang.IsObject for UnicodeMatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeMatcher with @JavaLang.IsObject::{as_object}

///|
let f_unicode_matcher__ether : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeMatcher", b"ETHER", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#ETHER>
pub fn UnicodeMatcher::get_ether() -> UInt16 {
  f_unicode_matcher__ether.get_static_char()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#U_MATCH>
pub const UnicodeMatcher_U_MATCH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#U_MISMATCH>
pub const UnicodeMatcher_U_MISMATCH : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#U_PARTIAL_MATCH>
pub const UnicodeMatcher_U_PARTIAL_MATCH : Int32 = 1

///|
let m_unicode_matcher__add_match_set_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeMatcher", b"addMatchSetTo", b"(Landroid/icu/text/UnicodeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#addMatchSetTo(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeMatcher::add_match_set_to(
  self : UnicodeMatcher,
  arg0 : T,
) -> Unit {
  m_unicode_matcher__add_match_set_to.invoke_void_obj(
    self.0,
    arg0.as_unicode_set().as_jobject(),
  )
}

///|
let m_unicode_matcher__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeMatcher", b"matches", b"(Landroid/icu/text/Replaceable;[IIZ)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#matches(android.icu.text.Replaceable,%20int[],%20int,%20boolean)>
pub fn[T : IsReplaceable] UnicodeMatcher::matches(
  self : UnicodeMatcher,
  arg0 : T,
  arg1 : @JniRuntime.JIntArray,
  arg2 : Int32,
  arg3 : Bool,
) -> Int32 {
  let args = m_unicode_matcher__matches.borrow_args(4)
  let held0 = arg0.as_replaceable().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  args.set_bool(3, arg3)
  let value = m_unicode_matcher__matches.invoke_i32(self.0, args)
  m_unicode_matcher__matches.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_unicode_matcher__matches_index_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeMatcher", b"matchesIndexValue", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#matchesIndexValue(int)>
pub fn UnicodeMatcher::matches_index_value(
  self : UnicodeMatcher,
  arg0 : Int32,
) -> Bool {
  let value = m_unicode_matcher__matches_index_value.invoke_bool_i32(
    self.0,
    arg0,
  )
  value
}

///|
let m_unicode_matcher__to_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeMatcher", b"toPattern", b"(Z)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#toPattern(boolean)>
pub fn UnicodeMatcher::to_pattern(
  self : UnicodeMatcher,
  arg0 : Bool,
) -> String? {
  let args = m_unicode_matcher__to_pattern.borrow_args(1)
  args.set_bool(0, arg0)
  let value = m_unicode_matcher__to_pattern.invoke_string(self.0, args)
  m_unicode_matcher__to_pattern.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeMatcher::cast(
  obj : T,
) -> UnicodeMatcher? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.icu.text.UnicodeMatcher`.
pub fn UnicodeMatcher::implement(
  matches? : (Replaceable?, @JniRuntime.JIntArray?, Int32, Bool) -> Int32 raise?,
  to_pattern? : (Bool) -> String? raise?,
  matches_index_value? : (Int32) -> Bool raise?,
  add_match_set_to? : (UnicodeSet?) -> Unit raise?,
) -> UnicodeMatcher raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/icu/text/UnicodeMatcher"],
    (__sig, __args) => {
      if __sig == "matches(Landroid/icu/text/Replaceable;[IIZ)I" &&
        __args.length() >= 4 {
        match matches {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 : Replaceable? = match __args[0] {
              None => None
              Some(obj) => Some(Replaceable::from_jobject(obj))
            }
            let __a1 : @JniRuntime.JIntArray? = match __args[1] {
              None => None
              Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_bool(__args[3])
            Some(@JniRuntime.box_int(__cb(__a0, __a1, __a2, __a3)))
          }
        }
      } else if __sig == "toPattern(Z)Ljava/lang/String;" &&
        __args.length() >= 1 {
        match to_pattern {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            match __cb(__a0) {
              None => None
              Some(__s) => @JniRuntime.jstring(__s)
            }
          }
        }
      } else if __sig == "matchesIndexValue(I)Z" && __args.length() >= 1 {
        match matches_index_value {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "addMatchSetTo(Landroid/icu/text/UnicodeSet;)V" &&
        __args.length() >= 1 {
        match add_match_set_to {
          None => None
          Some(__cb) => {
            let __a0 : UnicodeSet? = match __args[0] {
              None => None
              Some(obj) => Some(UnicodeSet::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  UnicodeMatcher::from_jobject(__proxy)
}
