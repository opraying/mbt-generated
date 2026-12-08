///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl>
/// java: androidx.core.graphics.TypefaceCompatApi29Impl
pub struct TypefaceCompatApi29Impl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi29Impl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi29Impl with fn from_jobject(
  obj,
) {
  TypefaceCompatApi29Impl(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi29Impl with fn static_class_name() {
  Some(b"androidx/core/graphics/TypefaceCompatApi29Impl")
}

///|
pub impl Eq for TypefaceCompatApi29Impl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypefaceCompatApi29Impl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypefaceCompatApi29Impl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypefaceCompatApi29Impl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypefaceCompatApi29Impl with Eq::{equal, not_equal}

///|
pub extend TypefaceCompatApi29Impl with Hash::{hash_combine, hash}

///|
pub extend TypefaceCompatApi29Impl with Show::{output, to_string}

///|
pub impl @debug.Debug for TypefaceCompatApi29Impl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypefaceCompatApi29Impl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypefaceCompatApi29Impl with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypefaceCompatApi29Impl {
  fn as_typeface_compat_api29impl(Self) -> TypefaceCompatApi29Impl
}

///|
pub impl IsTypefaceCompatApi29Impl for TypefaceCompatApi29Impl with fn as_typeface_compat_api29impl(
  self,
) {
  self
}

///|
pub extend TypefaceCompatApi29Impl with IsTypefaceCompatApi29Impl::{
  as_typeface_compat_api29impl,
}

///|
pub impl @JavaLang.IsObject for TypefaceCompatApi29Impl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypefaceCompatApi29Impl with @JavaLang.IsObject::{as_object}

///|
let m_typeface_compat_api29impl__create_from_font_family_files_resource_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"createFromFontFamilyFilesResourceEntry",
  b"(Landroid/content/Context;Landroidx/core/content/res/FontResourcesParserCompat$FontFamilyFilesResourceEntry;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromFontFamilyFilesResourceEntry(android.content.Context,%20androidx.core.content.res.FontResourcesParserCompat.FontFamilyFilesResourceEntry,%20android.content.res.Resources,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidxCoreContentRes.IsFontResourcesParserCompat_FontFamilyFilesResourceEntry,
  T2 : @AndroidContentRes.IsResources,
] TypefaceCompatApi29Impl::create_from_font_family_files_resource_entry(
  self : TypefaceCompatApi29Impl,
  context : T0,
  family_entry : T1,
  resources : T2,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat_api29impl__create_from_font_family_files_resource_entry.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = family_entry
    .as_font_resources_parser_compat_font_family_files_resource_entry()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = resources.as_resources().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, style)
  let value = m_typeface_compat_api29impl__create_from_font_family_files_resource_entry.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api29impl__create_from_font_family_files_resource_entry.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api29impl__create_from_font_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"createFromFontInfo", b"(Landroid/content/Context;Landroid/os/CancellationSignal;[Landroidx/core/provider/FontsContractCompat$FontInfo;I)Landroid/graphics/Typeface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromFontInfo(android.content.Context,%20android.os.CancellationSignal,%20androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsCancellationSignal] TypefaceCompatApi29Impl::create_from_font_info(
  self : TypefaceCompatApi29Impl,
  context : T0,
  cancellation_signal : T1?,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat_api29impl__create_from_font_info.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = fonts.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, style)
  let value = m_typeface_compat_api29impl__create_from_font_info.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api29impl__create_from_font_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api29impl__create_from_font_info_with_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"createFromFontInfoWithFallback",
  b"(Landroid/content/Context;Landroid/os/CancellationSignal;Ljava/util/List;I)Landroid/graphics/Typeface;",
  false,
)

///|
/// signature: (Landroid/content/Context;Landroid/os/CancellationSignal;Ljava/util/List<[Landroidx/core/provider/FontsContractCompat$FontInfo;>;I)Landroid/graphics/Typeface;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromFontInfoWithFallback(android.content.Context,%20android.os.CancellationSignal,%20java.util.List,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtil.IsList,
] TypefaceCompatApi29Impl::create_from_font_info_with_fallback(
  self : TypefaceCompatApi29Impl,
  context : T0,
  cancellation_signal : T1?,
  fonts : T2,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat_api29impl__create_from_font_info_with_fallback.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = fonts.as_list().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, style)
  let value = m_typeface_compat_api29impl__create_from_font_info_with_fallback.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api29impl__create_from_font_info_with_fallback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api29impl__create_from_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"createFromInputStream", b"(Landroid/content/Context;Ljava/io/InputStream;)Landroid/graphics/Typeface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromInputStream(android.content.Context,%20java.io.InputStream)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaIo.IsInputStream] TypefaceCompatApi29Impl::create_from_input_stream(
  self : TypefaceCompatApi29Impl,
  context : T0,
  is_ : T1,
) -> @AndroidGraphics.Typeface? {
  let value = m_typeface_compat_api29impl__create_from_input_stream.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    is_.as_input_stream().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api29impl__create_from_resources_font_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"createFromResourcesFontFile",
  b"(Landroid/content/Context;Landroid/content/res/Resources;ILjava/lang/String;I)Landroid/graphics/Typeface;",
  false,
)

///|
/// Used by Resources to load a font resource of type font file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#createFromResourcesFontFile(android.content.Context,%20android.content.res.Resources,%20int,%20java.lang.String,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentRes.IsResources] TypefaceCompatApi29Impl::create_from_resources_font_file(
  self : TypefaceCompatApi29Impl,
  context : T0,
  resources : T1,
  id : Int32,
  path : String,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat_api29impl__create_from_resources_font_file.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, id)
  args.set_string(3, path)
  args.set_i32(4, style)
  let value = m_typeface_compat_api29impl__create_from_resources_font_file.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_typeface_compat_api29impl__create_from_resources_font_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api29impl__find_best_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"findBestInfo", b"([Landroidx/core/provider/FontsContractCompat$FontInfo;I)Landroidx/core/provider/FontsContractCompat$FontInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#findBestInfo(androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn TypefaceCompatApi29Impl::find_best_info(
  self : TypefaceCompatApi29Impl,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidxCoreProvider.FontsContractCompat_FontInfo? {
  let args = m_typeface_compat_api29impl__find_best_info.borrow_args(2)
  let held0 = fonts.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, style)
  let value = m_typeface_compat_api29impl__find_best_info.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api29impl__find_best_info.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxCoreProvider.FontsContractCompat_FontInfo::from_jobject(obj),
      )
  }
}

///|
let m_typeface_compat_api29impl__get_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"getFontFamily", b"(Landroid/os/CancellationSignal;[Landroidx/core/provider/FontsContractCompat$FontInfo;Landroid/content/ContentResolver;)Landroid/graphics/fonts/FontFamily;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#getFontFamily(android.os.CancellationSignal,%20androidx.core.provider.FontsContractCompat.FontInfo[],%20android.content.ContentResolver)>
pub fn[
  T0 : @AndroidOs.IsCancellationSignal,
  T2 : @AndroidContent.IsContentResolver,
] TypefaceCompatApi29Impl::get_font_family(
  self : TypefaceCompatApi29Impl,
  cancellation_signal : T0?,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  resolver : T2,
) -> @AndroidGraphicsFonts.FontFamily? {
  let args = m_typeface_compat_api29impl__get_font_family.borrow_args(3)
  let held0 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = fonts.as_jobject()
  args.set_obj(1, held1)
  let held2 = resolver.as_content_resolver().as_jobject()
  args.set_obj(2, held2)
  let value = m_typeface_compat_api29impl__get_font_family.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api29impl__get_font_family.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsFonts.FontFamily::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api29impl__get_font_from_system_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"getFontFromSystemFont", b"(Landroidx/core/provider/FontsContractCompat$FontInfo;)Landroid/graphics/fonts/Font;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#getFontFromSystemFont(androidx.core.provider.FontsContractCompat.FontInfo)>
pub fn[T : @AndroidxCoreProvider.IsFontsContractCompat_FontInfo] TypefaceCompatApi29Impl::get_font_from_system_font(
  self : TypefaceCompatApi29Impl,
  font : T,
) -> @AndroidGraphicsFonts.Font? {
  let value = m_typeface_compat_api29impl__get_font_from_system_font.invoke_obj_obj(
    self.0,
    font.as_fonts_contract_compat_font_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsFonts.Font::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api29impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi29Impl", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi29Impl#TypefaceCompatApi29Impl()>
pub fn TypefaceCompatApi29Impl::new() -> TypefaceCompatApi29Impl {
  let made = m_typeface_compat_api29impl__new.invoke_new_0()
  match made {
    Some(obj) => TypefaceCompatApi29Impl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypefaceCompatApi29Impl::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypefaceCompatApi29Impl::cast(
  obj : T,
) -> TypefaceCompatApi29Impl? {
  @JniRuntime.cast(obj.as_jobject())
}
