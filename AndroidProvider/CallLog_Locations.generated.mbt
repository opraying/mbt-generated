///|
/// Table that contains information on location data sent via call composer.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Locations>
/// java: android.provider.CallLog$Locations
pub struct CallLog_Locations(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CallLog_Locations with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CallLog_Locations with fn from_jobject(obj) {
  CallLog_Locations(obj)
}

///|
pub impl @JniRuntime.JavaObject for CallLog_Locations with fn static_class_name() {
  Some(b"android/provider/CallLog$Locations")
}

///|
pub impl Eq for CallLog_Locations with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CallLog_Locations with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CallLog_Locations with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CallLog_Locations with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CallLog_Locations with Eq::{equal, not_equal}

///|
pub extend CallLog_Locations with Hash::{hash_combine, hash}

///|
pub extend CallLog_Locations with Show::{output, to_string}

///|
pub impl @debug.Debug for CallLog_Locations with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CallLog_Locations",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CallLog_Locations with @debug.Debug::{to_repr}

///|
pub(open) trait IsCallLog_Locations {
  fn as_call_log_locations(Self) -> CallLog_Locations
}

///|
pub impl IsCallLog_Locations for CallLog_Locations with fn as_call_log_locations(
  self,
) {
  self
}

///|
pub extend CallLog_Locations with IsCallLog_Locations::{as_call_log_locations}

///|
pub impl IsBaseColumns for CallLog_Locations with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CallLog_Locations with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for CallLog_Locations with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CallLog_Locations with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Locations#AUTHORITY>
pub const CallLog_Locations_AUTHORITY : String = "call_composer_locations"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Locations#CONTENT_ITEM_TYPE>
pub const CallLog_Locations_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/call_composer_location"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Locations#CONTENT_TYPE>
pub const CallLog_Locations_CONTENT_TYPE : String = "vnd.android.cursor.dir/call_composer_location"

///|
let f_call_log_locations__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CallLog$Locations", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Locations#CONTENT_URI>
pub fn CallLog_Locations::get_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_call_log_locations__content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CallLog_Locations::content_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Locations#LATITUDE>
pub const CallLog_Locations_LATITUDE : String = "latitude"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog.Locations#LONGITUDE>
pub const CallLog_Locations_LONGITUDE : String = "longitude"

///|
pub fn[T : @JniRuntime.JavaObject] CallLog_Locations::cast(
  obj : T,
) -> CallLog_Locations? {
  @JniRuntime.cast(obj.as_jobject())
}
