///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage>
/// java: android.nfc.NdefMessage
pub struct NdefMessage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NdefMessage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NdefMessage with fn from_jobject(obj) {
  NdefMessage(obj)
}

///|
pub impl @JniRuntime.JavaObject for NdefMessage with fn static_class_name() {
  Some(b"android/nfc/NdefMessage")
}

///|
pub impl Eq for NdefMessage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NdefMessage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NdefMessage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NdefMessage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NdefMessage with Eq::{equal, not_equal}

///|
pub extend NdefMessage with Hash::{hash_combine, hash}

///|
pub extend NdefMessage with Show::{output, to_string}

///|
pub impl @debug.Debug for NdefMessage with fn to_repr(self) {
  @debug.Repr::opaque_("NdefMessage", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NdefMessage with @debug.Debug::{to_repr}

///|
pub(open) trait IsNdefMessage {
  fn as_ndef_message(Self) -> NdefMessage
}

///|
pub impl IsNdefMessage for NdefMessage with fn as_ndef_message(self) {
  self
}

///|
pub extend NdefMessage with IsNdefMessage::{as_ndef_message}

///|
pub impl @AndroidOs.IsParcelable for NdefMessage with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NdefMessage with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for NdefMessage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NdefMessage with @JavaLang.IsObject::{as_object}

///|
let f_ndef_message__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefMessage", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/nfc/NdefMessage;>;
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#CREATOR>
pub fn NdefMessage::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_ndef_message__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_ndef_message__byte_array_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"getByteArrayLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#getByteArrayLength()>
pub fn NdefMessage::byte_array_length(self : NdefMessage) -> Int32 {
  let value = m_ndef_message__byte_array_length.invoke_i32_0(self.0)
  value
}

///|
let m_ndef_message__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#describeContents()>
pub fn NdefMessage::describe_contents(self : NdefMessage) -> Int32 {
  let value = m_ndef_message__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_ndef_message__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NdefMessage::equals(
  self : NdefMessage,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_ndef_message__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_ndef_message__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#hashCode()>
pub fn NdefMessage::hash_code(self : NdefMessage) -> Int32 {
  let value = m_ndef_message__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_ndef_message__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#NdefMessage(byte[])>
pub fn NdefMessage::new(
  data : @JniRuntime.JByteArray,
) -> NdefMessage raise @JniRuntime.JniError {
  let made = m_ndef_message__new.invoke_new_obj(data.as_jobject())
  match made {
    Some(obj) => NdefMessage::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ndef_message__new_array_ndef_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"<init>", b"([Landroid/nfc/NdefRecord;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#NdefMessage(android.nfc.NdefRecord[])>
pub fn NdefMessage::new_array_ndef_record(
  records : @JniRuntime.JObjectArray[NdefRecord],
) -> NdefMessage {
  let made = m_ndef_message__new_array_ndef_record.invoke_new_obj(
    records.as_jobject(),
  )
  match made {
    Some(obj) => NdefMessage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NdefMessage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ndef_message__new_ndef_record_array_ndef_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"<init>", b"(Landroid/nfc/NdefRecord;[Landroid/nfc/NdefRecord;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#NdefMessage(android.nfc.NdefRecord,%20android.nfc.NdefRecord[])>
pub fn[T : IsNdefRecord] NdefMessage::new_ndef_record_array_ndef_record(
  record : T,
  records : @JniRuntime.JObjectArray[NdefRecord],
) -> NdefMessage {
  let args = m_ndef_message__new_ndef_record_array_ndef_record.borrow_args(2)
  let held0 = record.as_ndef_record().as_jobject()
  args.set_obj(0, held0)
  let held1 = records.as_jobject()
  args.set_obj(1, held1)
  let made = m_ndef_message__new_ndef_record_array_ndef_record.invoke_new(args)
  m_ndef_message__new_ndef_record_array_ndef_record.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NdefMessage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NdefMessage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ndef_message__records : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"getRecords", b"()[Landroid/nfc/NdefRecord;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#getRecords()>
pub fn NdefMessage::records(
  self : NdefMessage,
) -> @JniRuntime.JObjectArray[NdefRecord]? {
  let value = m_ndef_message__records.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ndef_message__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"toByteArray", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#toByteArray()>
pub fn NdefMessage::to_byte_array(
  self : NdefMessage,
) -> @JniRuntime.JByteArray? {
  let value = m_ndef_message__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_ndef_message__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#toString()>
pub fn NdefMessage::to_string_(self : NdefMessage) -> String? {
  let value = m_ndef_message__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_ndef_message__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefMessage", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefMessage#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NdefMessage::write_to_parcel(
  self : NdefMessage,
  dest : T,
  flags : Int32,
) -> Unit {
  m_ndef_message__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NdefMessage::cast(obj : T) -> NdefMessage? {
  @JniRuntime.cast(obj.as_jobject())
}
