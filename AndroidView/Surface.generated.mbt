///|
/// Handle onto a raw buffer that is being managed by the screen compositor.
/// Docs: <https://developer.android.com/reference/android/view/Surface>
/// java: android.view.Surface
pub struct Surface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Surface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Surface with fn from_jobject(obj) {
  Surface(obj)
}

///|
pub impl @JniRuntime.JavaObject for Surface with fn static_class_name() {
  Some(b"android/view/Surface")
}

///|
pub impl Eq for Surface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Surface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Surface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Surface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Surface with Eq::{equal, not_equal}

///|
pub extend Surface with Hash::{hash_combine, hash}

///|
pub extend Surface with Show::{output, to_string}

///|
pub impl @debug.Debug for Surface with fn to_repr(self) {
  @debug.Repr::opaque_("Surface", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Surface with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurface {
  fn as_surface(Self) -> Surface
}

///|
pub impl IsSurface for Surface with fn as_surface(self) {
  self
}

///|
pub extend Surface with IsSurface::{as_surface}

///|
pub impl @AndroidOs.IsParcelable for Surface with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Surface with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Surface with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Surface with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#CHANGE_FRAME_RATE_ALWAYS>
pub const Surface_CHANGE_FRAME_RATE_ALWAYS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#CHANGE_FRAME_RATE_ONLY_IF_SEAMLESS>
pub const Surface_CHANGE_FRAME_RATE_ONLY_IF_SEAMLESS : Int32 = 0

///|
let f_surface__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/Surface", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/Surface;>;
/// Docs: <https://developer.android.com/reference/android/view/Surface#CREATOR>
pub fn Surface::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_surface__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#FRAME_RATE_COMPATIBILITY_DEFAULT>
pub const Surface_FRAME_RATE_COMPATIBILITY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#FRAME_RATE_COMPATIBILITY_FIXED_SOURCE>
pub const Surface_FRAME_RATE_COMPATIBILITY_FIXED_SOURCE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#ROTATION_0>
pub const Surface_ROTATION_0 : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#ROTATION_180>
pub const Surface_ROTATION_180 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#ROTATION_270>
pub const Surface_ROTATION_270 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#ROTATION_90>
pub const Surface_ROTATION_90 : Int32 = 1

///|
let m_surface__clear_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"clearFrameRate", b"()V", false,
)

///|
/// Clears the frame rate which was set for this surface.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Surface#clearFrameRate()>
pub fn Surface::clear_frame_rate(
  self : Surface,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_surface__clear_frame_rate.invoke_void_0(self.0)
}

///|
pub fn Surface::clear_frame_rate_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_surface__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#describeContents()>
pub fn Surface::describe_contents(self : Surface) -> Int32 {
  let value = m_surface__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_surface__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#finalize()>
pub fn Surface::finalize(self : Surface) -> Unit raise @JniRuntime.JniError {
  m_surface__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_surface__is_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"isValid", b"()Z", false,
)

///|
/// Returns true if this object holds a valid surface.
/// Docs: <https://developer.android.com/reference/android/view/Surface#isValid()>
pub fn Surface::is_valid(self : Surface) -> Bool {
  let value = m_surface__is_valid.invoke_bool_0(self.0)
  value
}

///|
let m_surface__lock_canvas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"lockCanvas", b"(Landroid/graphics/Rect;)Landroid/graphics/Canvas;",
  false,
)

///|
/// Gets a `Canvas` for drawing into this surface.
/// Docs: <https://developer.android.com/reference/android/view/Surface#lockCanvas(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Surface::lock_canvas(
  self : Surface,
  in_out_dirty : T,
) -> @AndroidGraphics.Canvas? {
  let value = m_surface__lock_canvas.invoke_obj_obj(
    self.0,
    in_out_dirty.as_rect().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
  }
}

///|
let m_surface__lock_hardware_canvas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"lockHardwareCanvas", b"()Landroid/graphics/Canvas;",
  false,
)

///|
/// Gets a `Canvas` for drawing into this surface.
/// Docs: <https://developer.android.com/reference/android/view/Surface#lockHardwareCanvas()>
pub fn Surface::lock_hardware_canvas(
  self : Surface,
) -> @AndroidGraphics.Canvas? {
  let value = m_surface__lock_hardware_canvas.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
  }
}

///|
let m_surface__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"<init>", b"(Landroid/graphics/SurfaceTexture;)V", false,
)

///|
/// Create Surface from a `SurfaceTexture`.
/// Docs: <https://developer.android.com/reference/android/view/Surface#Surface(android.graphics.SurfaceTexture)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] Surface::new(
  surface_texture : T,
) -> Surface {
  let made = m_surface__new.invoke_new_obj(
    surface_texture.as_surface_texture().as_jobject(),
  )
  match made {
    Some(obj) => Surface::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Surface::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_surface__new_surface_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"<init>", b"(Landroid/view/SurfaceControl;)V", false,
)

///|
/// Create a Surface associated with a given `SurfaceControl`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Surface#Surface(android.view.SurfaceControl)>
pub fn[T : IsSurfaceControl] Surface::new_surface_control(
  from : T,
) -> Surface raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_surface__new_surface_control.invoke_new_obj(
    from.as_surface_control().as_jobject(),
  )
  match made {
    Some(obj) => Surface::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Surface::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Surface::new_surface_control_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_surface__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Surface::read_from_parcel(
  self : Surface,
  source : T,
) -> Unit {
  m_surface__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_surface__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"release", b"()V", false,
)

///|
/// Release the local reference to the server-side surface.
/// Docs: <https://developer.android.com/reference/android/view/Surface#release()>
pub fn Surface::release(self : Surface) -> Unit {
  m_surface__release.invoke_void_0(self.0)
}

///|
let m_surface__set_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"setFrameRate", b"(FI)V", false,
)

///|
/// Sets the intended frame rate for this surface.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Surface#setFrameRate(float,%20int)>
pub fn Surface::set_frame_rate(
  self : Surface,
  frame_rate : Float,
  compatibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_surface__set_frame_rate.borrow_args(2)
  args.set_f32(0, frame_rate)
  args.set_i32(1, compatibility)
  m_surface__set_frame_rate.invoke_void(self.0, args)
  m_surface__set_frame_rate.release_args()
}

///|
pub fn Surface::set_frame_rate_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_surface__set_frame_rate_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"setFrameRate", b"(FII)V", false,
)

///|
/// Sets the intended frame rate for this surface.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Surface#setFrameRate(float,%20int,%20int)>
pub fn Surface::set_frame_rate_int(
  self : Surface,
  frame_rate : Float,
  compatibility : Int32,
  change_frame_rate_strategy : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_surface__set_frame_rate_int.borrow_args(3)
  args.set_f32(0, frame_rate)
  args.set_i32(1, compatibility)
  args.set_i32(2, change_frame_rate_strategy)
  m_surface__set_frame_rate_int.invoke_void(self.0, args)
  m_surface__set_frame_rate_int.release_args()
}

///|
pub fn Surface::set_frame_rate_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_surface__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#toString()>
pub fn Surface::to_string_(self : Surface) -> String? {
  let value = m_surface__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_surface__unlock_canvas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"unlockCanvas", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#unlockCanvas(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] Surface::unlock_canvas(
  self : Surface,
  canvas : T,
) -> Unit {
  m_surface__unlock_canvas.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_surface__unlock_canvas_and_post : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"unlockCanvasAndPost", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Posts the new contents of the `Canvas` to the surface and releases the `Canvas`.
/// Docs: <https://developer.android.com/reference/android/view/Surface#unlockCanvasAndPost(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] Surface::unlock_canvas_and_post(
  self : Surface,
  canvas : T,
) -> Unit {
  m_surface__unlock_canvas_and_post.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_surface__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Surface::write_to_parcel(
  self : Surface,
  dest : T,
  flags : Int32,
) -> Unit {
  m_surface__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Surface::cast(obj : T) -> Surface? {
  @JniRuntime.cast(obj.as_jobject())
}
