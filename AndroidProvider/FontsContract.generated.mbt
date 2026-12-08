///|
/// Utility class to deal with Font ContentProviders.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract>
/// java: android.provider.FontsContract
pub struct FontsContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontsContract with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontsContract with fn from_jobject(obj) {
  FontsContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontsContract with fn static_class_name() {
  Some(b"android/provider/FontsContract")
}

///|
pub impl Eq for FontsContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontsContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontsContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontsContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontsContract with Eq::{equal, not_equal}

///|
pub extend FontsContract with Hash::{hash_combine, hash}

///|
pub extend FontsContract with Show::{output, to_string}

///|
pub impl @debug.Debug for FontsContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FontsContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontsContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontsContract {
  fn as_fonts_contract(Self) -> FontsContract
}

///|
pub impl IsFontsContract for FontsContract with fn as_fonts_contract(self) {
  self
}

///|
pub extend FontsContract with IsFontsContract::{as_fonts_contract}

///|
pub impl @JavaLang.IsObject for FontsContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontsContract with @JavaLang.IsObject::{as_object}

///|
let m_fonts_contract__build_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract", b"buildTypeface", b"(Landroid/content/Context;Landroid/os/CancellationSignal;[Landroid/provider/FontsContract$FontInfo;)Landroid/graphics/Typeface;",
  true,
)

///|
/// Build a Typeface from an array of `FontInfo` Results that are marked as not ready will be skipped.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract#buildTypeface(android.content.Context,%20android.os.CancellationSignal,%20android.provider.FontsContract.FontInfo[])>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsCancellationSignal] FontsContract::build_typeface(
  context : T0,
  cancellation_signal : T1?,
  fonts : @JniRuntime.JObjectArray[FontsContract_FontInfo],
) -> @AndroidGraphics.Typeface? {
  let args = m_fonts_contract__build_typeface.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = fonts.as_jobject()
  args.set_obj(2, held2)
  let value = m_fonts_contract__build_typeface.invoke_static_obj(args)
  m_fonts_contract__build_typeface.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_fonts_contract__fetch_fonts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract", b"fetchFonts", b"(Landroid/content/Context;Landroid/os/CancellationSignal;Landroid/provider/FontRequest;)Landroid/provider/FontsContract$FontFamilyResult;",
  true,
)

///|
/// Fetch fonts given a font request.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract#fetchFonts(android.content.Context,%20android.os.CancellationSignal,%20android.provider.FontRequest)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : IsFontRequest,
] FontsContract::fetch_fonts(
  context : T0,
  cancellation_signal : T1?,
  request : T2,
) -> FontsContract_FontFamilyResult raise @JniRuntime.JniError {
  let args = m_fonts_contract__fetch_fonts.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = request.as_font_request().as_jobject()
  args.set_obj(2, held2)
  let value = m_fonts_contract__fetch_fonts.invoke_static_obj(args)
  m_fonts_contract__fetch_fonts.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      FontsContract_FontFamilyResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FontsContract_FontFamilyResult::from_jobject(obj)
  }
}

///|
let m_fonts_contract__request_fonts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract", b"requestFonts", b"(Landroid/content/Context;Landroid/provider/FontRequest;Landroid/os/Handler;Landroid/os/CancellationSignal;Landroid/provider/FontsContract$FontRequestCallback;)V",
  true,
)

///|
/// Create a typeface object given a font request.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract#requestFonts(android.content.Context,%20android.provider.FontRequest,%20android.os.Handler,%20android.os.CancellationSignal,%20android.provider.FontsContract.FontRequestCallback)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsFontRequest,
  T2 : @AndroidOs.IsHandler,
  T3 : @AndroidOs.IsCancellationSignal,
  T4 : IsFontsContract_FontRequestCallback,
] FontsContract::request_fonts(
  context : T0,
  request : T1,
  handler : T2,
  cancellation_signal : T3?,
  callback : T4,
) -> Unit {
  let args = m_fonts_contract__request_fonts.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_font_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = handler.as_handler().as_jobject()
  args.set_obj(2, held2)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = callback.as_fonts_contract_font_request_callback().as_jobject()
  args.set_obj(4, held4)
  m_fonts_contract__request_fonts.invoke_static_void(args)
  m_fonts_contract__request_fonts.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] FontsContract::cast(
  obj : T,
) -> FontsContract? {
  @JniRuntime.cast(obj.as_jobject())
}
