///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/IDNA$Error;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error>
/// java: android.icu.text.IDNA$Error
pub struct IDNA_Error(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IDNA_Error with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IDNA_Error with fn from_jobject(obj) {
  IDNA_Error(obj)
}

///|
pub impl @JniRuntime.JavaObject for IDNA_Error with fn static_class_name() {
  Some(b"android/icu/text/IDNA$Error")
}

///|
pub impl Eq for IDNA_Error with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IDNA_Error with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IDNA_Error with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IDNA_Error with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IDNA_Error with Eq::{equal, not_equal}

///|
pub extend IDNA_Error with Hash::{hash_combine, hash}

///|
pub extend IDNA_Error with Show::{output, to_string}

///|
pub impl @debug.Debug for IDNA_Error with fn to_repr(self) {
  @debug.Repr::opaque_("IDNA_Error", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IDNA_Error with @debug.Debug::{to_repr}

///|
pub(open) trait IsIDNA_Error {
  fn as_idna_error(Self) -> IDNA_Error
}

///|
pub impl IsIDNA_Error for IDNA_Error with fn as_idna_error(self) {
  self
}

///|
pub extend IDNA_Error with IsIDNA_Error::{as_idna_error}

///|
pub impl @JavaIo.IsSerializable for IDNA_Error with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IDNA_Error with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for IDNA_Error with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend IDNA_Error with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for IDNA_Error with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend IDNA_Error with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for IDNA_Error with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IDNA_Error with @JavaLang.IsObject::{as_object}

///|
let f_idna_error__bidi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"BIDI", b"Landroid/icu/text/IDNA$Error;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#BIDI>
pub fn IDNA_Error::get_bidi() -> IDNA_Error {
  match f_idna_error__bidi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__contextj : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"CONTEXTJ", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#CONTEXTJ>
pub fn IDNA_Error::get_contextj() -> IDNA_Error {
  match f_idna_error__contextj.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__contexto_digits : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"CONTEXTO_DIGITS", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#CONTEXTO_DIGITS>
pub fn IDNA_Error::get_contexto_digits() -> IDNA_Error {
  match f_idna_error__contexto_digits.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__contexto_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"CONTEXTO_PUNCTUATION", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#CONTEXTO_PUNCTUATION>
pub fn IDNA_Error::get_contexto_punctuation() -> IDNA_Error {
  match f_idna_error__contexto_punctuation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__disallowed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"DISALLOWED", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#DISALLOWED>
pub fn IDNA_Error::get_disallowed() -> IDNA_Error {
  match f_idna_error__disallowed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__domain_name_too_long : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"DOMAIN_NAME_TOO_LONG", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#DOMAIN_NAME_TOO_LONG>
pub fn IDNA_Error::get_domain_name_too_long() -> IDNA_Error {
  match f_idna_error__domain_name_too_long.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__empty_label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"EMPTY_LABEL", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#EMPTY_LABEL>
pub fn IDNA_Error::get_empty_label() -> IDNA_Error {
  match f_idna_error__empty_label.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__hyphen_3_4 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"HYPHEN_3_4", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#HYPHEN_3_4>
pub fn IDNA_Error::get_hyphen_3_4() -> IDNA_Error {
  match f_idna_error__hyphen_3_4.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__invalid_ace_label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"INVALID_ACE_LABEL", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#INVALID_ACE_LABEL>
pub fn IDNA_Error::get_invalid_ace_label() -> IDNA_Error {
  match f_idna_error__invalid_ace_label.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__label_has_dot : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"LABEL_HAS_DOT", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#LABEL_HAS_DOT>
pub fn IDNA_Error::get_label_has_dot() -> IDNA_Error {
  match f_idna_error__label_has_dot.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__label_too_long : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"LABEL_TOO_LONG", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#LABEL_TOO_LONG>
pub fn IDNA_Error::get_label_too_long() -> IDNA_Error {
  match f_idna_error__label_too_long.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__leading_combining_mark : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"LEADING_COMBINING_MARK", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#LEADING_COMBINING_MARK>
pub fn IDNA_Error::get_leading_combining_mark() -> IDNA_Error {
  match f_idna_error__leading_combining_mark.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__leading_hyphen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"LEADING_HYPHEN", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#LEADING_HYPHEN>
pub fn IDNA_Error::get_leading_hyphen() -> IDNA_Error {
  match f_idna_error__leading_hyphen.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__punycode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"PUNYCODE", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#PUNYCODE>
pub fn IDNA_Error::get_punycode() -> IDNA_Error {
  match f_idna_error__punycode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let f_idna_error__trailing_hyphen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/IDNA$Error", b"TRAILING_HYPHEN", b"Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#TRAILING_HYPHEN>
pub fn IDNA_Error::get_trailing_hyphen() -> IDNA_Error {
  match f_idna_error__trailing_hyphen.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      IDNA_Error::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IDNA_Error::from_jobject(obj)
  }
}

///|
let m_idna_error__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA$Error", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#valueOf(java.lang.String)>
pub fn IDNA_Error::value_of(name : String) -> IDNA_Error? {
  let args = m_idna_error__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_idna_error__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_idna_error__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(IDNA_Error::from_jobject(obj))
  }
}

///|
let m_idna_error__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/IDNA$Error", b"values", b"()[Landroid/icu/text/IDNA$Error;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/IDNA.Error#values()>
pub fn IDNA_Error::values() -> @JniRuntime.JObjectArray[IDNA_Error]? {
  let value = m_idna_error__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IDNA_Error::cast(obj : T) -> IDNA_Error? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn IDNA_Error::name(self : IDNA_Error) -> String {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn IDNA_Error::ordinal(self : IDNA_Error) -> Int32 {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn IDNA_Error::to_string_(self : IDNA_Error) -> String {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] IDNA_Error::equals(
  self : IDNA_Error,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn IDNA_Error::hash_code(self : IDNA_Error) -> Int32 {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn IDNA_Error::clone(
  self : IDNA_Error,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsIDNA_Error] IDNA_Error::compare_to(
  self : IDNA_Error,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_idna_error())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn IDNA_Error::declaring_class(
  self : IDNA_Error,
) -> @JavaLang.Class[IDNA_Error] {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn IDNA_Error::finalize(self : IDNA_Error) -> Unit {
  let super_ : @JavaLang.Enum[IDNA_Error] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
