///|
/// This class can be used by external clients of SimpleCursorAdapter to define how the Cursor should be converted to a String.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter.CursorToStringConverter>
/// java: android.widget.SimpleCursorAdapter$CursorToStringConverter
pub struct SimpleCursorAdapter_CursorToStringConverter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter_CursorToStringConverter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter_CursorToStringConverter with fn from_jobject(
  obj,
) {
  SimpleCursorAdapter_CursorToStringConverter(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleCursorAdapter_CursorToStringConverter with fn static_class_name() {
  Some(b"android/widget/SimpleCursorAdapter$CursorToStringConverter")
}

///|
pub impl Eq for SimpleCursorAdapter_CursorToStringConverter with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleCursorAdapter_CursorToStringConverter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleCursorAdapter_CursorToStringConverter with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleCursorAdapter_CursorToStringConverter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleCursorAdapter_CursorToStringConverter with Eq::{
  equal,
  not_equal,
}

///|
pub extend SimpleCursorAdapter_CursorToStringConverter with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SimpleCursorAdapter_CursorToStringConverter with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SimpleCursorAdapter_CursorToStringConverter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SimpleCursorAdapter_CursorToStringConverter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleCursorAdapter_CursorToStringConverter with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSimpleCursorAdapter_CursorToStringConverter {
  fn as_simple_cursor_adapter_cursor_to_string_converter(Self) -> SimpleCursorAdapter_CursorToStringConverter
}

///|
pub impl IsSimpleCursorAdapter_CursorToStringConverter for SimpleCursorAdapter_CursorToStringConverter with fn as_simple_cursor_adapter_cursor_to_string_converter(
  self,
) {
  self
}

///|
pub extend SimpleCursorAdapter_CursorToStringConverter with IsSimpleCursorAdapter_CursorToStringConverter::{
  as_simple_cursor_adapter_cursor_to_string_converter,
}

///|
pub impl @JavaLang.IsObject for SimpleCursorAdapter_CursorToStringConverter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleCursorAdapter_CursorToStringConverter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_simple_cursor_adapter_cursor_to_string_converter__convert_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorAdapter$CursorToStringConverter", b"convertToString",
  b"(Landroid/database/Cursor;)Ljava/lang/CharSequence;", false,
)

///|
/// Returns a CharSequence representing the specified Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorAdapter.CursorToStringConverter#convertToString(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorAdapter_CursorToStringConverter::convert_to_string(
  self : SimpleCursorAdapter_CursorToStringConverter,
  cursor : T,
) -> @JavaLang.CharSequence? {
  let value = m_simple_cursor_adapter_cursor_to_string_converter__convert_to_string.invoke_obj_obj(
    self.0,
    cursor.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleCursorAdapter_CursorToStringConverter::cast(
  obj : T,
) -> SimpleCursorAdapter_CursorToStringConverter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.SimpleCursorAdapter$CursorToStringConverter.convertToString`.
pub fn SimpleCursorAdapter_CursorToStringConverter::implement(
  convert_to_string : (@AndroidDatabase.Cursor?) -> @JavaLang.CharSequence? raise?,
) -> SimpleCursorAdapter_CursorToStringConverter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/SimpleCursorAdapter$CursorToStringConverter"],
    (__sig, __args) => {
      if __sig ==
        "convertToString(Landroid/database/Cursor;)Ljava/lang/CharSequence;" &&
        __args.length() >= 1 {
        let __a0 : @AndroidDatabase.Cursor? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
        }
        match convert_to_string(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  SimpleCursorAdapter_CursorToStringConverter::from_jobject(__proxy)
}
