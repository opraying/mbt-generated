///|
/// Implementation of the Typeface compat methods for API 26 and above.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl>
/// java: androidx.core.graphics.TypefaceCompatApi26Impl
pub struct TypefaceCompatApi26Impl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi26Impl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi26Impl with fn from_jobject(
  obj,
) {
  TypefaceCompatApi26Impl(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatApi26Impl with fn static_class_name() {
  Some(b"androidx/core/graphics/TypefaceCompatApi26Impl")
}

///|
pub impl Eq for TypefaceCompatApi26Impl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypefaceCompatApi26Impl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypefaceCompatApi26Impl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypefaceCompatApi26Impl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypefaceCompatApi26Impl with Eq::{equal, not_equal}

///|
pub extend TypefaceCompatApi26Impl with Hash::{hash_combine, hash}

///|
pub extend TypefaceCompatApi26Impl with Show::{output, to_string}

///|
pub impl @debug.Debug for TypefaceCompatApi26Impl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypefaceCompatApi26Impl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypefaceCompatApi26Impl with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypefaceCompatApi26Impl {
  fn as_typeface_compat_api26impl(Self) -> TypefaceCompatApi26Impl
}

///|
pub impl IsTypefaceCompatApi26Impl for TypefaceCompatApi26Impl with fn as_typeface_compat_api26impl(
  self,
) {
  self
}

///|
pub extend TypefaceCompatApi26Impl with IsTypefaceCompatApi26Impl::{
  as_typeface_compat_api26impl,
}

///|
pub impl @JavaLang.IsObject for TypefaceCompatApi26Impl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypefaceCompatApi26Impl with @JavaLang.IsObject::{as_object}

///|
let f_typeface_compat_api26impl__m_abort_creation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"mAbortCreation", b"Ljava/lang/reflect/Method;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#mAbortCreation>
pub fn TypefaceCompatApi26Impl::get_m_abort_creation(
  self : TypefaceCompatApi26Impl,
) -> @JavaLangReflect.Method? {
  match f_typeface_compat_api26impl__m_abort_creation.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLangReflect.Method::from_jobject(obj))
  }
}

///|
let f_typeface_compat_api26impl__m_add_font_from_asset_manager : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"mAddFontFromAssetManager",
  b"Ljava/lang/reflect/Method;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#mAddFontFromAssetManager>
pub fn TypefaceCompatApi26Impl::get_m_add_font_from_asset_manager(
  self : TypefaceCompatApi26Impl,
) -> @JavaLangReflect.Method? {
  match
    f_typeface_compat_api26impl__m_add_font_from_asset_manager.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLangReflect.Method::from_jobject(obj))
  }
}

///|
let f_typeface_compat_api26impl__m_add_font_from_buffer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"mAddFontFromBuffer", b"Ljava/lang/reflect/Method;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#mAddFontFromBuffer>
pub fn TypefaceCompatApi26Impl::get_m_add_font_from_buffer(
  self : TypefaceCompatApi26Impl,
) -> @JavaLangReflect.Method? {
  match f_typeface_compat_api26impl__m_add_font_from_buffer.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLangReflect.Method::from_jobject(obj))
  }
}

///|
let f_typeface_compat_api26impl__m_create_from_families_with_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"mCreateFromFamiliesWithDefault",
  b"Ljava/lang/reflect/Method;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#mCreateFromFamiliesWithDefault>
pub fn TypefaceCompatApi26Impl::get_m_create_from_families_with_default(
  self : TypefaceCompatApi26Impl,
) -> @JavaLangReflect.Method? {
  match
    f_typeface_compat_api26impl__m_create_from_families_with_default.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(@JavaLangReflect.Method::from_jobject(obj))
  }
}

///|
let f_typeface_compat_api26impl__m_font_family : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"mFontFamily", b"Ljava/lang/Class;",
  false,
)

///|
/// signature: Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#mFontFamily>
pub fn TypefaceCompatApi26Impl::get_m_font_family(
  self : TypefaceCompatApi26Impl,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  match f_typeface_compat_api26impl__m_font_family.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let f_typeface_compat_api26impl__m_font_family_ctor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"mFontFamilyCtor", b"Ljava/lang/reflect/Constructor;",
  false,
)

///|
/// signature: Ljava/lang/reflect/Constructor<*>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#mFontFamilyCtor>
pub fn TypefaceCompatApi26Impl::get_m_font_family_ctor(
  self : TypefaceCompatApi26Impl,
) -> @JavaLangReflect.Constructor[@JniRuntime.JObject]? {
  match f_typeface_compat_api26impl__m_font_family_ctor.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLangReflect.Constructor::from_jobject(obj))
  }
}

///|
let f_typeface_compat_api26impl__m_freeze : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"mFreeze", b"Ljava/lang/reflect/Method;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#mFreeze>
pub fn TypefaceCompatApi26Impl::get_m_freeze(
  self : TypefaceCompatApi26Impl,
) -> @JavaLangReflect.Method? {
  match f_typeface_compat_api26impl__m_freeze.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLangReflect.Method::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api26impl__create_from_families_with_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"createFromFamiliesWithDefault",
  b"(Ljava/lang/Object;)Landroid/graphics/Typeface;", false,
)

///|
/// Call method Typeface#createFromFamiliesWithDefault( FontFamily[] families, int weight, int italic)
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#createFromFamiliesWithDefault(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TypefaceCompatApi26Impl::create_from_families_with_default(
  self : TypefaceCompatApi26Impl,
  family : T,
) -> @AndroidGraphics.Typeface? {
  let value = m_typeface_compat_api26impl__create_from_families_with_default.invoke_obj_obj(
    self.0,
    family.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api26impl__create_from_font_family_files_resource_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"createFromFontFamilyFilesResourceEntry",
  b"(Landroid/content/Context;Landroidx/core/content/res/FontResourcesParserCompat$FontFamilyFilesResourceEntry;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#createFromFontFamilyFilesResourceEntry(android.content.Context,%20androidx.core.content.res.FontResourcesParserCompat.FontFamilyFilesResourceEntry,%20android.content.res.Resources,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidxCoreContentRes.IsFontResourcesParserCompat_FontFamilyFilesResourceEntry,
  T2 : @AndroidContentRes.IsResources,
] TypefaceCompatApi26Impl::create_from_font_family_files_resource_entry(
  self : TypefaceCompatApi26Impl,
  context : T0,
  entry : T1,
  resources : T2,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat_api26impl__create_from_font_family_files_resource_entry.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = entry
    .as_font_resources_parser_compat_font_family_files_resource_entry()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = resources.as_resources().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, style)
  let value = m_typeface_compat_api26impl__create_from_font_family_files_resource_entry.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api26impl__create_from_font_family_files_resource_entry.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api26impl__create_from_font_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"createFromFontInfo", b"(Landroid/content/Context;Landroid/os/CancellationSignal;[Landroidx/core/provider/FontsContractCompat$FontInfo;I)Landroid/graphics/Typeface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#createFromFontInfo(android.content.Context,%20android.os.CancellationSignal,%20androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsCancellationSignal] TypefaceCompatApi26Impl::create_from_font_info(
  self : TypefaceCompatApi26Impl,
  context : T0,
  cancellation_signal : T1?,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat_api26impl__create_from_font_info.borrow_args(4)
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
  let value = m_typeface_compat_api26impl__create_from_font_info.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api26impl__create_from_font_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api26impl__create_from_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"createFromInputStream", b"(Landroid/content/Context;Ljava/io/InputStream;)Landroid/graphics/Typeface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#createFromInputStream(android.content.Context,%20java.io.InputStream)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaIo.IsInputStream] TypefaceCompatApi26Impl::create_from_input_stream(
  self : TypefaceCompatApi26Impl,
  context : T0,
  is_ : T1,
) -> @AndroidGraphics.Typeface? {
  let value = m_typeface_compat_api26impl__create_from_input_stream.invoke_obj_obj_obj(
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
let m_typeface_compat_api26impl__create_from_resources_font_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"createFromResourcesFontFile",
  b"(Landroid/content/Context;Landroid/content/res/Resources;ILjava/lang/String;I)Landroid/graphics/Typeface;",
  false,
)

///|
/// Used by Resources to load a font resource of type font file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#createFromResourcesFontFile(android.content.Context,%20android.content.res.Resources,%20int,%20java.lang.String,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentRes.IsResources] TypefaceCompatApi26Impl::create_from_resources_font_file(
  self : TypefaceCompatApi26Impl,
  context : T0,
  resources : T1,
  id : Int32,
  path : String,
  style : Int32,
) -> @AndroidGraphics.Typeface? {
  let args = m_typeface_compat_api26impl__create_from_resources_font_file.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = resources.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, id)
  args.set_string(3, path)
  args.set_i32(4, style)
  let value = m_typeface_compat_api26impl__create_from_resources_font_file.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_typeface_compat_api26impl__create_from_resources_font_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api26impl__find_best_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"findBestInfo", b"([Landroidx/core/provider/FontsContractCompat$FontInfo;I)Landroidx/core/provider/FontsContractCompat$FontInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#findBestInfo(androidx.core.provider.FontsContractCompat.FontInfo[],%20int)>
pub fn TypefaceCompatApi26Impl::find_best_info(
  self : TypefaceCompatApi26Impl,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  style : Int32,
) -> @AndroidxCoreProvider.FontsContractCompat_FontInfo? {
  let args = m_typeface_compat_api26impl__find_best_info.borrow_args(2)
  let held0 = fonts.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, style)
  let value = m_typeface_compat_api26impl__find_best_info.invoke_obj(
    self.0,
    args,
  )
  m_typeface_compat_api26impl__find_best_info.release_args()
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
let m_typeface_compat_api26impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#TypefaceCompatApi26Impl()>
pub fn TypefaceCompatApi26Impl::new() -> TypefaceCompatApi26Impl {
  let made = m_typeface_compat_api26impl__new.invoke_new_0()
  match made {
    Some(obj) => TypefaceCompatApi26Impl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypefaceCompatApi26Impl::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typeface_compat_api26impl__obtain_abort_creation_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"obtainAbortCreationMethod",
  b"(Ljava/lang/Class;)Ljava/lang/reflect/Method;", false,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainAbortCreationMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi26Impl::obtain_abort_creation_method(
  self : TypefaceCompatApi26Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  let value = m_typeface_compat_api26impl__obtain_abort_creation_method.invoke_obj_obj(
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
let m_typeface_compat_api26impl__obtain_add_font_from_asset_manager_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"obtainAddFontFromAssetManagerMethod",
  b"(Ljava/lang/Class;)Ljava/lang/reflect/Method;", false,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainAddFontFromAssetManagerMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi26Impl::obtain_add_font_from_asset_manager_method(
  self : TypefaceCompatApi26Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  let value = m_typeface_compat_api26impl__obtain_add_font_from_asset_manager_method.invoke_obj_obj(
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
let m_typeface_compat_api26impl__obtain_add_font_from_buffer_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"obtainAddFontFromBufferMethod",
  b"(Ljava/lang/Class;)Ljava/lang/reflect/Method;", false,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainAddFontFromBufferMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi26Impl::obtain_add_font_from_buffer_method(
  self : TypefaceCompatApi26Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  let value = m_typeface_compat_api26impl__obtain_add_font_from_buffer_method.invoke_obj_obj(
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
let m_typeface_compat_api26impl__obtain_create_from_families_with_default_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"obtainCreateFromFamiliesWithDefaultMethod",
  b"(Ljava/lang/Class;)Ljava/lang/reflect/Method;", false,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainCreateFromFamiliesWithDefaultMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi26Impl::obtain_create_from_families_with_default_method(
  self : TypefaceCompatApi26Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  let value = m_typeface_compat_api26impl__obtain_create_from_families_with_default_method.invoke_obj_obj(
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
let m_typeface_compat_api26impl__obtain_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"obtainFontFamily", b"()Ljava/lang/Class;",
  false,
)

///|
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainFontFamily()>
pub fn TypefaceCompatApi26Impl::obtain_font_family(
  self : TypefaceCompatApi26Impl,
) -> @JavaLang.Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let value = m_typeface_compat_api26impl__obtain_font_family.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api26impl__obtain_font_family_ctor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"obtainFontFamilyCtor", b"(Ljava/lang/Class;)Ljava/lang/reflect/Constructor;",
  false,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Constructor<*>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainFontFamilyCtor(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi26Impl::obtain_font_family_ctor(
  self : TypefaceCompatApi26Impl,
  font_family : T,
) -> @JavaLangReflect.Constructor[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  let value = m_typeface_compat_api26impl__obtain_font_family_ctor.invoke_obj_obj(
    self.0,
    font_family.as_class().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLangReflect.Constructor::from_jobject(obj))
  }
}

///|
let m_typeface_compat_api26impl__obtain_freeze_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatApi26Impl", b"obtainFreezeMethod", b"(Ljava/lang/Class;)Ljava/lang/reflect/Method;",
  false,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/reflect/Method;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatApi26Impl#obtainFreezeMethod(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TypefaceCompatApi26Impl::obtain_freeze_method(
  self : TypefaceCompatApi26Impl,
  font_family : T,
) -> @JavaLangReflect.Method? raise @JniRuntime.JniError {
  let value = m_typeface_compat_api26impl__obtain_freeze_method.invoke_obj_obj(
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
pub fn[T : @JniRuntime.JavaObject] TypefaceCompatApi26Impl::cast(
  obj : T,
) -> TypefaceCompatApi26Impl? {
  @JniRuntime.cast(obj.as_jobject())
}
