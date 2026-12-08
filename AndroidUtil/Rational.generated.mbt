///|
/// An immutable data type representation a rational number.
/// signature: Ljava/lang/Number;Ljava/lang/Comparable<Landroid/util/Rational;>;
/// Docs: <https://developer.android.com/reference/android/util/Rational>
/// java: android.util.Rational
pub struct Rational(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Rational with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Rational with fn from_jobject(obj) {
  Rational(obj)
}

///|
pub impl @JniRuntime.JavaObject for Rational with fn static_class_name() {
  Some(b"android/util/Rational")
}

///|
pub impl Eq for Rational with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Rational with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Rational with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Rational with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Rational with Eq::{equal, not_equal}

///|
pub extend Rational with Hash::{hash_combine, hash}

///|
pub extend Rational with Show::{output, to_string}

///|
pub impl @debug.Debug for Rational with fn to_repr(self) {
  @debug.Repr::opaque_("Rational", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Rational with @debug.Debug::{to_repr}

///|
pub(open) trait IsRational {
  fn as_rational(Self) -> Rational
}

///|
pub impl IsRational for Rational with fn as_rational(self) {
  self
}

///|
pub extend Rational with IsRational::{as_rational}

///|
pub impl @JavaIo.IsSerializable for Rational with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Rational with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Rational with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Rational with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsNumber for Rational with fn as_number(self) {
  @JavaLang.Number::from_jobject(self.0)
}

///|
pub extend Rational with @JavaLang.IsNumber::{as_number}

///|
pub impl @JavaLang.IsObject for Rational with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Rational with @JavaLang.IsObject::{as_object}

///|
let f_rational__negative_infinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Rational", b"NEGATIVE_INFINITY", b"Landroid/util/Rational;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Rational#NEGATIVE_INFINITY>
pub fn Rational::get_negative_infinity() -> Rational? {
  match f_rational__negative_infinity.get_static_obj() {
    None => None
    Some(obj) => Some(Rational::from_jobject(obj))
  }
}

///|
let f_rational__na_n : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Rational", b"NaN", b"Landroid/util/Rational;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Rational#NaN>
pub fn Rational::get_na_n() -> Rational? {
  match f_rational__na_n.get_static_obj() {
    None => None
    Some(obj) => Some(Rational::from_jobject(obj))
  }
}

///|
let f_rational__positive_infinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Rational", b"POSITIVE_INFINITY", b"Landroid/util/Rational;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Rational#POSITIVE_INFINITY>
pub fn Rational::get_positive_infinity() -> Rational? {
  match f_rational__positive_infinity.get_static_obj() {
    None => None
    Some(obj) => Some(Rational::from_jobject(obj))
  }
}

///|
let f_rational__zero : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Rational", b"ZERO", b"Landroid/util/Rational;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Rational#ZERO>
pub fn Rational::get_zero() -> Rational? {
  match f_rational__zero.get_static_obj() {
    None => None
    Some(obj) => Some(Rational::from_jobject(obj))
  }
}

///|
let m_rational__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"compareTo", b"(Landroid/util/Rational;)I", false,
)

///|
/// Compare this rational to the specified rational to determine their natural order.
/// Docs: <https://developer.android.com/reference/android/util/Rational#compareTo(android.util.Rational)>
pub fn[T : IsRational] Rational::compare_to(
  self : Rational,
  another : T,
) -> Int32 {
  let value = m_rational__compare_to.invoke_i32_obj(
    self.0,
    another.as_rational().as_jobject(),
  )
  value
}

///|
let m_rational__denominator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"getDenominator", b"()I", false,
)

///|
/// Gets the denominator of the rational
/// Docs: <https://developer.android.com/reference/android/util/Rational#getDenominator()>
pub fn Rational::denominator(self : Rational) -> Int32 {
  let value = m_rational__denominator.invoke_i32_0(self.0)
  value
}

///|
let m_rational__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"doubleValue", b"()D", false,
)

///|
/// Returns the value of the specified number as a `double`.
/// Docs: <https://developer.android.com/reference/android/util/Rational#doubleValue()>
pub fn Rational::double_value(self : Rational) -> Double {
  let value = m_rational__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_rational__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compare this Rational to another object and see if they are equal.
/// Docs: <https://developer.android.com/reference/android/util/Rational#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Rational::equals(
  self : Rational,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_rational__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_rational__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"floatValue", b"()F", false,
)

///|
/// Returns the value of the specified number as a `float`.
/// Docs: <https://developer.android.com/reference/android/util/Rational#floatValue()>
pub fn Rational::float_value(self : Rational) -> Float {
  let value = m_rational__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_rational__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Rational#hashCode()>
pub fn Rational::hash_code(self : Rational) -> Int32 {
  let value = m_rational__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_rational__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"intValue", b"()I", false,
)

///|
/// Returns the value of the specified number as a `int`.
/// Docs: <https://developer.android.com/reference/android/util/Rational#intValue()>
pub fn Rational::int_value(self : Rational) -> Int32 {
  let value = m_rational__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_rational__is_finite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"isFinite", b"()Z", false,
)

///|
/// Indicates whether this rational represents a finite value.
/// Docs: <https://developer.android.com/reference/android/util/Rational#isFinite()>
pub fn Rational::is_finite(self : Rational) -> Bool {
  let value = m_rational__is_finite.invoke_bool_0(self.0)
  value
}

///|
let m_rational__is_infinite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"isInfinite", b"()Z", false,
)

///|
/// Indicates whether this rational represents an infinite value.
/// Docs: <https://developer.android.com/reference/android/util/Rational#isInfinite()>
pub fn Rational::is_infinite(self : Rational) -> Bool {
  let value = m_rational__is_infinite.invoke_bool_0(self.0)
  value
}

///|
let m_rational__is_na_n : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"isNaN", b"()Z", false,
)

///|
/// Indicates whether this rational is a Not-a-Number (NaN) value.
/// Docs: <https://developer.android.com/reference/android/util/Rational#isNaN()>
pub fn Rational::is_na_n(self : Rational) -> Bool {
  let value = m_rational__is_na_n.invoke_bool_0(self.0)
  value
}

///|
let m_rational__is_zero : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"isZero", b"()Z", false,
)

///|
/// Indicates whether this rational represents a zero value.
/// Docs: <https://developer.android.com/reference/android/util/Rational#isZero()>
pub fn Rational::is_zero(self : Rational) -> Bool {
  let value = m_rational__is_zero.invoke_bool_0(self.0)
  value
}

///|
let m_rational__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"longValue", b"()J", false,
)

///|
/// Returns the value of the specified number as a `long`.
/// Docs: <https://developer.android.com/reference/android/util/Rational#longValue()>
pub fn Rational::long_value(self : Rational) -> Int64 {
  let value = m_rational__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_rational__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"<init>", b"(II)V", false,
)

///|
/// Create a `Rational` with a given numerator and denominator.
/// Docs: <https://developer.android.com/reference/android/util/Rational#Rational(int,%20int)>
pub fn Rational::new(numerator : Int32, denominator : Int32) -> Rational {
  let args = m_rational__new.borrow_args(2)
  args.set_i32(0, numerator)
  args.set_i32(1, denominator)
  let made = m_rational__new.invoke_new(args)
  m_rational__new.release_args()
  match made {
    Some(obj) => Rational::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Rational::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rational__numerator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"getNumerator", b"()I", false,
)

///|
/// Gets the numerator of the rational.
/// Docs: <https://developer.android.com/reference/android/util/Rational#getNumerator()>
pub fn Rational::numerator(self : Rational) -> Int32 {
  let value = m_rational__numerator.invoke_i32_0(self.0)
  value
}

///|
let m_rational__parse_rational : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"parseRational", b"(Ljava/lang/String;)Landroid/util/Rational;",
  true,
)

///|
/// Parses the specified string as a rational value.
/// Docs: <https://developer.android.com/reference/android/util/Rational#parseRational(java.lang.String)>
pub fn Rational::parse_rational(string : String) -> Rational? {
  let args = m_rational__parse_rational.borrow_args(1)
  args.set_string(0, string)
  let value = m_rational__parse_rational.invoke_static_obj(args)
  args.drop_locals()
  m_rational__parse_rational.release_args()
  match value {
    None => None
    Some(obj) => Some(Rational::from_jobject(obj))
  }
}

///|
let m_rational__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"shortValue", b"()S", false,
)

///|
/// Returns the value of the specified number as a `short`.
/// Docs: <https://developer.android.com/reference/android/util/Rational#shortValue()>
pub fn Rational::short_value(self : Rational) -> Int16 {
  let value = m_rational__short_value.invoke_i16_0(self.0)
  value
}

///|
let m_rational__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Rational", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Return a string representation of this rational, e.g.
/// Docs: <https://developer.android.com/reference/android/util/Rational#toString()>
pub fn Rational::to_string_(self : Rational) -> String? {
  let value = m_rational__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Rational::cast(obj : T) -> Rational? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the value of the specified number as a `byte`.
/// Docs: <https://developer.android.com/reference/java/lang/Number#byteValue()>
pub fn Rational::byte_value(self : Rational) -> Byte {
  self.as_number().byte_value()
}
