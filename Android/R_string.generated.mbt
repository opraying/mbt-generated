///|
/// Docs: <https://developer.android.com/reference/android/R.string>
/// java: android.R$string
pub struct R_string(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_string with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_string with fn from_jobject(obj) {
  R_string(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_string with fn static_class_name() {
  Some(b"android/R$string")
}

///|
pub impl Eq for R_string with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_string with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_string with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_string with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_string with Eq::{equal, not_equal}

///|
pub extend R_string with Hash::{hash_combine, hash}

///|
pub extend R_string with Show::{output, to_string}

///|
pub impl @debug.Debug for R_string with fn to_repr(self) {
  @debug.Repr::opaque_("R_string", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_string with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_string {
  fn as_r_string(Self) -> R_string
}

///|
pub impl IsR_string for R_string with fn as_r_string(self) {
  self
}

///|
pub extend R_string with IsR_string::{as_r_string}

///|
pub impl @JavaLang.IsObject for R_string with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_string with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.string#VideoView_error_button>
pub const R_string_VideoView_error_button : Int32 = 17039376

///|
/// Docs: <https://developer.android.com/reference/android/R.string#VideoView_error_text_invalid_progressive_playback>
pub const R_string_VideoView_error_text_invalid_progressive_playback : Int32 = 17039381

///|
/// Docs: <https://developer.android.com/reference/android/R.string#VideoView_error_text_unknown>
pub const R_string_VideoView_error_text_unknown : Int32 = 17039377

///|
/// Docs: <https://developer.android.com/reference/android/R.string#VideoView_error_title>
pub const R_string_VideoView_error_title : Int32 = 17039378

///|
/// Docs: <https://developer.android.com/reference/android/R.string#autofill>
pub const R_string_autofill : Int32 = 17039386

///|
/// Docs: <https://developer.android.com/reference/android/R.string#cancel>
pub const R_string_cancel : Int32 = 17039360

///|
/// Docs: <https://developer.android.com/reference/android/R.string#copy>
pub const R_string_copy : Int32 = 17039361

///|
/// Docs: <https://developer.android.com/reference/android/R.string#copyUrl>
pub const R_string_copyUrl : Int32 = 17039362

///|
/// Docs: <https://developer.android.com/reference/android/R.string#cut>
pub const R_string_cut : Int32 = 17039363

///|
/// Docs: <https://developer.android.com/reference/android/R.string#defaultMsisdnAlphaTag>
pub const R_string_defaultMsisdnAlphaTag : Int32 = 17039365

///|
/// Docs: <https://developer.android.com/reference/android/R.string#defaultVoiceMailAlphaTag>
pub const R_string_defaultVoiceMailAlphaTag : Int32 = 17039364

///|
/// Docs: <https://developer.android.com/reference/android/R.string#dialog_alert_title>
pub const R_string_dialog_alert_title : Int32 = 17039380

///|
/// Docs: <https://developer.android.com/reference/android/R.string#emptyPhoneNumber>
pub const R_string_emptyPhoneNumber : Int32 = 17039366

///|
/// Docs: <https://developer.android.com/reference/android/R.string#fingerprint_icon_content_description>
pub const R_string_fingerprint_icon_content_description : Int32 = 17039384

///|
/// Docs: <https://developer.android.com/reference/android/R.string#httpErrorBadUrl>
pub const R_string_httpErrorBadUrl : Int32 = 17039367

///|
/// Docs: <https://developer.android.com/reference/android/R.string#httpErrorUnsupportedScheme>
pub const R_string_httpErrorUnsupportedScheme : Int32 = 17039368

///|
/// Docs: <https://developer.android.com/reference/android/R.string#no>
pub const R_string_no : Int32 = 17039369

///|
/// Docs: <https://developer.android.com/reference/android/R.string#ok>
pub const R_string_ok : Int32 = 17039370

///|
/// Docs: <https://developer.android.com/reference/android/R.string#paste>
pub const R_string_paste : Int32 = 17039371

///|
/// Docs: <https://developer.android.com/reference/android/R.string#paste_as_plain_text>
pub const R_string_paste_as_plain_text : Int32 = 17039385

///|
/// Docs: <https://developer.android.com/reference/android/R.string#search_go>
pub const R_string_search_go : Int32 = 17039372

///|
/// Docs: <https://developer.android.com/reference/android/R.string#selectAll>
pub const R_string_selectAll : Int32 = 17039373

///|
/// Docs: <https://developer.android.com/reference/android/R.string#selectTextMode>
pub const R_string_selectTextMode : Int32 = 17039382

///|
/// Docs: <https://developer.android.com/reference/android/R.string#status_bar_notification_info_overflow>
pub const R_string_status_bar_notification_info_overflow : Int32 = 17039383

///|
/// Docs: <https://developer.android.com/reference/android/R.string#unknownName>
pub const R_string_unknownName : Int32 = 17039374

///|
/// Docs: <https://developer.android.com/reference/android/R.string#untitled>
pub const R_string_untitled : Int32 = 17039375

///|
/// Docs: <https://developer.android.com/reference/android/R.string#yes>
pub const R_string_yes : Int32 = 17039379

///|
let m_r_string__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$string", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.string#string()>
pub fn R_string::new() -> R_string {
  let made = m_r_string__new.invoke_new_0()
  match made {
    Some(obj) => R_string::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_string::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_string::cast(obj : T) -> R_string? {
  @JniRuntime.cast(obj.as_jobject())
}
