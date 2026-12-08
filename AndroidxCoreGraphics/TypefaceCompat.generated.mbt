///|
/// Helper for accessing features in `Typeface`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat>
/// java: androidx.core.graphics.TypefaceCompat
pub struct TypefaceCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypefaceCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompat with fn from_jobject(obj) {
  TypefaceCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompat with fn static_class_name() {
  Some(b"androidx/core/graphics/TypefaceCompat")
}

///|
pub impl Eq for TypefaceCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypefaceCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypefaceCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypefaceCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypefaceCompat with Eq::{equal, not_equal}

///|
pub extend TypefaceCompat with Hash::{hash_combine, hash}

///|
pub extend TypefaceCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for TypefaceCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypefaceCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypefaceCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypefaceCompat {
  fn as_typeface_compat(Self) -> TypefaceCompat
}

///|
pub impl IsTypefaceCompat for TypefaceCompat with fn as_typeface_compat(self) {
  self
}

///|
pub extend TypefaceCompat with IsTypefaceCompat::{as_typeface_compat}

///|
pub impl @JavaLang.IsObject for TypefaceCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypefaceCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#DOWNLOADABLE_FALLBACK_DEBUG>
pub const TypefaceCompat_DOWNLOADABLE_FALLBACK_DEBUG : Bool = false

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#DOWNLOADABLE_FONT_TRACING>
pub const TypefaceCompat_DOWNLOADABLE_FONT_TRACING : Bool = true

///|
let m_typeface_compat__clear_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"clearCache", b"()V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#clearCache()>
pub fn TypefaceCompat::clear_cache() -> Unit {
  m_typeface_compat__clear_cache.invoke_static_void_0()
}

///|
let m_typeface_compat__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"create", b"(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;",
  true,
)

///|
/// Retrieves the best matching typeface given the family, style and context.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#create(android.content.Context,%20android.graphics.Typeface,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidGraphics.IsTypeface] TypefaceCompat::create(
  context : T0,
  family : T1?,
  style : Int32,
) -> @AndroidGraphics.Typeface {
  let args = m_typeface_compat__create.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match family {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, style)
  let value = m_typeface_compat__create.invoke_static_obj(args)
  m_typeface_compat__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Typeface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Typeface::from_jobject(obj)
  }
}

///|
let m_typeface_compat__create_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"create", b"(Landroid/content/Context;Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;",
  true,
)

///|
/// Creates a typeface object that best matches the specified existing typeface and the specified weight and italic style
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#create(android.content.Context,%20android.graphics.Typeface,%20int,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidGraphics.IsTypeface] TypefaceCompat::create_bool(
  context : T0,
  family : T1?,
  weight : Int32,
  italic : Bool,
) -> @AndroidGraphics.Typeface {
  let args = m_typeface_compat__create_bool.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match family {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, weight)
  args.set_bool(3, italic)
  let value = m_typeface_compat__create_bool.invoke_static_obj(args)
  m_typeface_compat__create_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Typeface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Typeface::from_jobject(obj)
  }
}

///|
let m_typeface_compat__create_from_font_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"createFromFontInfo", b"(Landroid/content/Context;Landroid/os/CancellationSignal;[Landroidx/core/provider/FontsContractCompat$FontInfo;I)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create a Typeface from a given FontInfo list and a map that matches them to ByteBuffers.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#createFromFontInfo(android.content.Context,%20android.os.CancellationSignal,%20androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsCancellationSignal] TypefaceCompat::create_from_font_info(
  context : T0,
  cancellation_signal : T1?,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__create_from_font_info.borrow_args(4)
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
  let value = m_typeface_compat__create_from_font_info.invoke_static_obj(args)
  m_typeface_compat__create_from_font_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__create_from_font_info_with_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"createFromFontInfoWithFallback", b"(Landroid/content/Context;Landroid/os/CancellationSignal;Ljava/util/List;I)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create a Typeface from a given list of FontInfo lists.
/// signature: (Landroid/content/Context;Landroid/os/CancellationSignal;Ljava/util/List<[Landroidx/core/provider/FontsContractCompat$FontInfo;>;I)Landroid/graphics/Typeface;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#createFromFontInfoWithFallback(android.content.Context,%20android.os.CancellationSignal,%20java.util.List,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtil.IsList,
] TypefaceCompat::create_from_font_info_with_fallback(
  context : T0,
  cancellation_signal : T1?,
  fonts : T2,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__create_from_font_info_with_fallback.borrow_args(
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
  let value = m_typeface_compat__create_from_font_info_with_fallback.invoke_static_obj(
    args,
  )
  m_typeface_compat__create_from_font_info_with_fallback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__create_from_resources_family_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"createFromResourcesFamilyXml", b"(Landroid/content/Context;Landroidx/core/content/res/FontResourcesParserCompat$FamilyResourceEntry;Landroid/content/res/Resources;IILandroidx/core/content/res/ResourcesCompat$FontCallback;Landroid/os/Handler;Z)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create Typeface from XML resource which root node is font-family.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#createFromResourcesFamilyXml(android.content.Context,%20androidx.core.content.res.FontResourcesParserCompat.FamilyResourceEntry,%20android.content.res.Resources,%20int,%20int,%20androidx.core.content.res.ResourcesCompat.FontCallback,%20android.os.Handler,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidxCoreContentRes.IsFontResourcesParserCompat_FamilyResourceEntry,
  T2 : @AndroidContentRes.IsResources,
  T5 : @AndroidxCoreContentRes.IsResourcesCompat_FontCallback,
  T6 : @AndroidOs.IsHandler,
] TypefaceCompat::create_from_resources_family_xml(
  context : T0,
  entry : T1,
  resources : T2,
  id : Int32,
  style : Int32,
  font_callback : T5?,
  handler : T6?,
  is_request_from_layout_inflator : Bool,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__create_from_resources_family_xml.borrow_args(8)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = entry
    .as_font_resources_parser_compat_family_resource_entry()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = resources.as_resources().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, id)
  args.set_i32(4, style)
  let held5 = match font_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_compat_font_callback().as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(6, held6)
  args.set_bool(7, is_request_from_layout_inflator)
  let value = m_typeface_compat__create_from_resources_family_xml.invoke_static_obj(
    args,
  )
  m_typeface_compat__create_from_resources_family_xml.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__create_from_resources_family_xml_string_int_int_font_callback_handler_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"createFromResourcesFamilyXml", b"(Landroid/content/Context;Landroidx/core/content/res/FontResourcesParserCompat$FamilyResourceEntry;Landroid/content/res/Resources;ILjava/lang/String;IILandroidx/core/content/res/ResourcesCompat$FontCallback;Landroid/os/Handler;Z)Landroid/graphics/Typeface;",
  true,
)

///|
/// Create Typeface from XML resource which root node is font-family.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#createFromResourcesFamilyXml(android.content.Context,%20androidx.core.content.res.FontResourcesParserCompat.FamilyResourceEntry,%20android.content.res.Resources,%20int,%20java.lang.String,%20int,%20int,%20androidx.core.content.res.ResourcesCompat.FontCallback,%20android.os.Handler,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidxCoreContentRes.IsFontResourcesParserCompat_FamilyResourceEntry,
  T2 : @AndroidContentRes.IsResources,
  T7 : @AndroidxCoreContentRes.IsResourcesCompat_FontCallback,
  T8 : @AndroidOs.IsHandler,
] TypefaceCompat::create_from_resources_family_xml_string_int_int_font_callback_handler_bool(
  context : T0,
  entry : T1,
  resources : T2,
  id : Int32,
  path : String?,
  cookie : Int32,
  style : Int32,
  font_callback : T7?,
  handler : T8?,
  is_request_from_layout_inflator : Bool,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__create_from_resources_family_xml_string_int_int_font_callback_handler_bool.borrow_args(
    10,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = entry
    .as_font_resources_parser_compat_family_resource_entry()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = resources.as_resources().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, id)
  args.set_string_opt(4, path)
  args.set_i32(5, cookie)
  args.set_i32(6, style)
  let held7 = match font_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_compat_font_callback().as_jobject()
  }
  args.set_obj(7, held7)
  let held8 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(8, held8)
  args.set_bool(9, is_request_from_layout_inflator)
  let value = m_typeface_compat__create_from_resources_family_xml_string_int_int_font_callback_handler_bool.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_typeface_compat__create_from_resources_family_xml_string_int_int_font_callback_handler_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__create_from_resources_font_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"createFromResourcesFontFile", b"(Landroid/content/Context;Landroid/content/res/Resources;ILjava/lang/String;I)Landroid/graphics/Typeface;",
  true,
)

///|
/// Used by Resources to load a font resource of type font file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#createFromResourcesFontFile(android.content.Context,%20android.content.res.Resources,%20int,%20java.lang.String,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentRes.IsResources] TypefaceCompat::create_from_resources_font_file(
  context : T0,
  resources : T1,
  id : Int32,
  path : String,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__create_from_resources_font_file.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, id)
  args.set_string(3, path)
  args.set_i32(4, style)
  let value = m_typeface_compat__create_from_resources_font_file.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_typeface_compat__create_from_resources_font_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__create_from_resources_font_file_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"createFromResourcesFontFile", b"(Landroid/content/Context;Landroid/content/res/Resources;ILjava/lang/String;II)Landroid/graphics/Typeface;",
  true,
)

///|
/// Used by Resources to load a font resource of type font file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#createFromResourcesFontFile(android.content.Context,%20android.content.res.Resources,%20int,%20java.lang.String,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentRes.IsResources] TypefaceCompat::create_from_resources_font_file_int(
  context : T0,
  resources : T1,
  id : Int32,
  path : String,
  cookie : Int32,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__create_from_resources_font_file_int.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, id)
  args.set_string(3, path)
  args.set_i32(4, cookie)
  args.set_i32(5, style)
  let value = m_typeface_compat__create_from_resources_font_file_int.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_typeface_compat__create_from_resources_font_file_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__find_from_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"findFromCache", b"(Landroid/content/res/Resources;II)Landroid/graphics/Typeface;",
  true,
)

///|
/// Find from internal cache.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#findFromCache(android.content.res.Resources,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsResources] TypefaceCompat::find_from_cache(
  resources : T,
  id : Int32,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__find_from_cache.borrow_args(3)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  args.set_i32(2, style)
  let value = m_typeface_compat__find_from_cache.invoke_static_obj(args)
  m_typeface_compat__find_from_cache.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__find_from_cache_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"findFromCache", b"(Landroid/content/res/Resources;ILjava/lang/String;II)Landroid/graphics/Typeface;",
  true,
)

///|
/// Find from internal cache.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#findFromCache(android.content.res.Resources,%20int,%20java.lang.String,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsResources] TypefaceCompat::find_from_cache_string_int_int(
  resources : T,
  id : Int32,
  path : String?,
  cookie : Int32,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__find_from_cache_string_int_int.borrow_args(5)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  args.set_string_opt(2, path)
  args.set_i32(3, cookie)
  args.set_i32(4, style)
  let value = m_typeface_compat__find_from_cache_string_int_int.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_typeface_compat__find_from_cache_string_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__get_system_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"getSystemFontFamily", b"(Ljava/lang/String;)Landroid/graphics/Typeface;",
  true,
)

///|
/// Returns Typeface if the system has the font family with the name [familyName].
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#getSystemFontFamily(java.lang.String)>
pub fn TypefaceCompat::get_system_font_family(
  family_name : String?,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat__get_system_font_family.borrow_args(1)
  args.set_string_opt(0, family_name)
  let value = m_typeface_compat__get_system_font_family.invoke_static_obj(args)
  args.drop_locals()
  m_typeface_compat__get_system_font_family.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat__guess_primary_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat", b"guessPrimaryFont", b"(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;",
  true,
)

///|
/// This function guesses the primary font for the given typeface.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat#guessPrimaryFont(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] TypefaceCompat::guess_primary_font(
  typeface : T?,
) -> @AndroidGraphicsFonts.Font? {
  let held0 = match typeface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  let value = m_typeface_compat__guess_primary_font.invoke_static_obj_obj(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsFonts.Font::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypefaceCompat::cast(
  obj : T,
) -> TypefaceCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
