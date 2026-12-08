///|
/// Converts `androidx.core.provider.FontsContractCompat.FontRequestCallback` callback functions into `androidx.core.content.res.ResourcesCompat.FontCallback` equivalents.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat.ResourcesCallbackAdapter>
/// java: androidx.core.graphics.TypefaceCompat$ResourcesCallbackAdapter
pub struct TypefaceCompat_ResourcesCallbackAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypefaceCompat_ResourcesCallbackAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompat_ResourcesCallbackAdapter with fn from_jobject(
  obj,
) {
  TypefaceCompat_ResourcesCallbackAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompat_ResourcesCallbackAdapter with fn static_class_name() {
  Some(b"androidx/core/graphics/TypefaceCompat$ResourcesCallbackAdapter")
}

///|
pub impl Eq for TypefaceCompat_ResourcesCallbackAdapter with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TypefaceCompat_ResourcesCallbackAdapter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypefaceCompat_ResourcesCallbackAdapter with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypefaceCompat_ResourcesCallbackAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypefaceCompat_ResourcesCallbackAdapter with Eq::{equal, not_equal}

///|
pub extend TypefaceCompat_ResourcesCallbackAdapter with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TypefaceCompat_ResourcesCallbackAdapter with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TypefaceCompat_ResourcesCallbackAdapter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TypefaceCompat_ResourcesCallbackAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypefaceCompat_ResourcesCallbackAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypefaceCompat_ResourcesCallbackAdapter {
  fn as_typeface_compat_resources_callback_adapter(Self) -> TypefaceCompat_ResourcesCallbackAdapter
}

///|
pub impl IsTypefaceCompat_ResourcesCallbackAdapter for TypefaceCompat_ResourcesCallbackAdapter with fn as_typeface_compat_resources_callback_adapter(
  self,
) {
  self
}

///|
pub extend TypefaceCompat_ResourcesCallbackAdapter with IsTypefaceCompat_ResourcesCallbackAdapter::{
  as_typeface_compat_resources_callback_adapter,
}

///|
pub impl @AndroidxCoreProvider.IsFontsContractCompat_FontRequestCallback for TypefaceCompat_ResourcesCallbackAdapter with fn as_fonts_contract_compat_font_request_callback(
  self,
) {
  @AndroidxCoreProvider.FontsContractCompat_FontRequestCallback::from_jobject(
    self.0,
  )
}

///|
pub extend TypefaceCompat_ResourcesCallbackAdapter with @AndroidxCoreProvider.IsFontsContractCompat_FontRequestCallback::{
  as_fonts_contract_compat_font_request_callback,
}

///|
pub impl @JavaLang.IsObject for TypefaceCompat_ResourcesCallbackAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypefaceCompat_ResourcesCallbackAdapter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_typeface_compat_resources_callback_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat$ResourcesCallbackAdapter", b"<init>", b"(Landroidx/core/content/res/ResourcesCompat$FontCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat.ResourcesCallbackAdapter#ResourcesCallbackAdapter(androidx.core.content.res.ResourcesCompat.FontCallback)>
pub fn[T : @AndroidxCoreContentRes.IsResourcesCompat_FontCallback] TypefaceCompat_ResourcesCallbackAdapter::new(
  font_callback : T?,
) -> TypefaceCompat_ResourcesCallbackAdapter {
  let held0 = match font_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_compat_font_callback().as_jobject()
  }
  let made = m_typeface_compat_resources_callback_adapter__new.invoke_new_obj(
    held0,
  )
  match made {
    Some(obj) => TypefaceCompat_ResourcesCallbackAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypefaceCompat_ResourcesCallbackAdapter::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_typeface_compat_resources_callback_adapter__on_typeface_request_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat$ResourcesCallbackAdapter", b"onTypefaceRequestFailed",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat.ResourcesCallbackAdapter#onTypefaceRequestFailed(int)>
pub fn TypefaceCompat_ResourcesCallbackAdapter::on_typeface_request_failed(
  self : TypefaceCompat_ResourcesCallbackAdapter,
  reason : Int32,
) -> Unit {
  m_typeface_compat_resources_callback_adapter__on_typeface_request_failed.invoke_void_i32(
    self.0,
    reason,
  )
}

///|
let m_typeface_compat_resources_callback_adapter__on_typeface_retrieved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompat$ResourcesCallbackAdapter", b"onTypefaceRetrieved",
  b"(Landroid/graphics/Typeface;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompat.ResourcesCallbackAdapter#onTypefaceRetrieved(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] TypefaceCompat_ResourcesCallbackAdapter::on_typeface_retrieved(
  self : TypefaceCompat_ResourcesCallbackAdapter,
  typeface : T,
) -> Unit {
  m_typeface_compat_resources_callback_adapter__on_typeface_retrieved.invoke_void_obj(
    self.0,
    typeface.as_typeface().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TypefaceCompat_ResourcesCallbackAdapter::cast(
  obj : T,
) -> TypefaceCompat_ResourcesCallbackAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
