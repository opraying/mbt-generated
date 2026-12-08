///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat.Field>
/// java: android.icu.text.MessageFormat$Field
pub struct MessageFormat_Field(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessageFormat_Field with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessageFormat_Field with fn from_jobject(
  obj,
) {
  MessageFormat_Field(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessageFormat_Field with fn static_class_name() {
  Some(b"android/icu/text/MessageFormat$Field")
}

///|
pub impl Eq for MessageFormat_Field with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessageFormat_Field with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessageFormat_Field with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessageFormat_Field with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessageFormat_Field with Eq::{equal, not_equal}

///|
pub extend MessageFormat_Field with Hash::{hash_combine, hash}

///|
pub extend MessageFormat_Field with Show::{output, to_string}

///|
pub impl @debug.Debug for MessageFormat_Field with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessageFormat_Field",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessageFormat_Field with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessageFormat_Field {
  fn as_message_format_field(Self) -> MessageFormat_Field
}

///|
pub impl IsMessageFormat_Field for MessageFormat_Field with fn as_message_format_field(
  self,
) {
  self
}

///|
pub extend MessageFormat_Field with IsMessageFormat_Field::{
  as_message_format_field,
}

///|
pub impl @JavaIo.IsSerializable for MessageFormat_Field with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MessageFormat_Field with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for MessageFormat_Field with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessageFormat_Field with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsAttributedCharacterIterator_Attribute for MessageFormat_Field with fn as_attributed_character_iterator_attribute(
  self,
) {
  @JavaText.AttributedCharacterIterator_Attribute::from_jobject(self.0)
}

///|
pub extend MessageFormat_Field with @JavaText.IsAttributedCharacterIterator_Attribute::{
  as_attributed_character_iterator_attribute,
}

///|
pub impl @JavaText.IsFormat_Field for MessageFormat_Field with fn as_format_field(
  self,
) {
  @JavaText.Format_Field::from_jobject(self.0)
}

///|
pub extend MessageFormat_Field with @JavaText.IsFormat_Field::{as_format_field}

///|
let f_message_format_field__argument : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessageFormat$Field", b"ARGUMENT", b"Landroid/icu/text/MessageFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat.Field#ARGUMENT>
pub fn MessageFormat_Field::get_argument() -> MessageFormat_Field? {
  match f_message_format_field__argument.get_static_obj() {
    None => None
    Some(obj) => Some(MessageFormat_Field::from_jobject(obj))
  }
}

///|
let m_message_format_field__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat$Field", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat.Field#Field(java.lang.String)>
pub fn MessageFormat_Field::new(name : String) -> MessageFormat_Field {
  let args = m_message_format_field__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_message_format_field__new.invoke_new(args)
  args.drop_locals()
  m_message_format_field__new.release_args()
  match made {
    Some(obj) => MessageFormat_Field::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessageFormat_Field::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message_format_field__read_resolve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat$Field", b"readResolve", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat.Field#readResolve()>
pub fn MessageFormat_Field::read_resolve(
  self : MessageFormat_Field,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_message_format_field__read_resolve.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MessageFormat_Field::cast(
  obj : T,
) -> MessageFormat_Field? {
  @JniRuntime.cast(obj.as_jobject())
}
