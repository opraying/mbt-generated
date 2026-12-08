///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/Normalizer2$Mode;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2.Mode>
/// java: android.icu.text.Normalizer2$Mode
pub struct Normalizer2_Mode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Normalizer2_Mode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Normalizer2_Mode with fn from_jobject(obj) {
  Normalizer2_Mode(obj)
}

///|
pub impl @JniRuntime.JavaObject for Normalizer2_Mode with fn static_class_name() {
  Some(b"android/icu/text/Normalizer2$Mode")
}

///|
pub impl Eq for Normalizer2_Mode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Normalizer2_Mode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Normalizer2_Mode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Normalizer2_Mode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Normalizer2_Mode with Eq::{equal, not_equal}

///|
pub extend Normalizer2_Mode with Hash::{hash_combine, hash}

///|
pub extend Normalizer2_Mode with Show::{output, to_string}

///|
pub impl @debug.Debug for Normalizer2_Mode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Normalizer2_Mode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Normalizer2_Mode with @debug.Debug::{to_repr}

///|
pub(open) trait IsNormalizer2_Mode {
  fn as_normalizer2_mode(Self) -> Normalizer2_Mode
}

///|
pub impl IsNormalizer2_Mode for Normalizer2_Mode with fn as_normalizer2_mode(
  self,
) {
  self
}

///|
pub extend Normalizer2_Mode with IsNormalizer2_Mode::{as_normalizer2_mode}

///|
pub impl @JavaIo.IsSerializable for Normalizer2_Mode with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Normalizer2_Mode with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Normalizer2_Mode with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Normalizer2_Mode with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Normalizer2_Mode with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Normalizer2_Mode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Normalizer2_Mode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Normalizer2_Mode with @JavaLang.IsObject::{as_object}

///|
let f_normalizer2_mode__compose : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Normalizer2$Mode", b"COMPOSE", b"Landroid/icu/text/Normalizer2$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2.Mode#COMPOSE>
pub fn Normalizer2_Mode::get_compose() -> Normalizer2_Mode {
  match f_normalizer2_mode__compose.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Normalizer2_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Normalizer2_Mode::from_jobject(obj)
  }
}

///|
let f_normalizer2_mode__compose_contiguous : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Normalizer2$Mode", b"COMPOSE_CONTIGUOUS", b"Landroid/icu/text/Normalizer2$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2.Mode#COMPOSE_CONTIGUOUS>
pub fn Normalizer2_Mode::get_compose_contiguous() -> Normalizer2_Mode {
  match f_normalizer2_mode__compose_contiguous.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Normalizer2_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Normalizer2_Mode::from_jobject(obj)
  }
}

///|
let f_normalizer2_mode__decompose : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Normalizer2$Mode", b"DECOMPOSE", b"Landroid/icu/text/Normalizer2$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2.Mode#DECOMPOSE>
pub fn Normalizer2_Mode::get_decompose() -> Normalizer2_Mode {
  match f_normalizer2_mode__decompose.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Normalizer2_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Normalizer2_Mode::from_jobject(obj)
  }
}

///|
let f_normalizer2_mode__fcd : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Normalizer2$Mode", b"FCD", b"Landroid/icu/text/Normalizer2$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2.Mode#FCD>
pub fn Normalizer2_Mode::get_fcd() -> Normalizer2_Mode {
  match f_normalizer2_mode__fcd.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Normalizer2_Mode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Normalizer2_Mode::from_jobject(obj)
  }
}

///|
let m_normalizer2_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Normalizer2$Mode", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/Normalizer2$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2.Mode#valueOf(java.lang.String)>
pub fn Normalizer2_Mode::value_of(name : String) -> Normalizer2_Mode? {
  let args = m_normalizer2_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_normalizer2_mode__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_normalizer2_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Normalizer2_Mode::from_jobject(obj))
  }
}

///|
let m_normalizer2_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Normalizer2$Mode", b"values", b"()[Landroid/icu/text/Normalizer2$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer2.Mode#values()>
pub fn Normalizer2_Mode::values() -> @JniRuntime.JObjectArray[Normalizer2_Mode]? {
  let value = m_normalizer2_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Normalizer2_Mode::cast(
  obj : T,
) -> Normalizer2_Mode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Normalizer2_Mode::name(self : Normalizer2_Mode) -> String {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Normalizer2_Mode::ordinal(self : Normalizer2_Mode) -> Int32 {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Normalizer2_Mode::to_string_(self : Normalizer2_Mode) -> String {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Normalizer2_Mode::equals(
  self : Normalizer2_Mode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Normalizer2_Mode::hash_code(self : Normalizer2_Mode) -> Int32 {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Normalizer2_Mode::clone(
  self : Normalizer2_Mode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNormalizer2_Mode] Normalizer2_Mode::compare_to(
  self : Normalizer2_Mode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_normalizer2_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Normalizer2_Mode::declaring_class(
  self : Normalizer2_Mode,
) -> @JavaLang.Class[Normalizer2_Mode] {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Normalizer2_Mode::finalize(self : Normalizer2_Mode) -> Unit {
  let super_ : @JavaLang.Enum[Normalizer2_Mode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
