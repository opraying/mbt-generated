///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat>
/// java: android.icu.text.SelectFormat
pub struct SelectFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SelectFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SelectFormat with fn from_jobject(obj) {
  SelectFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SelectFormat with fn static_class_name() {
  Some(b"android/icu/text/SelectFormat")
}

///|
pub impl Eq for SelectFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SelectFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SelectFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SelectFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SelectFormat with Eq::{equal, not_equal}

///|
pub extend SelectFormat with Hash::{hash_combine, hash}

///|
pub extend SelectFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for SelectFormat with fn to_repr(self) {
  @debug.Repr::opaque_("SelectFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SelectFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSelectFormat {
  fn as_select_format(Self) -> SelectFormat
}

///|
pub impl IsSelectFormat for SelectFormat with fn as_select_format(self) {
  self
}

///|
pub extend SelectFormat with IsSelectFormat::{as_select_format}

///|
pub impl @JavaIo.IsSerializable for SelectFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SelectFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for SelectFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend SelectFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for SelectFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SelectFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for SelectFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend SelectFormat with @JavaText.IsFormat::{as_format}

///|
let m_select_format__apply_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"applyPattern", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#applyPattern(java.lang.String)>
pub fn SelectFormat::apply_pattern(
  self : SelectFormat,
  pattern : String,
) -> Unit {
  let args = m_select_format__apply_pattern.borrow_args(1)
  args.set_string(0, pattern)
  m_select_format__apply_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_select_format__apply_pattern.release_args()
}

///|
let m_select_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SelectFormat::equals(
  self : SelectFormat,
  obj : T,
) -> Bool {
  let value = m_select_format__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_select_format__format_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"format", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#format(java.lang.String)>
pub fn SelectFormat::format_string(
  self : SelectFormat,
  keyword : String,
) -> String? {
  let args = m_select_format__format_string.borrow_args(1)
  args.set_string(0, keyword)
  let value = m_select_format__format_string.invoke_string(self.0, args)
  args.drop_locals()
  m_select_format__format_string.release_args()
  value
}

///|
let m_select_format__format_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"format", b"(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] SelectFormat::format_string_buffer_field_position(
  self : SelectFormat,
  keyword : T0,
  to_append_to : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_select_format__format_string_buffer_field_position.borrow_args(3)
  let held0 = keyword.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_select_format__format_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_select_format__format_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_select_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#hashCode()>
pub fn SelectFormat::hash_code(self : SelectFormat) -> Int32 {
  let value = m_select_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_select_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#SelectFormat(java.lang.String)>
pub fn SelectFormat::new(pattern : String) -> SelectFormat {
  let args = m_select_format__new.borrow_args(1)
  args.set_string(0, pattern)
  let made = m_select_format__new.invoke_new(args)
  args.drop_locals()
  m_select_format__new.release_args()
  match made {
    Some(obj) => SelectFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SelectFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_select_format__parse_object_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"parseObject", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] SelectFormat::parse_object_parse_position(
  self : SelectFormat,
  source : String,
  pos : T,
) -> @JavaLang.Object? {
  let args = m_select_format__parse_object_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_select_format__parse_object_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_select_format__parse_object_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_select_format__to_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"toPattern", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#toPattern()>
pub fn SelectFormat::to_pattern(self : SelectFormat) -> String? {
  let value = m_select_format__to_pattern.invoke_string_0(self.0)
  value
}

///|
let m_select_format__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SelectFormat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SelectFormat#toString()>
pub fn SelectFormat::to_string_(self : SelectFormat) -> String? {
  let value = m_select_format__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SelectFormat::cast(obj : T) -> SelectFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
