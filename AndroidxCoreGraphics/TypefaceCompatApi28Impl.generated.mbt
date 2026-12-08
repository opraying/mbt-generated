///|
/// Implementation of the Typeface compat methods for API 28 and above.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi28Impl>
/// java: androidx.core.graphics.TypefaceCompatApi28Impl
pub struct TypefaceCompatApi28Impl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi28Impl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi28Impl with fn from_jobject(
  obj,
) {
  TypefaceCompatApi28Impl(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi28Impl with fn static_class_name() {
  Some(b"androidx/core/graphics/TypefaceCompatApi28Impl")
}

///|
pub impl Eq for TypefaceCompatApi28Impl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypefaceCompatApi28Impl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypefaceCompatApi28Impl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypefaceCompatApi28Impl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypefaceCompatApi28Impl with Eq::{equal, not_equal}

///|
pub extend TypefaceCompatApi28Impl with Hash::{hash_combine, hash}

///|
pub extend TypefaceCompatApi28Impl with Show::{output, to_string}

///|
pub impl @debug.Debug for TypefaceCompatApi28Impl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypefaceCompatApi28Impl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypefaceCompatApi28Impl with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypefaceCompatApi28Impl {
  fn as_typeface_compat_api28impl(Self) -> TypefaceCompatApi28Impl
}

///|
pub impl IsTypefaceCompatApi28Impl for TypefaceCompatApi28Impl with fn as_typeface_compat_api28impl(
  self,
) {
  self
}

///|
pub extend TypefaceCompatApi28Impl with IsTypefaceCompatApi28Impl::{
  as_typeface_compat_api28impl,
}

///|
pub impl IsTypefaceCompatApi26Impl for TypefaceCompatApi28Impl with fn as_typeface_compat_api26impl(
  self,
) {
  TypefaceCompatApi26Impl::from_jobject(self.0)
}

///|
pub extend TypefaceCompatApi28Impl with IsTypefaceCompatApi26Impl::{
  as_typeface_compat_api26impl,
}

///|
pub impl @JavaLang.IsObject for TypefaceCompatApi28Impl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypefaceCompatApi28Impl with @JavaLang.IsObject::{as_object}

///|
let m_typeface_compat_api28impl__create_from_families_with_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi28Impl", b"createFromFamiliesWithDefault",
  b"(Ljava/lang/Object;)Landroid/graphics/Typeface;", false,
)

///|
/// Call method Typeface#createFromFamiliesWithDefault( FontFamily[] families, String fallbackName, int weight, int italic)
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi28Impl#createFromFamiliesWithDefault(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TypefaceCompatApi28Impl::create_from_families_with_default(
  self : TypefaceCompatApi28Impl,
  family : T,
) -> @AndroidGraphics.Typeface? {
  let value = m_typeface_compat_api28impl__create_from_families_with_default.invoke_obj_obj(
    self.0,
    family.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api28impl__create_from_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi28Impl", b"createFromInputStream", b"(Landroid/content/Context;Ljava/io/InputStream;)Landroid/graphics/Typeface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi28Impl#createFromInputStream(android.content.Context,%20java.io.InputStream)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaIo.IsInputStream] TypefaceCompatApi28Impl::create_from_input_stream(
  self : TypefaceCompatApi28Impl,
  context : T0,
  is_ : T1,
) -> @AndroidGraphics.Typeface? {
  let value = m_typeface_compat_api28impl__create_from_input_stream.invoke_obj_obj_obj(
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
let m_typeface_compat_api28impl__find_best_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi28Impl", b"findBestInfo", b"([Landroidx/core/provider/FontsContractCompat$FontInfo;I)Landroidx/core/provider/FontsContractCompat$FontInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi28Impl#findBestInfo(androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn TypefaceCompatApi28Impl::find_best_info(
  self : TypefaceCompatApi28Impl,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidxCoreProvider.FontsContractCompat_FontInfo? {
  let args = m_typeface_compat_api28impl__find_best_info.borrow_args(2)
  let held0 = fonts.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, style)
  let value = m_typeface_compat_api28impl__find_best_info.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api28impl__find_best_info.release_args()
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
let m_typeface_compat_api28impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi28Impl", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi28Impl#TypefaceCompatApi28Impl()>
pub fn TypefaceCompatApi28Impl::new() -> TypefaceCompatApi28Impl {
  let made = m_typeface_compat_api28impl__new.invoke_new_0()
  match made {
    Some(obj) => TypefaceCompatApi28Impl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypefaceCompatApi28Impl::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typeface_compat_api28impl__obtain_create_from_families_with_default_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi28Impl", b"obtainCreateFromFamiliesWithDefaultMethod",
  b"(Ljava/lang/Class;)Ljava/lang/reflect/Method;", false,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi28Impl#obtainCreateFromFamiliesWithDefaultMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi28Impl::obtain_create_from_families_with_default_method(
  self : TypefaceCompatApi28Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  let value = m_typeface_compat_api28impl__obtain_create_from_families_with_default_method.invoke_obj_obj(
    self.0,
    font_family.as_class().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLangReflect.Method::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypefaceCompatApi28Impl::cast(
  obj : T,
) -> TypefaceCompatApi28Impl? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#createFromFontFamilyFilesResourceEntry(android.content.Context,%20androidx.core.content.res.FontResourcesParserCompat.FontFamilyFilesResourceEntry,%20android.content.res.Resources,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidxCoreContentRes.IsFontResourcesParserCompat_FontFamilyFilesResourceEntry,
  T2 : @AndroidContentRes.IsResources,
] TypefaceCompatApi28Impl::create_from_font_family_files_resource_entry(
  self : TypefaceCompatApi28Impl,
  context : T0,
  entry : T1,
  resources : T2,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  self
  .as_typeface_compat_api26impl()
  .create_from_font_family_files_resource_entry(
    context, entry, resources, style,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#createFromFontInfo(android.content.Context,%20android.os.CancellationSignal,%20androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsCancellationSignal] TypefaceCompatApi28Impl::create_from_font_info(
  self : TypefaceCompatApi28Impl,
  context : T0,
  cancellation_signal : T1?,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  self
  .as_typeface_compat_api26impl()
  .create_from_font_info(context, cancellation_signal, fonts, style)
}

///|
/// Used by Resources to load a font resource of type font file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#createFromResourcesFontFile(android.content.Context,%20android.content.res.Resources,%20int,%20java.lang.String,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentRes.IsResources] TypefaceCompatApi28Impl::create_from_resources_font_file(
  self : TypefaceCompatApi28Impl,
  context : T0,
  resources : T1,
  id : Int32,
  path : String,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  self
  .as_typeface_compat_api26impl()
  .create_from_resources_font_file(context, resources, id, path, style)
}

///|
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainFontFamily()>
pub fn TypefaceCompatApi28Impl::obtain_font_family(
  self : TypefaceCompatApi28Impl,
) -> @JavaLang.Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  self.as_typeface_compat_api26impl().obtain_font_family()
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Constructor<*>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainFontFamilyCtor(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi28Impl::obtain_font_family_ctor(
  self : TypefaceCompatApi28Impl,
  font_family : T,
) -> @JavaLangReflect.Constructor[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  self.as_typeface_compat_api26impl().obtain_font_family_ctor(font_family)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainAddFontFromAssetManagerMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi28Impl::obtain_add_font_from_asset_manager_method(
  self : TypefaceCompatApi28Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  self
  .as_typeface_compat_api26impl()
  .obtain_add_font_from_asset_manager_method(font_family)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainAddFontFromBufferMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi28Impl::obtain_add_font_from_buffer_method(
  self : TypefaceCompatApi28Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  self
  .as_typeface_compat_api26impl()
  .obtain_add_font_from_buffer_method(font_family)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainFreezeMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi28Impl::obtain_freeze_method(
  self : TypefaceCompatApi28Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  self.as_typeface_compat_api26impl().obtain_freeze_method(font_family)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainAbortCreationMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi28Impl::obtain_abort_creation_method(
  self : TypefaceCompatApi28Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  self.as_typeface_compat_api26impl().obtain_abort_creation_method(font_family)
}
