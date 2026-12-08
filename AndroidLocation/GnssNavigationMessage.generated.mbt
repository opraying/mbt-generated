///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage>
/// java: android.location.GnssNavigationMessage
pub struct GnssNavigationMessage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssNavigationMessage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssNavigationMessage with fn from_jobject(
  obj,
) {
  GnssNavigationMessage(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssNavigationMessage with fn static_class_name() {
  Some(b"android/location/GnssNavigationMessage")
}

///|
pub impl Eq for GnssNavigationMessage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssNavigationMessage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssNavigationMessage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssNavigationMessage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssNavigationMessage with Eq::{equal, not_equal}

///|
pub extend GnssNavigationMessage with Hash::{hash_combine, hash}

///|
pub extend GnssNavigationMessage with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssNavigationMessage with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssNavigationMessage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssNavigationMessage with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssNavigationMessage {
  fn as_gnss_navigation_message(Self) -> GnssNavigationMessage
}

///|
pub impl IsGnssNavigationMessage for GnssNavigationMessage with fn as_gnss_navigation_message(
  self,
) {
  self
}

///|
pub extend GnssNavigationMessage with IsGnssNavigationMessage::{
  as_gnss_navigation_message,
}

///|
pub impl @AndroidOs.IsParcelable for GnssNavigationMessage with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssNavigationMessage with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssNavigationMessage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssNavigationMessage with @JavaLang.IsObject::{as_object}

///|
let f_gnss_navigation_message__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssNavigationMessage", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssNavigationMessage;>;
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#CREATOR>
pub fn GnssNavigationMessage::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_gnss_navigation_message__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#STATUS_PARITY_PASSED>
pub const GnssNavigationMessage_STATUS_PARITY_PASSED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#STATUS_PARITY_REBUILT>
pub const GnssNavigationMessage_STATUS_PARITY_REBUILT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#STATUS_UNKNOWN>
pub const GnssNavigationMessage_STATUS_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_BDS_CNAV1>
pub const GnssNavigationMessage_TYPE_BDS_CNAV1 : Int32 = 1283

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_BDS_CNAV2>
pub const GnssNavigationMessage_TYPE_BDS_CNAV2 : Int32 = 1284

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_BDS_D1>
pub const GnssNavigationMessage_TYPE_BDS_D1 : Int32 = 1281

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_BDS_D2>
pub const GnssNavigationMessage_TYPE_BDS_D2 : Int32 = 1282

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_GAL_F>
pub const GnssNavigationMessage_TYPE_GAL_F : Int32 = 1538

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_GAL_I>
pub const GnssNavigationMessage_TYPE_GAL_I : Int32 = 1537

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_GLO_L1CA>
pub const GnssNavigationMessage_TYPE_GLO_L1CA : Int32 = 769

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_GPS_CNAV2>
pub const GnssNavigationMessage_TYPE_GPS_CNAV2 : Int32 = 260

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_GPS_L1CA>
pub const GnssNavigationMessage_TYPE_GPS_L1CA : Int32 = 257

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_GPS_L2CNAV>
pub const GnssNavigationMessage_TYPE_GPS_L2CNAV : Int32 = 258

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_GPS_L5CNAV>
pub const GnssNavigationMessage_TYPE_GPS_L5CNAV : Int32 = 259

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_IRN_L1>
pub const GnssNavigationMessage_TYPE_IRN_L1 : Int32 = 1795

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_IRN_L5>
pub const GnssNavigationMessage_TYPE_IRN_L5 : Int32 = 1794

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_IRN_L5CA>
pub const GnssNavigationMessage_TYPE_IRN_L5CA : Int32 = 1793

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_QZS_L1CA>
pub const GnssNavigationMessage_TYPE_QZS_L1CA : Int32 = 1025

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_SBS>
pub const GnssNavigationMessage_TYPE_SBS : Int32 = 513

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#TYPE_UNKNOWN>
pub const GnssNavigationMessage_TYPE_UNKNOWN : Int32 = 0

///|
let m_gnss_navigation_message__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"getData", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#getData()>
pub fn GnssNavigationMessage::data(
  self : GnssNavigationMessage,
) -> @JniRuntime.JByteArray {
  let value = m_gnss_navigation_message__data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_gnss_navigation_message__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#describeContents()>
pub fn GnssNavigationMessage::describe_contents(
  self : GnssNavigationMessage,
) -> Int32 {
  let value = m_gnss_navigation_message__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_navigation_message__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#getType()>
pub fn GnssNavigationMessage::get_type(self : GnssNavigationMessage) -> Int32 {
  let value = m_gnss_navigation_message__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_navigation_message__message_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"getMessageId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#getMessageId()>
pub fn GnssNavigationMessage::message_id(self : GnssNavigationMessage) -> Int32 {
  let value = m_gnss_navigation_message__message_id.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_navigation_message__status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"getStatus", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#getStatus()>
pub fn GnssNavigationMessage::status(self : GnssNavigationMessage) -> Int32 {
  let value = m_gnss_navigation_message__status.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_navigation_message__submessage_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"getSubmessageId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#getSubmessageId()>
pub fn GnssNavigationMessage::submessage_id(
  self : GnssNavigationMessage,
) -> Int32 {
  let value = m_gnss_navigation_message__submessage_id.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_navigation_message__svid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"getSvid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#getSvid()>
pub fn GnssNavigationMessage::svid(self : GnssNavigationMessage) -> Int32 {
  let value = m_gnss_navigation_message__svid.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_navigation_message__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#toString()>
pub fn GnssNavigationMessage::to_string_(
  self : GnssNavigationMessage,
) -> String? {
  let value = m_gnss_navigation_message__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_gnss_navigation_message__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssNavigationMessage", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssNavigationMessage#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssNavigationMessage::write_to_parcel(
  self : GnssNavigationMessage,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_gnss_navigation_message__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssNavigationMessage::cast(
  obj : T,
) -> GnssNavigationMessage? {
  @JniRuntime.cast(obj.as_jobject())
}
