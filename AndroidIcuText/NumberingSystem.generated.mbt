///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem>
/// java: android.icu.text.NumberingSystem
pub struct NumberingSystem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberingSystem with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberingSystem with fn from_jobject(obj) {
  NumberingSystem(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberingSystem with fn static_class_name() {
  Some(b"android/icu/text/NumberingSystem")
}

///|
pub impl Eq for NumberingSystem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberingSystem with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberingSystem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberingSystem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberingSystem with Eq::{equal, not_equal}

///|
pub extend NumberingSystem with Hash::{hash_combine, hash}

///|
pub extend NumberingSystem with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberingSystem with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberingSystem",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberingSystem with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberingSystem {
  fn as_numbering_system(Self) -> NumberingSystem
}

///|
pub impl IsNumberingSystem for NumberingSystem with fn as_numbering_system(self) {
  self
}

///|
pub extend NumberingSystem with IsNumberingSystem::{as_numbering_system}

///|
pub impl @JavaLang.IsObject for NumberingSystem with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberingSystem with @JavaLang.IsObject::{as_object}

///|
let f_numbering_system__latin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberingSystem", b"LATIN", b"Landroid/icu/text/NumberingSystem;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#LATIN>
pub fn NumberingSystem::get_latin() -> NumberingSystem? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_numbering_system__latin.get_static_obj() {
    None => None
    Some(obj) => Some(NumberingSystem::from_jobject(obj))
  }
}

///|
pub fn NumberingSystem::latin_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_numbering_system__available_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getAvailableNames", b"()[Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getAvailableNames()>
pub fn NumberingSystem::available_names() -> @JniRuntime.JObjectArray[
  @JavaLang.JString,
]? {
  let value = m_numbering_system__available_names.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_numbering_system__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getDescription()>
pub fn NumberingSystem::description(self : NumberingSystem) -> String? {
  let value = m_numbering_system__description.invoke_string_0(self.0)
  value
}

///|
let m_numbering_system__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberingSystem;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberingSystem::get_instance(
  locale : T,
) -> NumberingSystem? {
  let value = m_numbering_system__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberingSystem::from_jobject(obj))
  }
}

///|
let m_numbering_system__get_instance_by_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getInstanceByName", b"(Ljava/lang/String;)Landroid/icu/text/NumberingSystem;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getInstanceByName(java.lang.String)>
pub fn NumberingSystem::get_instance_by_name(name : String) -> NumberingSystem? {
  let args = m_numbering_system__get_instance_by_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_numbering_system__get_instance_by_name.invoke_static_obj(args)
  args.drop_locals()
  m_numbering_system__get_instance_by_name.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberingSystem::from_jobject(obj))
  }
}

///|
let m_numbering_system__get_instance_int_bool_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getInstance", b"(IZLjava/lang/String;)Landroid/icu/text/NumberingSystem;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getInstance(int,%20boolean,%20java.lang.String)>
pub fn NumberingSystem::get_instance_int_bool_string(
  radix_in : Int32,
  is_algorithmic_in : Bool,
  desc_in : String,
) -> NumberingSystem? {
  let args = m_numbering_system__get_instance_int_bool_string.borrow_args(3)
  args.set_i32(0, radix_in)
  args.set_bool(1, is_algorithmic_in)
  args.set_string(2, desc_in)
  let value = m_numbering_system__get_instance_int_bool_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_numbering_system__get_instance_int_bool_string.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberingSystem::from_jobject(obj))
  }
}

///|
let m_numbering_system__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/NumberingSystem;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberingSystem::get_instance_locale(
  in_locale : T,
) -> NumberingSystem? {
  let value = m_numbering_system__get_instance_locale.invoke_static_obj_obj(
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberingSystem::from_jobject(obj))
  }
}

///|
let m_numbering_system__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getInstance", b"()Landroid/icu/text/NumberingSystem;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getInstance()>
pub fn NumberingSystem::instance() -> NumberingSystem? {
  let value = m_numbering_system__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(NumberingSystem::from_jobject(obj))
  }
}

///|
let m_numbering_system__is_algorithmic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"isAlgorithmic", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#isAlgorithmic()>
pub fn NumberingSystem::is_algorithmic(self : NumberingSystem) -> Bool {
  let value = m_numbering_system__is_algorithmic.invoke_bool_0(self.0)
  value
}

///|
let m_numbering_system__is_valid_digit_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"isValidDigitString", b"(Ljava/lang/String;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#isValidDigitString(java.lang.String)>
pub fn NumberingSystem::is_valid_digit_string(str : String) -> Bool {
  let args = m_numbering_system__is_valid_digit_string.borrow_args(1)
  args.set_string(0, str)
  let value = m_numbering_system__is_valid_digit_string.invoke_static_bool(args)
  args.drop_locals()
  m_numbering_system__is_valid_digit_string.release_args()
  value
}

///|
let m_numbering_system__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getName()>
pub fn NumberingSystem::name(self : NumberingSystem) -> String? {
  let value = m_numbering_system__name.invoke_string_0(self.0)
  value
}

///|
let m_numbering_system__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#NumberingSystem()>
pub fn NumberingSystem::new() -> NumberingSystem {
  let made = m_numbering_system__new.invoke_new_0()
  match made {
    Some(obj) => NumberingSystem::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NumberingSystem::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_numbering_system__radix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberingSystem", b"getRadix", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberingSystem#getRadix()>
pub fn NumberingSystem::radix(self : NumberingSystem) -> Int32 {
  let value = m_numbering_system__radix.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberingSystem::cast(
  obj : T,
) -> NumberingSystem? {
  @JniRuntime.cast(obj.as_jobject())
}
