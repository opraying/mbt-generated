///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord>
/// java: android.nfc.NdefRecord
pub struct NdefRecord(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NdefRecord with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NdefRecord with fn from_jobject(obj) {
  NdefRecord(obj)
}

///|
pub impl @JniRuntime.JavaObject for NdefRecord with fn static_class_name() {
  Some(b"android/nfc/NdefRecord")
}

///|
pub impl Eq for NdefRecord with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NdefRecord with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NdefRecord with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NdefRecord with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NdefRecord with Eq::{equal, not_equal}

///|
pub extend NdefRecord with Hash::{hash_combine, hash}

///|
pub extend NdefRecord with Show::{output, to_string}

///|
pub impl @debug.Debug for NdefRecord with fn to_repr(self) {
  @debug.Repr::opaque_("NdefRecord", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NdefRecord with @debug.Debug::{to_repr}

///|
pub(open) trait IsNdefRecord {
  fn as_ndef_record(Self) -> NdefRecord
}

///|
pub impl IsNdefRecord for NdefRecord with fn as_ndef_record(self) {
  self
}

///|
pub extend NdefRecord with IsNdefRecord::{as_ndef_record}

///|
pub impl @AndroidOs.IsParcelable for NdefRecord with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NdefRecord with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for NdefRecord with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NdefRecord with @JavaLang.IsObject::{as_object}

///|
let f_ndef_record__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/nfc/NdefRecord;>;
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#CREATOR>
pub fn NdefRecord::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_ndef_record__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_ndef_record__rtd_alternative_carrier : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"RTD_ALTERNATIVE_CARRIER", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#RTD_ALTERNATIVE_CARRIER>
pub fn NdefRecord::get_rtd_alternative_carrier() -> @JniRuntime.JByteArray? {
  match f_ndef_record__rtd_alternative_carrier.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_ndef_record__rtd_handover_carrier : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"RTD_HANDOVER_CARRIER", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#RTD_HANDOVER_CARRIER>
pub fn NdefRecord::get_rtd_handover_carrier() -> @JniRuntime.JByteArray? {
  match f_ndef_record__rtd_handover_carrier.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_ndef_record__rtd_handover_request : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"RTD_HANDOVER_REQUEST", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#RTD_HANDOVER_REQUEST>
pub fn NdefRecord::get_rtd_handover_request() -> @JniRuntime.JByteArray? {
  match f_ndef_record__rtd_handover_request.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_ndef_record__rtd_handover_select : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"RTD_HANDOVER_SELECT", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#RTD_HANDOVER_SELECT>
pub fn NdefRecord::get_rtd_handover_select() -> @JniRuntime.JByteArray? {
  match f_ndef_record__rtd_handover_select.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_ndef_record__rtd_smart_poster : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"RTD_SMART_POSTER", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#RTD_SMART_POSTER>
pub fn NdefRecord::get_rtd_smart_poster() -> @JniRuntime.JByteArray? {
  match f_ndef_record__rtd_smart_poster.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_ndef_record__rtd_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"RTD_TEXT", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#RTD_TEXT>
pub fn NdefRecord::get_rtd_text() -> @JniRuntime.JByteArray? {
  match f_ndef_record__rtd_text.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_ndef_record__rtd_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"RTD_URI", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#RTD_URI>
pub fn NdefRecord::get_rtd_uri() -> @JniRuntime.JByteArray? {
  match f_ndef_record__rtd_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_ndef_record__tnf_absolute_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"TNF_ABSOLUTE_URI", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#TNF_ABSOLUTE_URI>
pub fn NdefRecord::get_tnf_absolute_uri() -> Int16 {
  f_ndef_record__tnf_absolute_uri.get_static_i16()
}

///|
let f_ndef_record__tnf_empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"TNF_EMPTY", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#TNF_EMPTY>
pub fn NdefRecord::get_tnf_empty() -> Int16 {
  f_ndef_record__tnf_empty.get_static_i16()
}

///|
let f_ndef_record__tnf_external_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"TNF_EXTERNAL_TYPE", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#TNF_EXTERNAL_TYPE>
pub fn NdefRecord::get_tnf_external_type() -> Int16 {
  f_ndef_record__tnf_external_type.get_static_i16()
}

///|
let f_ndef_record__tnf_mime_media : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"TNF_MIME_MEDIA", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#TNF_MIME_MEDIA>
pub fn NdefRecord::get_tnf_mime_media() -> Int16 {
  f_ndef_record__tnf_mime_media.get_static_i16()
}

///|
let f_ndef_record__tnf_unchanged : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"TNF_UNCHANGED", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#TNF_UNCHANGED>
pub fn NdefRecord::get_tnf_unchanged() -> Int16 {
  f_ndef_record__tnf_unchanged.get_static_i16()
}

///|
let f_ndef_record__tnf_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"TNF_UNKNOWN", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#TNF_UNKNOWN>
pub fn NdefRecord::get_tnf_unknown() -> Int16 {
  f_ndef_record__tnf_unknown.get_static_i16()
}

///|
let f_ndef_record__tnf_well_known : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/NdefRecord", b"TNF_WELL_KNOWN", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#TNF_WELL_KNOWN>
pub fn NdefRecord::get_tnf_well_known() -> Int16 {
  f_ndef_record__tnf_well_known.get_static_i16()
}

///|
let m_ndef_record__create_application_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"createApplicationRecord", b"(Ljava/lang/String;)Landroid/nfc/NdefRecord;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#createApplicationRecord(java.lang.String)>
pub fn NdefRecord::create_application_record(
  package_name : String,
) -> NdefRecord? {
  let args = m_ndef_record__create_application_record.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_ndef_record__create_application_record.invoke_static_obj(args)
  args.drop_locals()
  m_ndef_record__create_application_record.release_args()
  match value {
    None => None
    Some(obj) => Some(NdefRecord::from_jobject(obj))
  }
}

///|
let m_ndef_record__create_external : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"createExternal", b"(Ljava/lang/String;Ljava/lang/String;[B)Landroid/nfc/NdefRecord;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#createExternal(java.lang.String,%20java.lang.String,%20byte[])>
pub fn NdefRecord::create_external(
  domain : String,
  type_ : String,
  data : @JniRuntime.JByteArray,
) -> NdefRecord? {
  let args = m_ndef_record__create_external.borrow_args(3)
  args.set_string(0, domain)
  args.set_string(1, type_)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  let value = m_ndef_record__create_external.invoke_static_obj(args)
  args.drop_locals()
  m_ndef_record__create_external.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(NdefRecord::from_jobject(obj))
  }
}

///|
let m_ndef_record__create_mime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"createMime", b"(Ljava/lang/String;[B)Landroid/nfc/NdefRecord;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#createMime(java.lang.String,%20byte[])>
pub fn NdefRecord::create_mime(
  mime_type : String,
  mime_data : @JniRuntime.JByteArray,
) -> NdefRecord? {
  let args = m_ndef_record__create_mime.borrow_args(2)
  args.set_string(0, mime_type)
  let held1 = mime_data.as_jobject()
  args.set_obj(1, held1)
  let value = m_ndef_record__create_mime.invoke_static_obj(args)
  args.drop_locals()
  m_ndef_record__create_mime.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(NdefRecord::from_jobject(obj))
  }
}

///|
let m_ndef_record__create_text_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"createTextRecord", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/nfc/NdefRecord;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#createTextRecord(java.lang.String,%20java.lang.String)>
pub fn NdefRecord::create_text_record(
  language_code : String,
  text : String,
) -> NdefRecord? {
  let args = m_ndef_record__create_text_record.borrow_args(2)
  args.set_string(0, language_code)
  args.set_string(1, text)
  let value = m_ndef_record__create_text_record.invoke_static_obj(args)
  args.drop_locals()
  m_ndef_record__create_text_record.release_args()
  match value {
    None => None
    Some(obj) => Some(NdefRecord::from_jobject(obj))
  }
}

///|
let m_ndef_record__create_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"createUri", b"(Landroid/net/Uri;)Landroid/nfc/NdefRecord;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#createUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] NdefRecord::create_uri(uri : T) -> NdefRecord? {
  let value = m_ndef_record__create_uri.invoke_static_obj_obj(
    uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NdefRecord::from_jobject(obj))
  }
}

///|
let m_ndef_record__create_uri_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"createUri", b"(Ljava/lang/String;)Landroid/nfc/NdefRecord;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#createUri(java.lang.String)>
pub fn NdefRecord::create_uri_string(uri_string : String) -> NdefRecord? {
  let args = m_ndef_record__create_uri_string.borrow_args(1)
  args.set_string(0, uri_string)
  let value = m_ndef_record__create_uri_string.invoke_static_obj(args)
  args.drop_locals()
  m_ndef_record__create_uri_string.release_args()
  match value {
    None => None
    Some(obj) => Some(NdefRecord::from_jobject(obj))
  }
}

///|
let m_ndef_record__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#describeContents()>
pub fn NdefRecord::describe_contents(self : NdefRecord) -> Int32 {
  let value = m_ndef_record__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_ndef_record__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NdefRecord::equals(
  self : NdefRecord,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_ndef_record__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_ndef_record__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"getType", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#getType()>
pub fn NdefRecord::get_type(self : NdefRecord) -> @JniRuntime.JByteArray? {
  let value = m_ndef_record__get_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_ndef_record__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#hashCode()>
pub fn NdefRecord::hash_code(self : NdefRecord) -> Int32 {
  let value = m_ndef_record__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_ndef_record__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"getId", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#getId()>
pub fn NdefRecord::id(self : NdefRecord) -> @JniRuntime.JByteArray? {
  let value = m_ndef_record__id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_ndef_record__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#NdefRecord(byte[])>
pub fn NdefRecord::new(
  data : @JniRuntime.JByteArray,
) -> NdefRecord raise @JniRuntime.JniError {
  let made = m_ndef_record__new.invoke_new_obj(data.as_jobject())
  match made {
    Some(obj) => NdefRecord::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ndef_record__new_short_array_byte_array_byte_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"<init>", b"(S[B[B[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#NdefRecord(short,%20byte[],%20byte[],%20byte[])>
pub fn NdefRecord::new_short_array_byte_array_byte_array_byte(
  tnf : Int16,
  type_ : @JniRuntime.JByteArray,
  id : @JniRuntime.JByteArray,
  payload : @JniRuntime.JByteArray,
) -> NdefRecord {
  let args = m_ndef_record__new_short_array_byte_array_byte_array_byte.borrow_args(
    4,
  )
  args.set_i16(0, tnf)
  let held1 = type_.as_jobject()
  args.set_obj(1, held1)
  let held2 = id.as_jobject()
  args.set_obj(2, held2)
  let held3 = payload.as_jobject()
  args.set_obj(3, held3)
  let made = m_ndef_record__new_short_array_byte_array_byte_array_byte.invoke_new(
    args,
  )
  m_ndef_record__new_short_array_byte_array_byte_array_byte.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => NdefRecord::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NdefRecord::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ndef_record__payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"getPayload", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#getPayload()>
pub fn NdefRecord::payload(self : NdefRecord) -> @JniRuntime.JByteArray? {
  let value = m_ndef_record__payload.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_ndef_record__tnf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"getTnf", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#getTnf()>
pub fn NdefRecord::tnf(self : NdefRecord) -> Int16 {
  let value = m_ndef_record__tnf.invoke_i16_0(self.0)
  value
}

///|
let m_ndef_record__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"toByteArray", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#toByteArray()>
pub fn NdefRecord::to_byte_array(self : NdefRecord) -> @JniRuntime.JByteArray? {
  let value = m_ndef_record__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_ndef_record__to_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"toMimeType", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#toMimeType()>
pub fn NdefRecord::to_mime_type(self : NdefRecord) -> String? {
  let value = m_ndef_record__to_mime_type.invoke_string_0(self.0)
  value
}

///|
let m_ndef_record__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#toString()>
pub fn NdefRecord::to_string_(self : NdefRecord) -> String? {
  let value = m_ndef_record__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_ndef_record__to_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"toUri", b"()Landroid/net/Uri;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#toUri()>
pub fn NdefRecord::to_uri(self : NdefRecord) -> @AndroidNet.Uri? {
  let value = m_ndef_record__to_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_ndef_record__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NdefRecord", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NdefRecord#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NdefRecord::write_to_parcel(
  self : NdefRecord,
  dest : T,
  flags : Int32,
) -> Unit {
  m_ndef_record__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NdefRecord::cast(obj : T) -> NdefRecord? {
  @JniRuntime.cast(obj.as_jobject())
}
