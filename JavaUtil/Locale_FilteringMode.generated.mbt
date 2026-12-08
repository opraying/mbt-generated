///|
/// This enum provides constants to select a filtering mode for locale matching.
/// signature: Ljava/lang/Enum<Ljava/util/Locale$FilteringMode;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale.FilteringMode>
/// java: java.util.Locale$FilteringMode
pub struct Locale_FilteringMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Locale_FilteringMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Locale_FilteringMode with fn from_jobject(
  obj,
) {
  Locale_FilteringMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for Locale_FilteringMode with fn static_class_name() {
  Some(b"java/util/Locale$FilteringMode")
}

///|
pub impl Eq for Locale_FilteringMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Locale_FilteringMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Locale_FilteringMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Locale_FilteringMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Locale_FilteringMode with Eq::{equal, not_equal}

///|
pub extend Locale_FilteringMode with Hash::{hash_combine, hash}

///|
pub extend Locale_FilteringMode with Show::{output, to_string}

///|
pub impl @debug.Debug for Locale_FilteringMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Locale_FilteringMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Locale_FilteringMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocale_FilteringMode {
  fn as_locale_filtering_mode(Self) -> Locale_FilteringMode
}

///|
pub impl IsLocale_FilteringMode for Locale_FilteringMode with fn as_locale_filtering_mode(
  self,
) {
  self
}

///|
pub extend Locale_FilteringMode with IsLocale_FilteringMode::{
  as_locale_filtering_mode,
}

///|
pub impl @JavaIo.IsSerializable for Locale_FilteringMode with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Locale_FilteringMode with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Locale_FilteringMode with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Locale_FilteringMode with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Locale_FilteringMode with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Locale_FilteringMode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Locale_FilteringMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Locale_FilteringMode with @JavaLang.IsObject::{as_object}

///|
let f_locale_filtering_mode__autoselect_filtering : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$FilteringMode", b"AUTOSELECT_FILTERING", b"Ljava/util/Locale$FilteringMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.FilteringMode#AUTOSELECT_FILTERING>
pub fn Locale_FilteringMode::get_autoselect_filtering() -> Locale_FilteringMode {
  match f_locale_filtering_mode__autoselect_filtering.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_FilteringMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_FilteringMode::from_jobject(obj)
  }
}

///|
let f_locale_filtering_mode__extended_filtering : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$FilteringMode", b"EXTENDED_FILTERING", b"Ljava/util/Locale$FilteringMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.FilteringMode#EXTENDED_FILTERING>
pub fn Locale_FilteringMode::get_extended_filtering() -> Locale_FilteringMode {
  match f_locale_filtering_mode__extended_filtering.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_FilteringMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_FilteringMode::from_jobject(obj)
  }
}

///|
let f_locale_filtering_mode__ignore_extended_ranges : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$FilteringMode", b"IGNORE_EXTENDED_RANGES", b"Ljava/util/Locale$FilteringMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.FilteringMode#IGNORE_EXTENDED_RANGES>
pub fn Locale_FilteringMode::get_ignore_extended_ranges() -> Locale_FilteringMode {
  match f_locale_filtering_mode__ignore_extended_ranges.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_FilteringMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_FilteringMode::from_jobject(obj)
  }
}

///|
let f_locale_filtering_mode__map_extended_ranges : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$FilteringMode", b"MAP_EXTENDED_RANGES", b"Ljava/util/Locale$FilteringMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.FilteringMode#MAP_EXTENDED_RANGES>
pub fn Locale_FilteringMode::get_map_extended_ranges() -> Locale_FilteringMode {
  match f_locale_filtering_mode__map_extended_ranges.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_FilteringMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_FilteringMode::from_jobject(obj)
  }
}

///|
let f_locale_filtering_mode__reject_extended_ranges : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$FilteringMode", b"REJECT_EXTENDED_RANGES", b"Ljava/util/Locale$FilteringMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.FilteringMode#REJECT_EXTENDED_RANGES>
pub fn Locale_FilteringMode::get_reject_extended_ranges() -> Locale_FilteringMode {
  match f_locale_filtering_mode__reject_extended_ranges.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_FilteringMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_FilteringMode::from_jobject(obj)
  }
}

///|
let m_locale_filtering_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$FilteringMode", b"valueOf", b"(Ljava/lang/String;)Ljava/util/Locale$FilteringMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.FilteringMode#valueOf(java.lang.String)>
pub fn Locale_FilteringMode::value_of(name : String) -> Locale_FilteringMode? {
  let args = m_locale_filtering_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_locale_filtering_mode__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_locale_filtering_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Locale_FilteringMode::from_jobject(obj))
  }
}

///|
let m_locale_filtering_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$FilteringMode", b"values", b"()[Ljava/util/Locale$FilteringMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.FilteringMode#values()>
pub fn Locale_FilteringMode::values() -> @JniRuntime.JObjectArray[
  Locale_FilteringMode,
]? {
  let value = m_locale_filtering_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Locale_FilteringMode::cast(
  obj : T,
) -> Locale_FilteringMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Locale_FilteringMode::name(self : Locale_FilteringMode) -> String {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Locale_FilteringMode::ordinal(self : Locale_FilteringMode) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Locale_FilteringMode::to_string_(self : Locale_FilteringMode) -> String {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Locale_FilteringMode::equals(
  self : Locale_FilteringMode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Locale_FilteringMode::hash_code(self : Locale_FilteringMode) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Locale_FilteringMode::clone(
  self : Locale_FilteringMode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLocale_FilteringMode] Locale_FilteringMode::compare_to(
  self : Locale_FilteringMode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_locale_filtering_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Locale_FilteringMode::declaring_class(
  self : Locale_FilteringMode,
) -> @JavaLang.Class[Locale_FilteringMode] {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Locale_FilteringMode::finalize(self : Locale_FilteringMode) -> Unit {
  let super_ : @JavaLang.Enum[Locale_FilteringMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
