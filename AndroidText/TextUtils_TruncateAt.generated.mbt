///|
/// signature: Ljava/lang/Enum<Landroid/text/TextUtils$TruncateAt;>;
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.TruncateAt>
/// java: android.text.TextUtils$TruncateAt
pub struct TextUtils_TruncateAt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextUtils_TruncateAt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextUtils_TruncateAt with fn from_jobject(
  obj,
) {
  TextUtils_TruncateAt(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextUtils_TruncateAt with fn static_class_name() {
  Some(b"android/text/TextUtils$TruncateAt")
}

///|
pub impl Eq for TextUtils_TruncateAt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextUtils_TruncateAt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextUtils_TruncateAt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextUtils_TruncateAt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextUtils_TruncateAt with Eq::{equal, not_equal}

///|
pub extend TextUtils_TruncateAt with Hash::{hash_combine, hash}

///|
pub extend TextUtils_TruncateAt with Show::{output, to_string}

///|
pub impl @debug.Debug for TextUtils_TruncateAt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextUtils_TruncateAt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextUtils_TruncateAt with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextUtils_TruncateAt {
  fn as_text_utils_truncate_at(Self) -> TextUtils_TruncateAt
}

///|
pub impl IsTextUtils_TruncateAt for TextUtils_TruncateAt with fn as_text_utils_truncate_at(
  self,
) {
  self
}

///|
pub extend TextUtils_TruncateAt with IsTextUtils_TruncateAt::{
  as_text_utils_truncate_at,
}

///|
pub impl @JavaIo.IsSerializable for TextUtils_TruncateAt with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TextUtils_TruncateAt with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for TextUtils_TruncateAt with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TextUtils_TruncateAt with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for TextUtils_TruncateAt with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TextUtils_TruncateAt with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TextUtils_TruncateAt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextUtils_TruncateAt with @JavaLang.IsObject::{as_object}

///|
let f_text_utils_truncate_at__end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextUtils$TruncateAt", b"END", b"Landroid/text/TextUtils$TruncateAt;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.TruncateAt#END>
pub fn TextUtils_TruncateAt::get_end() -> TextUtils_TruncateAt {
  match f_text_utils_truncate_at__end.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextUtils_TruncateAt::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextUtils_TruncateAt::from_jobject(obj)
  }
}

///|
let f_text_utils_truncate_at__marquee : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextUtils$TruncateAt", b"MARQUEE", b"Landroid/text/TextUtils$TruncateAt;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.TruncateAt#MARQUEE>
pub fn TextUtils_TruncateAt::get_marquee() -> TextUtils_TruncateAt {
  match f_text_utils_truncate_at__marquee.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextUtils_TruncateAt::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextUtils_TruncateAt::from_jobject(obj)
  }
}

///|
let f_text_utils_truncate_at__middle : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextUtils$TruncateAt", b"MIDDLE", b"Landroid/text/TextUtils$TruncateAt;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.TruncateAt#MIDDLE>
pub fn TextUtils_TruncateAt::get_middle() -> TextUtils_TruncateAt {
  match f_text_utils_truncate_at__middle.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextUtils_TruncateAt::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextUtils_TruncateAt::from_jobject(obj)
  }
}

///|
let f_text_utils_truncate_at__start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextUtils$TruncateAt", b"START", b"Landroid/text/TextUtils$TruncateAt;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.TruncateAt#START>
pub fn TextUtils_TruncateAt::get_start() -> TextUtils_TruncateAt {
  match f_text_utils_truncate_at__start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextUtils_TruncateAt::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextUtils_TruncateAt::from_jobject(obj)
  }
}

///|
let m_text_utils_truncate_at__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$TruncateAt", b"valueOf", b"(Ljava/lang/String;)Landroid/text/TextUtils$TruncateAt;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.TruncateAt#valueOf(java.lang.String)>
pub fn TextUtils_TruncateAt::value_of(name : String) -> TextUtils_TruncateAt? {
  let args = m_text_utils_truncate_at__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_text_utils_truncate_at__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_text_utils_truncate_at__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TextUtils_TruncateAt::from_jobject(obj))
  }
}

///|
let m_text_utils_truncate_at__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils$TruncateAt", b"values", b"()[Landroid/text/TextUtils$TruncateAt;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils.TruncateAt#values()>
pub fn TextUtils_TruncateAt::values() -> @JniRuntime.JObjectArray[
  TextUtils_TruncateAt,
]? {
  let value = m_text_utils_truncate_at__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextUtils_TruncateAt::cast(
  obj : T,
) -> TextUtils_TruncateAt? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TextUtils_TruncateAt::name(self : TextUtils_TruncateAt) -> String {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TextUtils_TruncateAt::ordinal(self : TextUtils_TruncateAt) -> Int32 {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TextUtils_TruncateAt::to_string_(self : TextUtils_TruncateAt) -> String {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TextUtils_TruncateAt::equals(
  self : TextUtils_TruncateAt,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TextUtils_TruncateAt::hash_code(self : TextUtils_TruncateAt) -> Int32 {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TextUtils_TruncateAt::clone(
  self : TextUtils_TruncateAt,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTextUtils_TruncateAt] TextUtils_TruncateAt::compare_to(
  self : TextUtils_TruncateAt,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_text_utils_truncate_at())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TextUtils_TruncateAt::declaring_class(
  self : TextUtils_TruncateAt,
) -> @JavaLang.Class[TextUtils_TruncateAt] {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TextUtils_TruncateAt::finalize(self : TextUtils_TruncateAt) -> Unit {
  let super_ : @JavaLang.Enum[TextUtils_TruncateAt] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
