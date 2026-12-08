///|
/// Supported character encodings.
/// signature: Ljava/lang/Enum<Landroid/util/Xml$Encoding;>;
/// Docs: <https://developer.android.com/reference/android/util/Xml.Encoding>
/// java: android.util.Xml$Encoding
pub struct Xml_Encoding(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Xml_Encoding with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Xml_Encoding with fn from_jobject(obj) {
  Xml_Encoding(obj)
}

///|
pub impl @JniRuntime.JavaObject for Xml_Encoding with fn static_class_name() {
  Some(b"android/util/Xml$Encoding")
}

///|
pub impl Eq for Xml_Encoding with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Xml_Encoding with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Xml_Encoding with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Xml_Encoding with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Xml_Encoding with Eq::{equal, not_equal}

///|
pub extend Xml_Encoding with Hash::{hash_combine, hash}

///|
pub extend Xml_Encoding with Show::{output, to_string}

///|
pub impl @debug.Debug for Xml_Encoding with fn to_repr(self) {
  @debug.Repr::opaque_("Xml_Encoding", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Xml_Encoding with @debug.Debug::{to_repr}

///|
pub(open) trait IsXml_Encoding {
  fn as_xml_encoding(Self) -> Xml_Encoding
}

///|
pub impl IsXml_Encoding for Xml_Encoding with fn as_xml_encoding(self) {
  self
}

///|
pub extend Xml_Encoding with IsXml_Encoding::{as_xml_encoding}

///|
pub impl @JavaIo.IsSerializable for Xml_Encoding with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Xml_Encoding with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Xml_Encoding with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Xml_Encoding with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Xml_Encoding with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Xml_Encoding with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Xml_Encoding with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Xml_Encoding with @JavaLang.IsObject::{as_object}

///|
let f_xml_encoding__iso_8859_1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Xml$Encoding", b"ISO_8859_1", b"Landroid/util/Xml$Encoding;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Xml.Encoding#ISO_8859_1>
pub fn Xml_Encoding::get_iso_8859_1() -> Xml_Encoding {
  match f_xml_encoding__iso_8859_1.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Xml_Encoding::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Xml_Encoding::from_jobject(obj)
  }
}

///|
let f_xml_encoding__us_ascii : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Xml$Encoding", b"US_ASCII", b"Landroid/util/Xml$Encoding;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Xml.Encoding#US_ASCII>
pub fn Xml_Encoding::get_us_ascii() -> Xml_Encoding {
  match f_xml_encoding__us_ascii.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Xml_Encoding::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Xml_Encoding::from_jobject(obj)
  }
}

///|
let f_xml_encoding__utf_16 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Xml$Encoding", b"UTF_16", b"Landroid/util/Xml$Encoding;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Xml.Encoding#UTF_16>
pub fn Xml_Encoding::get_utf_16() -> Xml_Encoding {
  match f_xml_encoding__utf_16.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Xml_Encoding::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Xml_Encoding::from_jobject(obj)
  }
}

///|
let f_xml_encoding__utf_8 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Xml$Encoding", b"UTF_8", b"Landroid/util/Xml$Encoding;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Xml.Encoding#UTF_8>
pub fn Xml_Encoding::get_utf_8() -> Xml_Encoding {
  match f_xml_encoding__utf_8.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Xml_Encoding::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Xml_Encoding::from_jobject(obj)
  }
}

///|
let m_xml_encoding__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml$Encoding", b"valueOf", b"(Ljava/lang/String;)Landroid/util/Xml$Encoding;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Xml.Encoding#valueOf(java.lang.String)>
pub fn Xml_Encoding::value_of(name : String) -> Xml_Encoding? {
  let args = m_xml_encoding__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_xml_encoding__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_xml_encoding__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Xml_Encoding::from_jobject(obj))
  }
}

///|
let m_xml_encoding__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Xml$Encoding", b"values", b"()[Landroid/util/Xml$Encoding;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Xml.Encoding#values()>
pub fn Xml_Encoding::values() -> @JniRuntime.JObjectArray[Xml_Encoding]? {
  let value = m_xml_encoding__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Xml_Encoding::cast(obj : T) -> Xml_Encoding? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Xml_Encoding::name(self : Xml_Encoding) -> String {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Xml_Encoding::ordinal(self : Xml_Encoding) -> Int32 {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Xml_Encoding::to_string_(self : Xml_Encoding) -> String {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Xml_Encoding::equals(
  self : Xml_Encoding,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Xml_Encoding::hash_code(self : Xml_Encoding) -> Int32 {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Xml_Encoding::clone(
  self : Xml_Encoding,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsXml_Encoding] Xml_Encoding::compare_to(
  self : Xml_Encoding,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_xml_encoding())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Xml_Encoding::declaring_class(
  self : Xml_Encoding,
) -> @JavaLang.Class[Xml_Encoding] {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Xml_Encoding::finalize(self : Xml_Encoding) -> Unit {
  let super_ : @JavaLang.Enum[Xml_Encoding] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
