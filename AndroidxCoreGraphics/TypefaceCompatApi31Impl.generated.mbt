///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi31Impl>
/// java: androidx.core.graphics.TypefaceCompatApi31Impl
pub struct TypefaceCompatApi31Impl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi31Impl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi31Impl with fn from_jobject(
  obj,
) {
  TypefaceCompatApi31Impl(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi31Impl with fn static_class_name() {
  Some(b"androidx/core/graphics/TypefaceCompatApi31Impl")
}

///|
pub impl Eq for TypefaceCompatApi31Impl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypefaceCompatApi31Impl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypefaceCompatApi31Impl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypefaceCompatApi31Impl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypefaceCompatApi31Impl with Eq::{equal, not_equal}

///|
pub extend TypefaceCompatApi31Impl with Hash::{hash_combine, hash}

///|
pub extend TypefaceCompatApi31Impl with Show::{output, to_string}

///|
pub impl @debug.Debug for TypefaceCompatApi31Impl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypefaceCompatApi31Impl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypefaceCompatApi31Impl with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypefaceCompatApi31Impl {
  fn as_typeface_compat_api31impl(Self) -> TypefaceCompatApi31Impl
}

///|
pub impl IsTypefaceCompatApi31Impl for TypefaceCompatApi31Impl with fn as_typeface_compat_api31impl(
  self,
) {
  self
}

///|
pub extend TypefaceCompatApi31Impl with IsTypefaceCompatApi31Impl::{
  as_typeface_compat_api31impl,
}

///|
pub impl IsTypefaceCompatApi29Impl for TypefaceCompatApi31Impl with fn as_typeface_compat_api29impl(
  self,
) {
  TypefaceCompatApi29Impl::from_jobject(self.0)
}

///|
pub extend TypefaceCompatApi31Impl with IsTypefaceCompatApi29Impl::{
  as_typeface_compat_api29impl,
}

///|
pub impl @JavaLang.IsObject for TypefaceCompatApi31Impl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypefaceCompatApi31Impl with @JavaLang.IsObject::{as_object}

///|
let m_typeface_compat_api31impl__get_font_from_system_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi31Impl", b"getFontFromSystemFont", b"(Landroidx/core/provider/FontsContractCompat$FontInfo;)Landroid/graphics/fonts/Font;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi31Impl#getFontFromSystemFont(androidx.core.provider.FontsContractCompat.FontInfo)>
pub fn[T : @AndroidxCoreProvider.IsFontsContractCompat_FontInfo] TypefaceCompatApi31Impl::get_font_from_system_font(
  self : TypefaceCompatApi31Impl,
  font : T,
) -> @AndroidGraphicsFonts.Font? {
  let value = m_typeface_compat_api31impl__get_font_from_system_font.invoke_obj_obj(
    self.0,
    font.as_fonts_contract_compat_font_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsFonts.Font::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api31impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi31Impl", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi31Impl#TypefaceCompatApi31Impl()>
pub fn TypefaceCompatApi31Impl::new() -> TypefaceCompatApi31Impl {
  let made = m_typeface_compat_api31impl__new.invoke_new_0()
  match made {
    Some(obj) => TypefaceCompatApi31Impl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypefaceCompatApi31Impl::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypefaceCompatApi31Impl::cast(
  obj : T,
) -> TypefaceCompatApi31Impl? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#findBestInfo(androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn TypefaceCompatApi31Impl::find_best_info(
  self : TypefaceCompatApi31Impl,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidxCoreProvider.FontsContractCompat_FontInfo? {
  self.as_typeface_compat_api29impl().find_best_info(fonts, style)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromInputStream(android.content.Context,%20java.io.InputStream)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaIo.IsInputStream] TypefaceCompatApi31Impl::create_from_input_stream(
  self : TypefaceCompatApi31Impl,
  context : T0,
  is_ : T1,
) -> @AndroidGraphics.Typeface? {
  self.as_typeface_compat_api29impl().create_from_input_stream(context, is_)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromFontInfo(android.content.Context,%20android.os.CancellationSignal,%20androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsCancellationSignal] TypefaceCompatApi31Impl::create_from_font_info(
  self : TypefaceCompatApi31Impl,
  context : T0,
  cancellation_signal : T1?,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  self
  .as_typeface_compat_api29impl()
  .create_from_font_info(context, cancellation_signal, fonts, style)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#getFontFamily(android.os.CancellationSignal,%20androidx.core.provider.FontsContractCompat.FontInfo[],%20android.content.ContentResolver)>
pub fn[
  T0 : @AndroidOs.IsCancellationSignal,
  T2 : @AndroidContent.IsContentResolver,
] TypefaceCompatApi31Impl::get_font_family(
  self : TypefaceCompatApi31Impl,
  cancellation_signal : T0?,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  resolver : T2,
) -> @AndroidGraphicsFonts.FontFamily? {
  self
  .as_typeface_compat_api29impl()
  .get_font_family(cancellation_signal, fonts, resolver)
}

///|
/// signature: (Landroid/content/Context;Landroid/os/CancellationSignal;Ljava/util/List<[Landroidx/core/provider/FontsContractCompat$FontInfo;>;I)Landroid/graphics/Typeface;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromFontInfoWithFallback(android.content.Context,%20android.os.CancellationSignal,%20java.util.List,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtil.IsList,
] TypefaceCompatApi31Impl::create_from_font_info_with_fallback(
  self : TypefaceCompatApi31Impl,
  context : T0,
  cancellation_signal : T1?,
  fonts : T2,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  self
  .as_typeface_compat_api29impl()
  .create_from_font_info_with_fallback(
    context, cancellation_signal, fonts, style,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromFontFamilyFilesResourceEntry(android.content.Context,%20androidx.core.content.res.FontResourcesParserCompat.FontFamilyFilesResourceEntry,%20android.content.res.Resources,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidxCoreContentRes.IsFontResourcesParserCompat_FontFamilyFilesResourceEntry,
  T2 : @AndroidContentRes.IsResources,
] TypefaceCompatApi31Impl::create_from_font_family_files_resource_entry(
  self : TypefaceCompatApi31Impl,
  context : T0,
  family_entry : T1,
  resources : T2,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  self
  .as_typeface_compat_api29impl()
  .create_from_font_family_files_resource_entry(
    context, family_entry, resources, style,
  )
}

///|
/// Used by Resources to load a font resource of type font file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromResourcesFontFile(android.content.Context,%20android.content.res.Resources,%20int,%20java.lang.String,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentRes.IsResources] TypefaceCompatApi31Impl::create_from_resources_font_file(
  self : TypefaceCompatApi31Impl,
  context : T0,
  resources : T1,
  id : Int32,
  path : String,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  self
  .as_typeface_compat_api29impl()
  .create_from_resources_font_file(context, resources, id, path, style)
}
