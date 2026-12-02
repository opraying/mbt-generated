/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms>
/// java: android.provider.Telephony$MmsSms
pub struct Telephony_MmsSms(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Telephony_MmsSms with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Telephony_MmsSms with from_jobject(obj) {
  Telephony_MmsSms(obj)
}

pub impl @JniRuntime.JavaObject for Telephony_MmsSms with static_class_name() {
  Some(b"android/provider/Telephony$MmsSms")
}

pub impl Eq for Telephony_MmsSms with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Telephony_MmsSms with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Telephony_MmsSms with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Telephony_MmsSms with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Telephony_MmsSms with Eq::{equal, not_equal}

pub extend Telephony_MmsSms with Hash::{hash_combine, hash}

pub extend Telephony_MmsSms with Show::{output, to_string}

pub impl @debug.Debug for Telephony_MmsSms with to_repr(self) {
  @debug.Repr::opaque_("Telephony_MmsSms", @debug.Repr::literal(self.0.to_string()))
}

pub extend Telephony_MmsSms with @debug.Debug::{to_repr}

pub(open) trait IsTelephony_MmsSms {
  as_telephony_mms_sms(Self) -> Telephony_MmsSms
}

pub impl IsTelephony_MmsSms for Telephony_MmsSms with as_telephony_mms_sms(self) {
  self
}

pub extend Telephony_MmsSms with IsTelephony_MmsSms::{as_telephony_mms_sms}

pub impl IsBaseColumns for Telephony_MmsSms with as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

pub extend Telephony_MmsSms with IsBaseColumns::{as_base_columns}

pub impl @JavaLang.IsObject for Telephony_MmsSms with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Telephony_MmsSms with @JavaLang.IsObject::{as_object}

let f_telephony_mms_sms__content_conversations_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/provider/Telephony$MmsSms", b"CONTENT_CONVERSATIONS_URI", b"Landroid/net/Uri;", true)
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#CONTENT_CONVERSATIONS_URI>
pub fn Telephony_MmsSms::get_content_conversations_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sms__content_conversations_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

let f_telephony_mms_sms__content_draft_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/provider/Telephony$MmsSms", b"CONTENT_DRAFT_URI", b"Landroid/net/Uri;", true)
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#CONTENT_DRAFT_URI>
pub fn Telephony_MmsSms::get_content_draft_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sms__content_draft_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

let f_telephony_mms_sms__content_filter_byphone_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/provider/Telephony$MmsSms", b"CONTENT_FILTER_BYPHONE_URI", b"Landroid/net/Uri;", true)
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#CONTENT_FILTER_BYPHONE_URI>
pub fn Telephony_MmsSms::get_content_filter_byphone_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sms__content_filter_byphone_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

let f_telephony_mms_sms__content_locked_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/provider/Telephony$MmsSms", b"CONTENT_LOCKED_URI", b"Landroid/net/Uri;", true)
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#CONTENT_LOCKED_URI>
pub fn Telephony_MmsSms::get_content_locked_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sms__content_locked_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

let f_telephony_mms_sms__content_undelivered_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/provider/Telephony$MmsSms", b"CONTENT_UNDELIVERED_URI", b"Landroid/net/Uri;", true)
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#CONTENT_UNDELIVERED_URI>
pub fn Telephony_MmsSms::get_content_undelivered_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sms__content_undelivered_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

let f_telephony_mms_sms__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/provider/Telephony$MmsSms", b"CONTENT_URI", b"Landroid/net/Uri;", true)
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#CONTENT_URI>
pub fn Telephony_MmsSms::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sms__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#ERR_TYPE_GENERIC>
pub const Telephony_MmsSms_ERR_TYPE_GENERIC : Int = 1

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#ERR_TYPE_GENERIC_PERMANENT>
pub const Telephony_MmsSms_ERR_TYPE_GENERIC_PERMANENT : Int = 10

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#ERR_TYPE_MMS_PROTO_PERMANENT>
pub const Telephony_MmsSms_ERR_TYPE_MMS_PROTO_PERMANENT : Int = 12

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#ERR_TYPE_MMS_PROTO_TRANSIENT>
pub const Telephony_MmsSms_ERR_TYPE_MMS_PROTO_TRANSIENT : Int = 3

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#ERR_TYPE_SMS_PROTO_PERMANENT>
pub const Telephony_MmsSms_ERR_TYPE_SMS_PROTO_PERMANENT : Int = 11

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#ERR_TYPE_SMS_PROTO_TRANSIENT>
pub const Telephony_MmsSms_ERR_TYPE_SMS_PROTO_TRANSIENT : Int = 2

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#ERR_TYPE_TRANSPORT_FAILURE>
pub const Telephony_MmsSms_ERR_TYPE_TRANSPORT_FAILURE : Int = 4

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#MMS_PROTO>
pub const Telephony_MmsSms_MMS_PROTO : Int = 1

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#NO_ERROR>
pub const Telephony_MmsSms_NO_ERROR : Int = 0

let f_telephony_mms_sms__search_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/provider/Telephony$MmsSms", b"SEARCH_URI", b"Landroid/net/Uri;", true)
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#SEARCH_URI>
pub fn Telephony_MmsSms::get_search_uri() -> @AndroidNet.Uri? {
  match f_telephony_mms_sms__search_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#SMS_PROTO>
pub const Telephony_MmsSms_SMS_PROTO : Int = 0

/// Docs: <https://developer.android.com/reference/android/provider/Telephony.MmsSms#TYPE_DISCRIMINATOR_COLUMN>
pub const Telephony_MmsSms_TYPE_DISCRIMINATOR_COLUMN : String = "transport_type"

pub fn[T : @JniRuntime.JavaObject] Telephony_MmsSms::cast(obj : T) -> Telephony_MmsSms? {
  @JniRuntime.cast(obj.as_jobject())
}

