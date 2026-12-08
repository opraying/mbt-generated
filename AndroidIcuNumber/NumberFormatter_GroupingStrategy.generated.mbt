///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberFormatter$GroupingStrategy;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.GroupingStrategy>
/// java: android.icu.number.NumberFormatter$GroupingStrategy
pub struct NumberFormatter_GroupingStrategy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_GroupingStrategy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_GroupingStrategy with fn from_jobject(
  obj,
) {
  NumberFormatter_GroupingStrategy(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_GroupingStrategy with fn static_class_name() {
  Some(b"android/icu/number/NumberFormatter$GroupingStrategy")
}

///|
pub impl Eq for NumberFormatter_GroupingStrategy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormatter_GroupingStrategy with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormatter_GroupingStrategy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormatter_GroupingStrategy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormatter_GroupingStrategy with Eq::{equal, not_equal}

///|
pub extend NumberFormatter_GroupingStrategy with Hash::{hash_combine, hash}

///|
pub extend NumberFormatter_GroupingStrategy with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormatter_GroupingStrategy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberFormatter_GroupingStrategy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormatter_GroupingStrategy with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormatter_GroupingStrategy {
  fn as_number_formatter_grouping_strategy(Self) -> NumberFormatter_GroupingStrategy
}

///|
pub impl IsNumberFormatter_GroupingStrategy for NumberFormatter_GroupingStrategy with fn as_number_formatter_grouping_strategy(
  self,
) {
  self
}

///|
pub extend NumberFormatter_GroupingStrategy with IsNumberFormatter_GroupingStrategy::{
  as_number_formatter_grouping_strategy,
}

///|
pub impl @JavaIo.IsSerializable for NumberFormatter_GroupingStrategy with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_GroupingStrategy with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberFormatter_GroupingStrategy with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_GroupingStrategy with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberFormatter_GroupingStrategy with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberFormatter_GroupingStrategy with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NumberFormatter_GroupingStrategy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormatter_GroupingStrategy with @JavaLang.IsObject::{as_object}

///|
let f_number_formatter_grouping_strategy__auto : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$GroupingStrategy", b"AUTO", b"Landroid/icu/number/NumberFormatter$GroupingStrategy;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.GroupingStrategy#AUTO>
pub fn NumberFormatter_GroupingStrategy::get_auto() -> NumberFormatter_GroupingStrategy raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_grouping_strategy__auto.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_GroupingStrategy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_GroupingStrategy::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_GroupingStrategy::auto_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_grouping_strategy__min2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$GroupingStrategy", b"MIN2", b"Landroid/icu/number/NumberFormatter$GroupingStrategy;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.GroupingStrategy#MIN2>
pub fn NumberFormatter_GroupingStrategy::get_min2() -> NumberFormatter_GroupingStrategy raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_grouping_strategy__min2.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_GroupingStrategy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_GroupingStrategy::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_GroupingStrategy::min2_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_grouping_strategy__off : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$GroupingStrategy", b"OFF", b"Landroid/icu/number/NumberFormatter$GroupingStrategy;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.GroupingStrategy#OFF>
pub fn NumberFormatter_GroupingStrategy::get_off() -> NumberFormatter_GroupingStrategy raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_grouping_strategy__off.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_GroupingStrategy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_GroupingStrategy::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_GroupingStrategy::off_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_grouping_strategy__on_aligned : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$GroupingStrategy", b"ON_ALIGNED", b"Landroid/icu/number/NumberFormatter$GroupingStrategy;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.GroupingStrategy#ON_ALIGNED>
pub fn NumberFormatter_GroupingStrategy::get_on_aligned() -> NumberFormatter_GroupingStrategy raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_grouping_strategy__on_aligned.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_GroupingStrategy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_GroupingStrategy::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_GroupingStrategy::on_aligned_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_grouping_strategy__thousands : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$GroupingStrategy", b"THOUSANDS", b"Landroid/icu/number/NumberFormatter$GroupingStrategy;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.GroupingStrategy#THOUSANDS>
pub fn NumberFormatter_GroupingStrategy::get_thousands() -> NumberFormatter_GroupingStrategy raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_grouping_strategy__thousands.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_GroupingStrategy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_GroupingStrategy::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_GroupingStrategy::thousands_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_grouping_strategy__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$GroupingStrategy", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberFormatter$GroupingStrategy;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.GroupingStrategy#valueOf(java.lang.String)>
pub fn NumberFormatter_GroupingStrategy::value_of(
  name : String,
) -> NumberFormatter_GroupingStrategy? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_number_formatter_grouping_strategy__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_number_formatter_grouping_strategy__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_number_formatter_grouping_strategy__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberFormatter_GroupingStrategy::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_GroupingStrategy::value_of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_grouping_strategy__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$GroupingStrategy", b"values", b"()[Landroid/icu/number/NumberFormatter$GroupingStrategy;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.GroupingStrategy#values()>
pub fn NumberFormatter_GroupingStrategy::values() -> @JniRuntime.JObjectArray[
  NumberFormatter_GroupingStrategy,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_grouping_strategy__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_GroupingStrategy::values_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormatter_GroupingStrategy::cast(
  obj : T,
) -> NumberFormatter_GroupingStrategy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberFormatter_GroupingStrategy::name(
  self : NumberFormatter_GroupingStrategy,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberFormatter_GroupingStrategy::ordinal(
  self : NumberFormatter_GroupingStrategy,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberFormatter_GroupingStrategy::to_string_(
  self : NumberFormatter_GroupingStrategy,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberFormatter_GroupingStrategy::equals(
  self : NumberFormatter_GroupingStrategy,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberFormatter_GroupingStrategy::hash_code(
  self : NumberFormatter_GroupingStrategy,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberFormatter_GroupingStrategy::clone(
  self : NumberFormatter_GroupingStrategy,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberFormatter_GroupingStrategy] NumberFormatter_GroupingStrategy::compare_to(
  self : NumberFormatter_GroupingStrategy,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_formatter_grouping_strategy())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberFormatter_GroupingStrategy::declaring_class(
  self : NumberFormatter_GroupingStrategy,
) -> @JavaLang.Class[NumberFormatter_GroupingStrategy] {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberFormatter_GroupingStrategy::finalize(
  self : NumberFormatter_GroupingStrategy,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberFormatter_GroupingStrategy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
