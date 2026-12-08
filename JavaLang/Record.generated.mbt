///|
/// This is the common base class of all Java language record classes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Record>
/// java: java.lang.Record
pub struct Record(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Record with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Record with fn from_jobject(obj) {
  Record(obj)
}

///|
pub impl @JniRuntime.JavaObject for Record with fn static_class_name() {
  Some(b"java/lang/Record")
}

///|
pub impl Eq for Record with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Record with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Record with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Record with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Record with Eq::{equal, not_equal}

///|
pub extend Record with Hash::{hash_combine, hash}

///|
pub extend Record with Show::{output, to_string}

///|
pub impl @debug.Debug for Record with fn to_repr(self) {
  @debug.Repr::opaque_("Record", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Record with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecord {
  fn as_record(Self) -> Record
}

///|
pub impl IsRecord for Record with fn as_record(self) {
  self
}

///|
pub extend Record with IsRecord::{as_record}

///|
pub impl IsObject for Record with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Record with IsObject::{as_object}

///|
let m_record__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Record", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Indicates whether some other object is "equal to" this one.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Record#equals(java.lang.Object)>
pub fn[T : IsObject] Record::equals(
  self : Record,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_record__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn Record::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_record__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Record", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code value for the record.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Record#hashCode()>
pub fn Record::hash_code(self : Record) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_record__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Record::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_record__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Record", b"<init>", b"()V", false,
)

///|
/// Constructor for record classes to call.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Record#Record()>
pub fn Record::new() -> Record raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_record__new.invoke_new_0()
  match made {
    Some(obj) => Record::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Record::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Record::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_record__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Record", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of the record.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Record#toString()>
pub fn Record::to_string_(self : Record) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_record__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Record::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Record::cast(obj : T) -> Record? {
  @JniRuntime.cast(obj.as_jobject())
}
