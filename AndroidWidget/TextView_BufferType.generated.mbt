///|
/// Type of the text buffer that defines the characteristics of the text such as static, styleable, or editable.
/// signature: Ljava/lang/Enum<Landroid/widget/TextView$BufferType;>;
/// Docs: <https://developer.android.com/reference/android/widget/TextView.BufferType>
/// java: android.widget.TextView$BufferType
pub struct TextView_BufferType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextView_BufferType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextView_BufferType with fn from_jobject(
  obj,
) {
  TextView_BufferType(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextView_BufferType with fn static_class_name() {
  Some(b"android/widget/TextView$BufferType")
}

///|
pub impl Eq for TextView_BufferType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextView_BufferType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextView_BufferType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextView_BufferType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextView_BufferType with Eq::{equal, not_equal}

///|
pub extend TextView_BufferType with Hash::{hash_combine, hash}

///|
pub extend TextView_BufferType with Show::{output, to_string}

///|
pub impl @debug.Debug for TextView_BufferType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextView_BufferType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextView_BufferType with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextView_BufferType {
  fn as_text_view_buffer_type(Self) -> TextView_BufferType
}

///|
pub impl IsTextView_BufferType for TextView_BufferType with fn as_text_view_buffer_type(
  self,
) {
  self
}

///|
pub extend TextView_BufferType with IsTextView_BufferType::{
  as_text_view_buffer_type,
}

///|
pub impl @JavaIo.IsSerializable for TextView_BufferType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TextView_BufferType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for TextView_BufferType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TextView_BufferType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for TextView_BufferType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TextView_BufferType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TextView_BufferType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextView_BufferType with @JavaLang.IsObject::{as_object}

///|
let f_text_view_buffer_type__editable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/TextView$BufferType", b"EDITABLE", b"Landroid/widget/TextView$BufferType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView.BufferType#EDITABLE>
pub fn TextView_BufferType::get_editable() -> TextView_BufferType {
  match f_text_view_buffer_type__editable.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextView_BufferType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextView_BufferType::from_jobject(obj)
  }
}

///|
let f_text_view_buffer_type__normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/TextView$BufferType", b"NORMAL", b"Landroid/widget/TextView$BufferType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView.BufferType#NORMAL>
pub fn TextView_BufferType::get_normal() -> TextView_BufferType {
  match f_text_view_buffer_type__normal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextView_BufferType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextView_BufferType::from_jobject(obj)
  }
}

///|
let f_text_view_buffer_type__spannable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/TextView$BufferType", b"SPANNABLE", b"Landroid/widget/TextView$BufferType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView.BufferType#SPANNABLE>
pub fn TextView_BufferType::get_spannable() -> TextView_BufferType {
  match f_text_view_buffer_type__spannable.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextView_BufferType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextView_BufferType::from_jobject(obj)
  }
}

///|
let m_text_view_buffer_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView$BufferType", b"valueOf", b"(Ljava/lang/String;)Landroid/widget/TextView$BufferType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView.BufferType#valueOf(java.lang.String)>
pub fn TextView_BufferType::value_of(name : String) -> TextView_BufferType? {
  let args = m_text_view_buffer_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_text_view_buffer_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_text_view_buffer_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TextView_BufferType::from_jobject(obj))
  }
}

///|
let m_text_view_buffer_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView$BufferType", b"values", b"()[Landroid/widget/TextView$BufferType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView.BufferType#values()>
pub fn TextView_BufferType::values() -> @JniRuntime.JObjectArray[
  TextView_BufferType,
]? {
  let value = m_text_view_buffer_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextView_BufferType::cast(
  obj : T,
) -> TextView_BufferType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TextView_BufferType::name(self : TextView_BufferType) -> String {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TextView_BufferType::ordinal(self : TextView_BufferType) -> Int32 {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TextView_BufferType::to_string_(self : TextView_BufferType) -> String {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TextView_BufferType::equals(
  self : TextView_BufferType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TextView_BufferType::hash_code(self : TextView_BufferType) -> Int32 {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TextView_BufferType::clone(
  self : TextView_BufferType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTextView_BufferType] TextView_BufferType::compare_to(
  self : TextView_BufferType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_text_view_buffer_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TextView_BufferType::declaring_class(
  self : TextView_BufferType,
) -> @JavaLang.Class[TextView_BufferType] {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TextView_BufferType::finalize(self : TextView_BufferType) -> Unit {
  let super_ : @JavaLang.Enum[TextView_BufferType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
