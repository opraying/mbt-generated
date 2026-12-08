///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder>
/// java: androidx.wear.watchface.Renderer$Companion$SharedAssetsHolder
pub struct Renderer_Companion_SharedAssetsHolder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Renderer_Companion_SharedAssetsHolder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Renderer_Companion_SharedAssetsHolder with fn from_jobject(
  obj,
) {
  Renderer_Companion_SharedAssetsHolder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Renderer_Companion_SharedAssetsHolder with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder")
}

///|
pub impl Eq for Renderer_Companion_SharedAssetsHolder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Renderer_Companion_SharedAssetsHolder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Renderer_Companion_SharedAssetsHolder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_Companion_SharedAssetsHolder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_Companion_SharedAssetsHolder with Eq::{equal, not_equal}

///|
pub extend Renderer_Companion_SharedAssetsHolder with Hash::{hash_combine, hash}

///|
pub extend Renderer_Companion_SharedAssetsHolder with Show::{output, to_string}

///|
pub impl @debug.Debug for Renderer_Companion_SharedAssetsHolder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Renderer_Companion_SharedAssetsHolder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_Companion_SharedAssetsHolder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_Companion_SharedAssetsHolder {
  fn as_renderer_companion_shared_assets_holder(Self) -> Renderer_Companion_SharedAssetsHolder
}

///|
pub impl IsRenderer_Companion_SharedAssetsHolder for Renderer_Companion_SharedAssetsHolder with fn as_renderer_companion_shared_assets_holder(
  self,
) {
  self
}

///|
pub extend Renderer_Companion_SharedAssetsHolder with IsRenderer_Companion_SharedAssetsHolder::{
  as_renderer_companion_shared_assets_holder,
}

///|
pub impl @JavaLang.IsObject for Renderer_Companion_SharedAssetsHolder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_Companion_SharedAssetsHolder with @JavaLang.IsObject::{
  as_object,
}

///|
let f_renderer_companion_shared_assets_holder__egl_background_thread_context : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"eglBackgroundThreadContext",
  b"Landroid/opengl/EGLContext;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#eglBackgroundThreadContext>
pub fn Renderer_Companion_SharedAssetsHolder::get_egl_background_thread_context(
  self : Renderer_Companion_SharedAssetsHolder,
) -> @AndroidOpengl.EGLContext? {
  match
    f_renderer_companion_shared_assets_holder__egl_background_thread_context.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(@AndroidOpengl.EGLContext::from_jobject(obj))
  }
}

///|
pub fn Renderer_Companion_SharedAssetsHolder::set_egl_background_thread_context_field(
  self : Renderer_Companion_SharedAssetsHolder,
  value : @AndroidOpengl.EGLContext,
) -> Unit {
  f_renderer_companion_shared_assets_holder__egl_background_thread_context.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_renderer_companion_shared_assets_holder__egl_config : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"eglConfig",
  b"Landroid/opengl/EGLConfig;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#eglConfig>
pub fn Renderer_Companion_SharedAssetsHolder::get_egl_config(
  self : Renderer_Companion_SharedAssetsHolder,
) -> @AndroidOpengl.EGLConfig? {
  match f_renderer_companion_shared_assets_holder__egl_config.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOpengl.EGLConfig::from_jobject(obj))
  }
}

///|
pub fn Renderer_Companion_SharedAssetsHolder::set_egl_config_field(
  self : Renderer_Companion_SharedAssetsHolder,
  value : @AndroidOpengl.EGLConfig,
) -> Unit {
  f_renderer_companion_shared_assets_holder__egl_config.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_renderer_companion_shared_assets_holder__egl_display : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"eglDisplay",
  b"Landroid/opengl/EGLDisplay;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#eglDisplay>
pub fn Renderer_Companion_SharedAssetsHolder::get_egl_display(
  self : Renderer_Companion_SharedAssetsHolder,
) -> @AndroidOpengl.EGLDisplay? {
  match f_renderer_companion_shared_assets_holder__egl_display.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOpengl.EGLDisplay::from_jobject(obj))
  }
}

///|
pub fn Renderer_Companion_SharedAssetsHolder::set_egl_display_field(
  self : Renderer_Companion_SharedAssetsHolder,
  value : @AndroidOpengl.EGLDisplay,
) -> Unit {
  f_renderer_companion_shared_assets_holder__egl_display.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_renderer_companion_shared_assets_holder__egl_ui_thread_context : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"eglUiThreadContext",
  b"Landroid/opengl/EGLContext;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#eglUiThreadContext>
pub fn Renderer_Companion_SharedAssetsHolder::get_egl_ui_thread_context(
  self : Renderer_Companion_SharedAssetsHolder,
) -> @AndroidOpengl.EGLContext? {
  match
    f_renderer_companion_shared_assets_holder__egl_ui_thread_context.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(@AndroidOpengl.EGLContext::from_jobject(obj))
  }
}

///|
pub fn Renderer_Companion_SharedAssetsHolder::set_egl_ui_thread_context_field(
  self : Renderer_Companion_SharedAssetsHolder,
  value : @AndroidOpengl.EGLContext,
) -> Unit {
  f_renderer_companion_shared_assets_holder__egl_ui_thread_context.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_renderer_companion_shared_assets_holder__egl_background_thread_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"getEglBackgroundThreadContext",
  b"()Landroid/opengl/EGLContext;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#getEglBackgroundThreadContext()>
pub fn Renderer_Companion_SharedAssetsHolder::egl_background_thread_context(
  self : Renderer_Companion_SharedAssetsHolder,
) -> @AndroidOpengl.EGLContext {
  let value = m_renderer_companion_shared_assets_holder__egl_background_thread_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOpengl.EGLContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOpengl.EGLContext::from_jobject(obj)
  }
}

///|
let m_renderer_companion_shared_assets_holder__egl_background_thread_context_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"eglBackgroundThreadContextInitialized",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#eglBackgroundThreadContextInitialized()>
pub fn Renderer_Companion_SharedAssetsHolder::egl_background_thread_context_initialized(
  self : Renderer_Companion_SharedAssetsHolder,
) -> Bool {
  let value = m_renderer_companion_shared_assets_holder__egl_background_thread_context_initialized.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_renderer_companion_shared_assets_holder__egl_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"getEglConfig",
  b"()Landroid/opengl/EGLConfig;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#getEglConfig()>
pub fn Renderer_Companion_SharedAssetsHolder::egl_config(
  self : Renderer_Companion_SharedAssetsHolder,
) -> @AndroidOpengl.EGLConfig {
  let value = m_renderer_companion_shared_assets_holder__egl_config.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOpengl.EGLConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOpengl.EGLConfig::from_jobject(obj)
  }
}

///|
let m_renderer_companion_shared_assets_holder__egl_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"getEglDisplay",
  b"()Landroid/opengl/EGLDisplay;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#getEglDisplay()>
pub fn Renderer_Companion_SharedAssetsHolder::egl_display(
  self : Renderer_Companion_SharedAssetsHolder,
) -> @AndroidOpengl.EGLDisplay {
  let value = m_renderer_companion_shared_assets_holder__egl_display.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOpengl.EGLDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOpengl.EGLDisplay::from_jobject(obj)
  }
}

///|
let m_renderer_companion_shared_assets_holder__egl_display_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"eglDisplayInitialized",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#eglDisplayInitialized()>
pub fn Renderer_Companion_SharedAssetsHolder::egl_display_initialized(
  self : Renderer_Companion_SharedAssetsHolder,
) -> Bool {
  let value = m_renderer_companion_shared_assets_holder__egl_display_initialized.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_renderer_companion_shared_assets_holder__egl_ui_thread_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"getEglUiThreadContext",
  b"()Landroid/opengl/EGLContext;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#getEglUiThreadContext()>
pub fn Renderer_Companion_SharedAssetsHolder::egl_ui_thread_context(
  self : Renderer_Companion_SharedAssetsHolder,
) -> @AndroidOpengl.EGLContext {
  let value = m_renderer_companion_shared_assets_holder__egl_ui_thread_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOpengl.EGLContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOpengl.EGLContext::from_jobject(obj)
  }
}

///|
let m_renderer_companion_shared_assets_holder__egl_ui_thread_context_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"eglUiThreadContextInitialized",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#eglUiThreadContextInitialized()>
pub fn Renderer_Companion_SharedAssetsHolder::egl_ui_thread_context_initialized(
  self : Renderer_Companion_SharedAssetsHolder,
) -> Bool {
  let value = m_renderer_companion_shared_assets_holder__egl_ui_thread_context_initialized.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_renderer_companion_shared_assets_holder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#SharedAssetsHolder()>
pub fn Renderer_Companion_SharedAssetsHolder::new() -> Renderer_Companion_SharedAssetsHolder {
  let made = m_renderer_companion_shared_assets_holder__new.invoke_new_0()
  match made {
    Some(obj) => Renderer_Companion_SharedAssetsHolder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Renderer_Companion_SharedAssetsHolder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_renderer_companion_shared_assets_holder__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"onDestroy",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#onDestroy()>
pub fn Renderer_Companion_SharedAssetsHolder::on_destroy(
  self : Renderer_Companion_SharedAssetsHolder,
) -> Unit {
  m_renderer_companion_shared_assets_holder__on_destroy.invoke_void_0(self.0)
}

///|
let m_renderer_companion_shared_assets_holder__ref_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"getRefCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#getRefCount()>
pub fn Renderer_Companion_SharedAssetsHolder::ref_count(
  self : Renderer_Companion_SharedAssetsHolder,
) -> Int32 {
  let value = m_renderer_companion_shared_assets_holder__ref_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_renderer_companion_shared_assets_holder__set_egl_background_thread_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"setEglBackgroundThreadContext",
  b"(Landroid/opengl/EGLContext;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#setEglBackgroundThreadContext(android.opengl.EGLContext)>
pub fn[T : @AndroidOpengl.IsEGLContext] Renderer_Companion_SharedAssetsHolder::set_egl_background_thread_context(
  self : Renderer_Companion_SharedAssetsHolder,
  arg0 : T,
) -> Unit {
  m_renderer_companion_shared_assets_holder__set_egl_background_thread_context.invoke_void_obj(
    self.0,
    arg0.as_egl_context().as_jobject(),
  )
}

///|
let m_renderer_companion_shared_assets_holder__set_egl_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"setEglConfig",
  b"(Landroid/opengl/EGLConfig;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#setEglConfig(android.opengl.EGLConfig)>
pub fn[T : @AndroidOpengl.IsEGLConfig] Renderer_Companion_SharedAssetsHolder::set_egl_config(
  self : Renderer_Companion_SharedAssetsHolder,
  arg0 : T,
) -> Unit {
  m_renderer_companion_shared_assets_holder__set_egl_config.invoke_void_obj(
    self.0,
    arg0.as_egl_config().as_jobject(),
  )
}

///|
let m_renderer_companion_shared_assets_holder__set_egl_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"setEglDisplay",
  b"(Landroid/opengl/EGLDisplay;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#setEglDisplay(android.opengl.EGLDisplay)>
pub fn[T : @AndroidOpengl.IsEGLDisplay] Renderer_Companion_SharedAssetsHolder::set_egl_display(
  self : Renderer_Companion_SharedAssetsHolder,
  arg0 : T,
) -> Unit {
  m_renderer_companion_shared_assets_holder__set_egl_display.invoke_void_obj(
    self.0,
    arg0.as_egl_display().as_jobject(),
  )
}

///|
let m_renderer_companion_shared_assets_holder__set_egl_ui_thread_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"setEglUiThreadContext",
  b"(Landroid/opengl/EGLContext;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#setEglUiThreadContext(android.opengl.EGLContext)>
pub fn[T : @AndroidOpengl.IsEGLContext] Renderer_Companion_SharedAssetsHolder::set_egl_ui_thread_context(
  self : Renderer_Companion_SharedAssetsHolder,
  arg0 : T,
) -> Unit {
  m_renderer_companion_shared_assets_holder__set_egl_ui_thread_context.invoke_void_obj(
    self.0,
    arg0.as_egl_context().as_jobject(),
  )
}

///|
let m_renderer_companion_shared_assets_holder__set_ref_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"setRefCount",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#setRefCount(int)>
pub fn Renderer_Companion_SharedAssetsHolder::set_ref_count(
  self : Renderer_Companion_SharedAssetsHolder,
  arg0 : Int32,
) -> Unit {
  m_renderer_companion_shared_assets_holder__set_ref_count.invoke_void_i32(
    self.0,
    arg0,
  )
}

///|
let m_renderer_companion_shared_assets_holder__set_shared_assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"setSharedAssets",
  b"(Landroidx/wear/watchface/Renderer$SharedAssets;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#setSharedAssets(androidx.wear.watchface.Renderer.SharedAssets)>
pub fn[T : IsRenderer_SharedAssets] Renderer_Companion_SharedAssetsHolder::set_shared_assets(
  self : Renderer_Companion_SharedAssetsHolder,
  arg0 : T?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_renderer_shared_assets().as_jobject()
  }
  m_renderer_companion_shared_assets_holder__set_shared_assets.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_renderer_companion_shared_assets_holder__shared_assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$Companion$SharedAssetsHolder", b"getSharedAssets",
  b"()Landroidx/wear/watchface/Renderer$SharedAssets;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.Companion.SharedAssetsHolder#getSharedAssets()>
pub fn Renderer_Companion_SharedAssetsHolder::shared_assets(
  self : Renderer_Companion_SharedAssetsHolder,
) -> Renderer_SharedAssets? {
  let value = m_renderer_companion_shared_assets_holder__shared_assets.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Renderer_SharedAssets::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Renderer_Companion_SharedAssetsHolder::cast(
  obj : T,
) -> Renderer_Companion_SharedAssetsHolder? {
  @JniRuntime.cast(obj.as_jobject())
}
