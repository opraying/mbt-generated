///|
/// Contains the recent calls.
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls>
/// java: android.provider.CallLog$Calls
pub struct CallLog_Calls(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CallLog_Calls with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CallLog_Calls with fn from_jobject(obj) {
  CallLog_Calls(obj)
}

///|
pub impl @JniRuntime.JavaObject for CallLog_Calls with fn static_class_name() {
  Some(b"android/provider/CallLog$Calls")
}

///|
pub impl Eq for CallLog_Calls with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CallLog_Calls with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CallLog_Calls with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CallLog_Calls with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CallLog_Calls with Eq::{equal, not_equal}

///|
pub extend CallLog_Calls with Hash::{hash_combine, hash}

///|
pub extend CallLog_Calls with Show::{output, to_string}

///|
pub impl @debug.Debug for CallLog_Calls with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CallLog_Calls",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CallLog_Calls with @debug.Debug::{to_repr}

///|
pub(open) trait IsCallLog_Calls {
  fn as_call_log_calls(Self) -> CallLog_Calls
}

///|
pub impl IsCallLog_Calls for CallLog_Calls with fn as_call_log_calls(self) {
  self
}

///|
pub extend CallLog_Calls with IsCallLog_Calls::{as_call_log_calls}

///|
pub impl IsBaseColumns for CallLog_Calls with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CallLog_Calls with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for CallLog_Calls with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CallLog_Calls with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#ANSWERED_EXTERNALLY_TYPE>
pub const CallLog_Calls_ANSWERED_EXTERNALLY_TYPE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#ASSERTED_DISPLAY_NAME>
pub const CallLog_Calls_ASSERTED_DISPLAY_NAME : String = "asserted_display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#AUTO_MISSED_EMERGENCY_CALL>
pub const CallLog_Calls_AUTO_MISSED_EMERGENCY_CALL : Int64 = 1L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#AUTO_MISSED_MAXIMUM_DIALING>
pub const CallLog_Calls_AUTO_MISSED_MAXIMUM_DIALING : Int64 = 4L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#AUTO_MISSED_MAXIMUM_RINGING>
pub const CallLog_Calls_AUTO_MISSED_MAXIMUM_RINGING : Int64 = 2L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCKED_TYPE>
pub const CallLog_Calls_BLOCKED_TYPE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON>
pub const CallLog_Calls_BLOCK_REASON : String = "block_reason"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON_BLOCKED_NUMBER>
pub const CallLog_Calls_BLOCK_REASON_BLOCKED_NUMBER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON_CALL_SCREENING_SERVICE>
pub const CallLog_Calls_BLOCK_REASON_CALL_SCREENING_SERVICE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON_DIRECT_TO_VOICEMAIL>
pub const CallLog_Calls_BLOCK_REASON_DIRECT_TO_VOICEMAIL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON_NOT_BLOCKED>
pub const CallLog_Calls_BLOCK_REASON_NOT_BLOCKED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON_NOT_IN_CONTACTS>
pub const CallLog_Calls_BLOCK_REASON_NOT_IN_CONTACTS : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON_PAY_PHONE>
pub const CallLog_Calls_BLOCK_REASON_PAY_PHONE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON_RESTRICTED_NUMBER>
pub const CallLog_Calls_BLOCK_REASON_RESTRICTED_NUMBER : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#BLOCK_REASON_UNKNOWN_NUMBER>
pub const CallLog_Calls_BLOCK_REASON_UNKNOWN_NUMBER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_FORMATTED_NUMBER>
pub const CallLog_Calls_CACHED_FORMATTED_NUMBER : String = "formatted_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_LOOKUP_URI>
pub const CallLog_Calls_CACHED_LOOKUP_URI : String = "lookup_uri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_MATCHED_NUMBER>
pub const CallLog_Calls_CACHED_MATCHED_NUMBER : String = "matched_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_NAME>
pub const CallLog_Calls_CACHED_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_NORMALIZED_NUMBER>
pub const CallLog_Calls_CACHED_NORMALIZED_NUMBER : String = "normalized_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_NUMBER_LABEL>
pub const CallLog_Calls_CACHED_NUMBER_LABEL : String = "numberlabel"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_NUMBER_TYPE>
pub const CallLog_Calls_CACHED_NUMBER_TYPE : String = "numbertype"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_PHOTO_ID>
pub const CallLog_Calls_CACHED_PHOTO_ID : String = "photo_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CACHED_PHOTO_URI>
pub const CallLog_Calls_CACHED_PHOTO_URI : String = "photo_uri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CALL_SCREENING_APP_NAME>
pub const CallLog_Calls_CALL_SCREENING_APP_NAME : String = "call_screening_app_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CALL_SCREENING_COMPONENT_NAME>
pub const CallLog_Calls_CALL_SCREENING_COMPONENT_NAME : String = "call_screening_component_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#COMPOSER_PHOTO_URI>
pub const CallLog_Calls_COMPOSER_PHOTO_URI : String = "composer_photo_uri"

///|
let f_call_log_calls__content_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CallLog$Calls", b"CONTENT_FILTER_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CONTENT_FILTER_URI>
pub fn CallLog_Calls::get_content_filter_uri() -> @AndroidNet.Uri? {
  match f_call_log_calls__content_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CONTENT_ITEM_TYPE>
pub const CallLog_Calls_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/calls"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CONTENT_TYPE>
pub const CallLog_Calls_CONTENT_TYPE : String = "vnd.android.cursor.dir/calls"

///|
let f_call_log_calls__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CallLog$Calls", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CONTENT_URI>
pub fn CallLog_Calls::get_content_uri() -> @AndroidNet.Uri? {
  match f_call_log_calls__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_call_log_calls__content_uri_with_voicemail : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CallLog$Calls", b"CONTENT_URI_WITH_VOICEMAIL", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#CONTENT_URI_WITH_VOICEMAIL>
pub fn CallLog_Calls::get_content_uri_with_voicemail() -> @AndroidNet.Uri? {
  match f_call_log_calls__content_uri_with_voicemail.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#COUNTRY_ISO>
pub const CallLog_Calls_COUNTRY_ISO : String = "countryiso"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#DATA_USAGE>
pub const CallLog_Calls_DATA_USAGE : String = "data_usage"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#DATE>
pub const CallLog_Calls_DATE : String = "date"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#DEFAULT_SORT_ORDER>
pub const CallLog_Calls_DEFAULT_SORT_ORDER : String = "date DESC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#DURATION>
pub const CallLog_Calls_DURATION : String = "duration"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#EXTRA_CALL_TYPE_FILTER>
pub const CallLog_Calls_EXTRA_CALL_TYPE_FILTER : String = "android.provider.extra.CALL_TYPE_FILTER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#FEATURES>
pub const CallLog_Calls_FEATURES : String = "features"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#FEATURES_ASSISTED_DIALING_USED>
pub const CallLog_Calls_FEATURES_ASSISTED_DIALING_USED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#FEATURES_HD_CALL>
pub const CallLog_Calls_FEATURES_HD_CALL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#FEATURES_PULLED_EXTERNALLY>
pub const CallLog_Calls_FEATURES_PULLED_EXTERNALLY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#FEATURES_RTT>
pub const CallLog_Calls_FEATURES_RTT : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#FEATURES_VIDEO>
pub const CallLog_Calls_FEATURES_VIDEO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#FEATURES_VOLTE>
pub const CallLog_Calls_FEATURES_VOLTE : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#FEATURES_WIFI>
pub const CallLog_Calls_FEATURES_WIFI : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#GEOCODED_LOCATION>
pub const CallLog_Calls_GEOCODED_LOCATION : String = "geocoded_location"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#INCOMING_TYPE>
pub const CallLog_Calls_INCOMING_TYPE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#IS_BUSINESS_CALL>
pub const CallLog_Calls_IS_BUSINESS_CALL : String = "is_business_call"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#IS_READ>
pub const CallLog_Calls_IS_READ : String = "is_read"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#LAST_MODIFIED>
pub const CallLog_Calls_LAST_MODIFIED : String = "last_modified"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#LIMIT_PARAM_KEY>
pub const CallLog_Calls_LIMIT_PARAM_KEY : String = "limit"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#LOCATION>
pub const CallLog_Calls_LOCATION : String = "location"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#MISSED_REASON>
pub const CallLog_Calls_MISSED_REASON : String = "missed_reason"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#MISSED_REASON_NOT_MISSED>
pub const CallLog_Calls_MISSED_REASON_NOT_MISSED : Int64 = 0L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#MISSED_TYPE>
pub const CallLog_Calls_MISSED_TYPE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#NEW>
pub const CallLog_Calls_NEW : String = "new"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#NUMBER>
pub const CallLog_Calls_NUMBER : String = "number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#NUMBER_PRESENTATION>
pub const CallLog_Calls_NUMBER_PRESENTATION : String = "presentation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#OFFSET_PARAM_KEY>
pub const CallLog_Calls_OFFSET_PARAM_KEY : String = "offset"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#OUTGOING_TYPE>
pub const CallLog_Calls_OUTGOING_TYPE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PHONE_ACCOUNT_COMPONENT_NAME>
pub const CallLog_Calls_PHONE_ACCOUNT_COMPONENT_NAME : String = "subscription_component_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PHONE_ACCOUNT_ID>
pub const CallLog_Calls_PHONE_ACCOUNT_ID : String = "subscription_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#POST_DIAL_DIGITS>
pub const CallLog_Calls_POST_DIAL_DIGITS : String = "post_dial_digits"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PRESENTATION_ALLOWED>
pub const CallLog_Calls_PRESENTATION_ALLOWED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PRESENTATION_PAYPHONE>
pub const CallLog_Calls_PRESENTATION_PAYPHONE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PRESENTATION_RESTRICTED>
pub const CallLog_Calls_PRESENTATION_RESTRICTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PRESENTATION_UNAVAILABLE>
pub const CallLog_Calls_PRESENTATION_UNAVAILABLE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PRESENTATION_UNKNOWN>
pub const CallLog_Calls_PRESENTATION_UNKNOWN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PRIORITY>
pub const CallLog_Calls_PRIORITY : String = "priority"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PRIORITY_NORMAL>
pub const CallLog_Calls_PRIORITY_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#PRIORITY_URGENT>
pub const CallLog_Calls_PRIORITY_URGENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#REJECTED_TYPE>
pub const CallLog_Calls_REJECTED_TYPE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#SUBJECT>
pub const CallLog_Calls_SUBJECT : String = "subject"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#TRANSCRIPTION>
pub const CallLog_Calls_TRANSCRIPTION : String = "transcription"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#TYPE>
pub const CallLog_Calls_TYPE : String = "type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#USER_MISSED_CALL_FILTERS_TIMEOUT>
pub const CallLog_Calls_USER_MISSED_CALL_FILTERS_TIMEOUT : Int64 = 4194304L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#USER_MISSED_CALL_SCREENING_SERVICE_SILENCED>
pub const CallLog_Calls_USER_MISSED_CALL_SCREENING_SERVICE_SILENCED : Int64 = 2097152L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#USER_MISSED_DND_MODE>
pub const CallLog_Calls_USER_MISSED_DND_MODE : Int64 = 262144L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#USER_MISSED_LOW_RING_VOLUME>
pub const CallLog_Calls_USER_MISSED_LOW_RING_VOLUME : Int64 = 524288L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#USER_MISSED_NO_ANSWER>
pub const CallLog_Calls_USER_MISSED_NO_ANSWER : Int64 = 65536L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#USER_MISSED_NO_VIBRATE>
pub const CallLog_Calls_USER_MISSED_NO_VIBRATE : Int64 = 1048576L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#USER_MISSED_SHORT_RING>
pub const CallLog_Calls_USER_MISSED_SHORT_RING : Int64 = 131072L

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#VIA_NUMBER>
pub const CallLog_Calls_VIA_NUMBER : String = "via_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#VOICEMAIL_TYPE>
pub const CallLog_Calls_VOICEMAIL_TYPE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#VOICEMAIL_URI>
pub const CallLog_Calls_VOICEMAIL_URI : String = "voicemail_uri"

///|
let m_call_log_calls__get_last_outgoing_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CallLog$Calls", b"getLastOutgoingCall", b"(Landroid/content/Context;)Ljava/lang/String;",
  true,
)

///|
/// Query the call log database for the last dialed number.
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#getLastOutgoingCall(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] CallLog_Calls::get_last_outgoing_call(
  context : T,
) -> String? {
  let value = m_call_log_calls__get_last_outgoing_call.invoke_static_string_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_call_log_calls__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CallLog$Calls", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Calls#Calls()>
pub fn CallLog_Calls::new() -> CallLog_Calls {
  let made = m_call_log_calls__new.invoke_new_0()
  match made {
    Some(obj) => CallLog_Calls::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CallLog_Calls::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CallLog_Calls::cast(
  obj : T,
) -> CallLog_Calls? {
  @JniRuntime.cast(obj.as_jobject())
}
