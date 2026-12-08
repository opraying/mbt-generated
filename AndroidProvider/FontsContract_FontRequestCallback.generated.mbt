///|
/// Interface used to receive asynchronously fetched typefaces.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback>
/// java: android.provider.FontsContract$FontRequestCallback
pub struct FontsContract_FontRequestCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontRequestCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontRequestCallback with fn from_jobject(
  obj,
) {
  FontsContract_FontRequestCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontRequestCallback with fn static_class_name() {
  Some(b"android/provider/FontsContract$FontRequestCallback")
}

///|
pub impl Eq for FontsContract_FontRequestCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontsContract_FontRequestCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontsContract_FontRequestCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontsContract_FontRequestCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontsContract_FontRequestCallback with Eq::{equal, not_equal}

///|
pub extend FontsContract_FontRequestCallback with Hash::{hash_combine, hash}

///|
pub extend FontsContract_FontRequestCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for FontsContract_FontRequestCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FontsContract_FontRequestCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontsContract_FontRequestCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontsContract_FontRequestCallback {
  fn as_fonts_contract_font_request_callback(Self) -> FontsContract_FontRequestCallback
}

///|
pub impl IsFontsContract_FontRequestCallback for FontsContract_FontRequestCallback with fn as_fonts_contract_font_request_callback(
  self,
) {
  self
}

///|
pub extend FontsContract_FontRequestCallback with IsFontsContract_FontRequestCallback::{
  as_fonts_contract_font_request_callback,
}

///|
pub impl @JavaLang.IsObject for FontsContract_FontRequestCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontsContract_FontRequestCallback with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#FAIL_REASON_FONT_LOAD_ERROR>
pub const FontsContract_FontRequestCallback_FAIL_REASON_FONT_LOAD_ERROR : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#FAIL_REASON_FONT_NOT_FOUND>
pub const FontsContract_FontRequestCallback_FAIL_REASON_FONT_NOT_FOUND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#FAIL_REASON_FONT_UNAVAILABLE>
pub const FontsContract_FontRequestCallback_FAIL_REASON_FONT_UNAVAILABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#FAIL_REASON_MALFORMED_QUERY>
pub const FontsContract_FontRequestCallback_FAIL_REASON_MALFORMED_QUERY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#FAIL_REASON_PROVIDER_NOT_FOUND>
pub const FontsContract_FontRequestCallback_FAIL_REASON_PROVIDER_NOT_FOUND : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#FAIL_REASON_WRONG_CERTIFICATES>
pub const FontsContract_FontRequestCallback_FAIL_REASON_WRONG_CERTIFICATES : Int32 = -2

///|
let m_fonts_contract_font_request_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontRequestCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#FontRequestCallback()>
pub fn FontsContract_FontRequestCallback::new() -> FontsContract_FontRequestCallback {
  let made = m_fonts_contract_font_request_callback__new.invoke_new_0()
  match made {
    Some(obj) => FontsContract_FontRequestCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FontsContract_FontRequestCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fonts_contract_font_request_callback__on_typeface_request_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontRequestCallback", b"onTypefaceRequestFailed",
  b"(I)V", false,
)

///|
/// Called when a Typeface request done via `#requestFonts`} fails.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#onTypefaceRequestFailed(int)>
pub fn FontsContract_FontRequestCallback::on_typeface_request_failed(
  self : FontsContract_FontRequestCallback,
  reason : Int32,
) -> Unit {
  m_fonts_contract_font_request_callback__on_typeface_request_failed.invoke_void_i32(
    self.0,
    reason,
  )
}

///|
let m_fonts_contract_font_request_callback__on_typeface_retrieved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontRequestCallback", b"onTypefaceRetrieved",
  b"(Landroid/graphics/Typeface;)V", false,
)

///|
/// Called then a Typeface request done via `#requestFonts` is complete.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontRequestCallback#onTypefaceRetrieved(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] FontsContract_FontRequestCallback::on_typeface_retrieved(
  self : FontsContract_FontRequestCallback,
  typeface : T,
) -> Unit {
  m_fonts_contract_font_request_callback__on_typeface_retrieved.invoke_void_obj(
    self.0,
    typeface.as_typeface().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FontsContract_FontRequestCallback::cast(
  obj : T,
) -> FontsContract_FontRequestCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
