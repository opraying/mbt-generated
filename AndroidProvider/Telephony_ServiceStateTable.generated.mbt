///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable>
/// java: android.provider.Telephony$ServiceStateTable
pub struct Telephony_ServiceStateTable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_ServiceStateTable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_ServiceStateTable with fn from_jobject(
  obj,
) {
  Telephony_ServiceStateTable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_ServiceStateTable with fn static_class_name() {
  Some(b"android/provider/Telephony$ServiceStateTable")
}

///|
pub impl Eq for Telephony_ServiceStateTable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_ServiceStateTable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_ServiceStateTable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_ServiceStateTable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_ServiceStateTable with Eq::{equal, not_equal}

///|
pub extend Telephony_ServiceStateTable with Hash::{hash_combine, hash}

///|
pub extend Telephony_ServiceStateTable with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_ServiceStateTable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_ServiceStateTable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_ServiceStateTable with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_ServiceStateTable {
  fn as_telephony_service_state_table(Self) -> Telephony_ServiceStateTable
}

///|
pub impl IsTelephony_ServiceStateTable for Telephony_ServiceStateTable with fn as_telephony_service_state_table(
  self,
) {
  self
}

///|
pub extend Telephony_ServiceStateTable with IsTelephony_ServiceStateTable::{
  as_telephony_service_state_table,
}

///|
pub impl @JavaLang.IsObject for Telephony_ServiceStateTable with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_ServiceStateTable with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#AUTHORITY>
pub const Telephony_ServiceStateTable_AUTHORITY : String = "service-state"

///|
let f_telephony_service_state_table__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$ServiceStateTable", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#CONTENT_URI>
pub fn Telephony_ServiceStateTable::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_service_state_table__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#DATA_NETWORK_TYPE>
pub const Telephony_ServiceStateTable_DATA_NETWORK_TYPE : String = "data_network_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#DATA_REG_STATE>
pub const Telephony_ServiceStateTable_DATA_REG_STATE : String = "data_reg_state"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#DUPLEX_MODE>
pub const Telephony_ServiceStateTable_DUPLEX_MODE : String = "duplex_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#IS_MANUAL_NETWORK_SELECTION>
pub const Telephony_ServiceStateTable_IS_MANUAL_NETWORK_SELECTION : String = "is_manual_network_selection"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#VOICE_OPERATOR_NUMERIC>
pub const Telephony_ServiceStateTable_VOICE_OPERATOR_NUMERIC : String = "voice_operator_numeric"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#VOICE_REG_STATE>
pub const Telephony_ServiceStateTable_VOICE_REG_STATE : String = "voice_reg_state"

///|
let m_telephony_service_state_table__get_uri_for_subscription_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$ServiceStateTable", b"getUriForSubscriptionId", b"(I)Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#getUriForSubscriptionId(int)>
pub fn Telephony_ServiceStateTable::get_uri_for_subscription_id(
  subscription_id : Int32,
) -> @AndroidNet.Uri? {
  let value = m_telephony_service_state_table__get_uri_for_subscription_id.invoke_static_obj_i32(
    subscription_id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_telephony_service_state_table__get_uri_for_subscription_id_and_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$ServiceStateTable", b"getUriForSubscriptionIdAndField",
  b"(ILjava/lang/String;)Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.ServiceStateTable#getUriForSubscriptionIdAndField(int,%20java.lang.String)>
pub fn Telephony_ServiceStateTable::get_uri_for_subscription_id_and_field(
  subscription_id : Int32,
  field : String,
) -> @AndroidNet.Uri? {
  let args = m_telephony_service_state_table__get_uri_for_subscription_id_and_field.borrow_args(
    2,
  )
  args.set_i32(0, subscription_id)
  args.set_string(1, field)
  let value = m_telephony_service_state_table__get_uri_for_subscription_id_and_field.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_telephony_service_state_table__get_uri_for_subscription_id_and_field.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_ServiceStateTable::cast(
  obj : T,
) -> Telephony_ServiceStateTable? {
  @JniRuntime.cast(obj.as_jobject())
}
