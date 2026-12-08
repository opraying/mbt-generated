///|
/// Builder class for `SurfaceControl` objects.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder>
/// java: android.view.SurfaceControl$Builder
pub struct SurfaceControl_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_Builder with fn from_jobject(
  obj,
) {
  SurfaceControl_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_Builder with fn static_class_name() {
  Some(b"android/view/SurfaceControl$Builder")
}

///|
pub impl Eq for SurfaceControl_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceControl_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceControl_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceControl_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceControl_Builder with Eq::{equal, not_equal}

///|
pub extend SurfaceControl_Builder with Hash::{hash_combine, hash}

///|
pub extend SurfaceControl_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceControl_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceControl_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceControl_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceControl_Builder {
  fn as_surface_control_builder(Self) -> SurfaceControl_Builder
}

///|
pub impl IsSurfaceControl_Builder for SurfaceControl_Builder with fn as_surface_control_builder(
  self,
) {
  self
}

///|
pub extend SurfaceControl_Builder with IsSurfaceControl_Builder::{
  as_surface_control_builder,
}

///|
pub impl @JavaLang.IsObject for SurfaceControl_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceControl_Builder with @JavaLang.IsObject::{as_object}

///|
let m_surface_control_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$Builder", b"build", b"()Landroid/view/SurfaceControl;",
  false,
)

///|
/// Construct a new `SurfaceControl` with the set parameters.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder#build()>
pub fn SurfaceControl_Builder::build(
  self : SurfaceControl_Builder,
) -> SurfaceControl raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_surface_control_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$Builder", b"<init>", b"()V", false,
)

///|
/// Begin building a SurfaceControl.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder#Builder()>
pub fn SurfaceControl_Builder::new() -> SurfaceControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_surface_control_builder__new.invoke_new_0()
  match made {
    Some(obj) => SurfaceControl_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SurfaceControl_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control_builder__set_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$Builder", b"setBufferSize", b"(II)Landroid/view/SurfaceControl$Builder;",
  false,
)

///|
/// Set the initial size of the controlled surface's buffers in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder#setBufferSize(int,%20int)>
pub fn SurfaceControl_Builder::set_buffer_size(
  self : SurfaceControl_Builder,
  width : Int32,
  height : Int32,
) -> SurfaceControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_surface_control_builder__set_buffer_size.invoke_obj_i32_i32(
    self.0,
    width,
    height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Builder::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl_Builder::set_buffer_size_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control_builder__set_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$Builder", b"setFormat", b"(I)Landroid/view/SurfaceControl$Builder;",
  false,
)

///|
/// Set the pixel format of the controlled surface's buffers, using constants from `android.graphics.PixelFormat`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder#setFormat(int)>
pub fn SurfaceControl_Builder::set_format(
  self : SurfaceControl_Builder,
  format : Int32,
) -> SurfaceControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_surface_control_builder__set_format.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Builder::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl_Builder::set_format_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control_builder__set_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$Builder", b"setHidden", b"(Z)Landroid/view/SurfaceControl$Builder;",
  false,
)

///|
/// Set the initial visibility for the SurfaceControl.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder#setHidden(boolean)>
pub fn SurfaceControl_Builder::set_hidden(
  self : SurfaceControl_Builder,
  hidden : Bool,
) -> SurfaceControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_surface_control_builder__set_hidden.borrow_args(1)
  args.set_bool(0, hidden)
  let value = m_surface_control_builder__set_hidden.invoke_obj(self.0, args)
  m_surface_control_builder__set_hidden.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Builder::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl_Builder::set_hidden_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_surface_control_builder__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$Builder", b"setName", b"(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;",
  false,
)

///|
/// Set a debugging-name for the SurfaceControl.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder#setName(java.lang.String)>
pub fn SurfaceControl_Builder::set_name(
  self : SurfaceControl_Builder,
  name : String,
) -> SurfaceControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_surface_control_builder__set_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_surface_control_builder__set_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_surface_control_builder__set_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Builder::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl_Builder::set_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control_builder__set_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$Builder", b"setOpaque", b"(Z)Landroid/view/SurfaceControl$Builder;",
  false,
)

///|
/// Indicates whether the surface must be considered opaque, even if its pixel format is set to translucent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder#setOpaque(boolean)>
pub fn SurfaceControl_Builder::set_opaque(
  self : SurfaceControl_Builder,
  opaque_ : Bool,
) -> SurfaceControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_surface_control_builder__set_opaque.borrow_args(1)
  args.set_bool(0, opaque_)
  let value = m_surface_control_builder__set_opaque.invoke_obj(self.0, args)
  m_surface_control_builder__set_opaque.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Builder::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl_Builder::set_opaque_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface_control_builder__set_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$Builder", b"setParent", b"(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;",
  false,
)

///|
/// Set a parent surface for our new SurfaceControl.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.Builder#setParent(android.view.SurfaceControl)>
pub fn[T : IsSurfaceControl] SurfaceControl_Builder::set_parent(
  self : SurfaceControl_Builder,
  parent : T?,
) -> SurfaceControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_surface_control().as_jobject()
  }
  let value = m_surface_control_builder__set_parent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SurfaceControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SurfaceControl_Builder::from_jobject(obj)
  }
}

///|
pub fn SurfaceControl_Builder::set_parent_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceControl_Builder::cast(
  obj : T,
) -> SurfaceControl_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
