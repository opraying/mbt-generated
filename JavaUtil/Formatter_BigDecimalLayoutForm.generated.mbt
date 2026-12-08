///|
/// Enum for `BigDecimal` formatting.
/// signature: Ljava/lang/Enum<Ljava/util/Formatter$BigDecimalLayoutForm;>;
/// Docs: <https://developer.android.com/reference/java/util/Formatter.BigDecimalLayoutForm>
/// java: java.util.Formatter$BigDecimalLayoutForm
pub struct Formatter_BigDecimalLayoutForm(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Formatter_BigDecimalLayoutForm with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Formatter_BigDecimalLayoutForm with fn from_jobject(
  obj,
) {
  Formatter_BigDecimalLayoutForm(obj)
}

///|
pub impl @JniRuntime.JavaObject for Formatter_BigDecimalLayoutForm with fn static_class_name() {
  Some(b"java/util/Formatter$BigDecimalLayoutForm")
}

///|
pub impl Eq for Formatter_BigDecimalLayoutForm with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Formatter_BigDecimalLayoutForm with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Formatter_BigDecimalLayoutForm with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Formatter_BigDecimalLayoutForm with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Formatter_BigDecimalLayoutForm with Eq::{equal, not_equal}

///|
pub extend Formatter_BigDecimalLayoutForm with Hash::{hash_combine, hash}

///|
pub extend Formatter_BigDecimalLayoutForm with Show::{output, to_string}

///|
pub impl @debug.Debug for Formatter_BigDecimalLayoutForm with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Formatter_BigDecimalLayoutForm",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Formatter_BigDecimalLayoutForm with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormatter_BigDecimalLayoutForm {
  fn as_formatter_big_decimal_layout_form(Self) -> Formatter_BigDecimalLayoutForm
}

///|
pub impl IsFormatter_BigDecimalLayoutForm for Formatter_BigDecimalLayoutForm with fn as_formatter_big_decimal_layout_form(
  self,
) {
  self
}

///|
pub extend Formatter_BigDecimalLayoutForm with IsFormatter_BigDecimalLayoutForm::{
  as_formatter_big_decimal_layout_form,
}

///|
pub impl @JavaIo.IsSerializable for Formatter_BigDecimalLayoutForm with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Formatter_BigDecimalLayoutForm with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for Formatter_BigDecimalLayoutForm with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Formatter_BigDecimalLayoutForm with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for Formatter_BigDecimalLayoutForm with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Formatter_BigDecimalLayoutForm with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Formatter_BigDecimalLayoutForm with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Formatter_BigDecimalLayoutForm with @JavaLang.IsObject::{as_object}

///|
let f_formatter_big_decimal_layout_form__decimal_float : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Formatter$BigDecimalLayoutForm", b"DECIMAL_FLOAT", b"Ljava/util/Formatter$BigDecimalLayoutForm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Formatter.BigDecimalLayoutForm#DECIMAL_FLOAT>
pub fn Formatter_BigDecimalLayoutForm::get_decimal_float() -> Formatter_BigDecimalLayoutForm {
  match f_formatter_big_decimal_layout_form__decimal_float.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Formatter_BigDecimalLayoutForm::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Formatter_BigDecimalLayoutForm::from_jobject(obj)
  }
}

///|
let f_formatter_big_decimal_layout_form__scientific : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Formatter$BigDecimalLayoutForm", b"SCIENTIFIC", b"Ljava/util/Formatter$BigDecimalLayoutForm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Formatter.BigDecimalLayoutForm#SCIENTIFIC>
pub fn Formatter_BigDecimalLayoutForm::get_scientific() -> Formatter_BigDecimalLayoutForm {
  match f_formatter_big_decimal_layout_form__scientific.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Formatter_BigDecimalLayoutForm::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Formatter_BigDecimalLayoutForm::from_jobject(obj)
  }
}

///|
let m_formatter_big_decimal_layout_form__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter$BigDecimalLayoutForm", b"valueOf", b"(Ljava/lang/String;)Ljava/util/Formatter$BigDecimalLayoutForm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Formatter.BigDecimalLayoutForm#valueOf(java.lang.String)>
pub fn Formatter_BigDecimalLayoutForm::value_of(
  name : String,
) -> Formatter_BigDecimalLayoutForm? {
  let args = m_formatter_big_decimal_layout_form__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_formatter_big_decimal_layout_form__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_formatter_big_decimal_layout_form__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Formatter_BigDecimalLayoutForm::from_jobject(obj))
  }
}

///|
let m_formatter_big_decimal_layout_form__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formatter$BigDecimalLayoutForm", b"values", b"()[Ljava/util/Formatter$BigDecimalLayoutForm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Formatter.BigDecimalLayoutForm#values()>
pub fn Formatter_BigDecimalLayoutForm::values() -> @JniRuntime.JObjectArray[
  Formatter_BigDecimalLayoutForm,
]? {
  let value = m_formatter_big_decimal_layout_form__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Formatter_BigDecimalLayoutForm::cast(
  obj : T,
) -> Formatter_BigDecimalLayoutForm? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Formatter_BigDecimalLayoutForm::name(
  self : Formatter_BigDecimalLayoutForm,
) -> String {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Formatter_BigDecimalLayoutForm::ordinal(
  self : Formatter_BigDecimalLayoutForm,
) -> Int32 {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Formatter_BigDecimalLayoutForm::to_string_(
  self : Formatter_BigDecimalLayoutForm,
) -> String {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Formatter_BigDecimalLayoutForm::equals(
  self : Formatter_BigDecimalLayoutForm,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Formatter_BigDecimalLayoutForm::hash_code(
  self : Formatter_BigDecimalLayoutForm,
) -> Int32 {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Formatter_BigDecimalLayoutForm::clone(
  self : Formatter_BigDecimalLayoutForm,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsFormatter_BigDecimalLayoutForm] Formatter_BigDecimalLayoutForm::compare_to(
  self : Formatter_BigDecimalLayoutForm,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_formatter_big_decimal_layout_form())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Formatter_BigDecimalLayoutForm::declaring_class(
  self : Formatter_BigDecimalLayoutForm,
) -> @JavaLang.Class[Formatter_BigDecimalLayoutForm] {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Formatter_BigDecimalLayoutForm::finalize(
  self : Formatter_BigDecimalLayoutForm,
) -> Unit {
  let super_ : @JavaLang.Enum[Formatter_BigDecimalLayoutForm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
