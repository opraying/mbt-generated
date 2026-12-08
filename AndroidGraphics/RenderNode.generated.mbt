///|
/// RenderNode is used to build hardware accelerated rendering hierarchies.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode>
/// java: android.graphics.RenderNode
pub struct RenderNode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderNode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderNode with fn from_jobject(obj) {
  RenderNode(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderNode with fn static_class_name() {
  Some(b"android/graphics/RenderNode")
}

///|
pub impl Eq for RenderNode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderNode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderNode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderNode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderNode with Eq::{equal, not_equal}

///|
pub extend RenderNode with Hash::{hash_combine, hash}

///|
pub extend RenderNode with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderNode with fn to_repr(self) {
  @debug.Repr::opaque_("RenderNode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RenderNode with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderNode {
  fn as_render_node(Self) -> RenderNode
}

///|
pub impl IsRenderNode for RenderNode with fn as_render_node(self) {
  self
}

///|
pub extend RenderNode with IsRenderNode::{as_render_node}

///|
pub impl @JavaLang.IsObject for RenderNode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderNode with @JavaLang.IsObject::{as_object}

///|
let m_render_node__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getAlpha", b"()F", false,
)

///|
/// Returns the translucency level of this display list.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getAlpha()>
pub fn RenderNode::alpha(self : RenderNode) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__alpha.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__ambient_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getAmbientShadowColor", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getAmbientShadowColor()>
pub fn RenderNode::ambient_shadow_color(
  self : RenderNode,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__ambient_shadow_color.invoke_i32_0(self.0)
  value
}

///|
pub fn RenderNode::ambient_shadow_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__begin_recording : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"beginRecording", b"()Landroid/graphics/RecordingCanvas;",
  false,
)

///|
/// Same as `#beginRecording(int, int)` with the width & height set to the RenderNode's own width & height.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#beginRecording()>
pub fn RenderNode::begin_recording(
  self : RenderNode,
) -> RecordingCanvas raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__begin_recording.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RecordingCanvas::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecordingCanvas::from_jobject(obj)
  }
}

///|
pub fn RenderNode::begin_recording_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__begin_recording_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"beginRecording", b"(II)Landroid/graphics/RecordingCanvas;",
  false,
)

///|
/// Starts recording a display list for the render node.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#beginRecording(int,%20int)>
pub fn RenderNode::begin_recording_int_int(
  self : RenderNode,
  width : Int32,
  height : Int32,
) -> RecordingCanvas raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__begin_recording_int_int.invoke_obj_i32_i32(
    self.0,
    width,
    height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecordingCanvas::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecordingCanvas::from_jobject(obj)
  }
}

///|
pub fn RenderNode::begin_recording_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getBottom", b"()I", false,
)

///|
/// Gets the bottom position for the RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getBottom()>
pub fn RenderNode::bottom(
  self : RenderNode,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__bottom.invoke_i32_0(self.0)
  value
}

///|
pub fn RenderNode::bottom_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__camera_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getCameraDistance", b"()F", false,
)

///|
/// Returns the distance in Z of the camera for this RenderNode
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getCameraDistance()>
pub fn RenderNode::camera_distance(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__camera_distance.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::camera_distance_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__clip_to_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getClipToBounds", b"()Z", false,
)

///|
/// Returns whether or not the RenderNode is clipping to its bounds.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getClipToBounds()>
pub fn RenderNode::clip_to_bounds(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__clip_to_bounds.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::clip_to_bounds_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__clip_to_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getClipToOutline", b"()Z", false,
)

///|
/// See `#setClipToOutline(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getClipToOutline()>
pub fn RenderNode::clip_to_outline(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__clip_to_outline.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::clip_to_outline_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__compute_approximate_memory_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"computeApproximateMemoryUsage", b"()J", false,
)

///|
/// Gets the approximate memory usage of the RenderNode for debug purposes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#computeApproximateMemoryUsage()>
pub fn RenderNode::compute_approximate_memory_usage(
  self : RenderNode,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__compute_approximate_memory_usage.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn RenderNode::compute_approximate_memory_usage_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__discard_display_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"discardDisplayList", b"()V", false,
)

///|
/// Reset native resources.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#discardDisplayList()>
pub fn RenderNode::discard_display_list(
  self : RenderNode,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_render_node__discard_display_list.invoke_void_0(self.0)
}

///|
pub fn RenderNode::discard_display_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getElevation", b"()F", false,
)

///|
/// See `#setElevation(float)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getElevation()>
pub fn RenderNode::elevation(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__elevation.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::elevation_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__end_recording : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"endRecording", b"()V", false,
)

///|
/// ` Ends the recording for this display list.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#endRecording()>
pub fn RenderNode::end_recording(
  self : RenderNode,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_render_node__end_recording.invoke_void_0(self.0)
}

///|
pub fn RenderNode::end_recording_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__get_inverse_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getInverseMatrix", b"(Landroid/graphics/Matrix;)V",
  false,
)

///|
/// Gets the current transform inverted.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getInverseMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] RenderNode::get_inverse_matrix(
  self : RenderNode,
  out_matrix : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_render_node__get_inverse_matrix.invoke_void_obj(
    self.0,
    out_matrix.as_matrix().as_jobject(),
  )
}

///|
pub fn RenderNode::get_inverse_matrix_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__get_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getMatrix", b"(Landroid/graphics/Matrix;)V",
  false,
)

///|
/// Gets the current transform matrix
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] RenderNode::get_matrix(
  self : RenderNode,
  out_matrix : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_render_node__get_matrix.invoke_void_obj(
    self.0,
    out_matrix.as_matrix().as_jobject(),
  )
}

///|
pub fn RenderNode::get_matrix_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__has_display_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"hasDisplayList", b"()Z", false,
)

///|
/// Returns whether the RenderNode has a display list.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#hasDisplayList()>
pub fn RenderNode::has_display_list(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__has_display_list.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::has_display_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__has_identity_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"hasIdentityMatrix", b"()Z", false,
)

///|
/// Whether or not the RenderNode has an identity transform.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#hasIdentityMatrix()>
pub fn RenderNode::has_identity_matrix(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__has_identity_matrix.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::has_identity_matrix_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__has_overlapping_rendering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"hasOverlappingRendering", b"()Z", false,
)

///|
/// Indicates whether the content of this display list overlaps.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#hasOverlappingRendering()>
pub fn RenderNode::has_overlapping_rendering(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__has_overlapping_rendering.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::has_overlapping_rendering_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__has_shadow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"hasShadow", b"()Z", false,
)

///|
/// Checks if the RenderNode has a shadow.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#hasShadow()>
pub fn RenderNode::has_shadow(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__has_shadow.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::has_shadow_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getHeight", b"()I", false,
)

///|
/// Gets the height of the RenderNode, which is the bottom - top.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getHeight()>
pub fn RenderNode::height(
  self : RenderNode,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__height.invoke_i32_0(self.0)
  value
}

///|
pub fn RenderNode::height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__is_force_dark_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"isForceDarkAllowed", b"()Z", false,
)

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#isForceDarkAllowed()>
pub fn RenderNode::is_force_dark_allowed(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__is_force_dark_allowed.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::is_force_dark_allowed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__is_pivot_explicitly_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"isPivotExplicitlySet", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#isPivotExplicitlySet()>
pub fn RenderNode::is_pivot_explicitly_set(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__is_pivot_explicitly_set.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::is_pivot_explicitly_set_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getLeft", b"()I", false,
)

///|
/// Gets the left position for the RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getLeft()>
pub fn RenderNode::left(self : RenderNode) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__left.invoke_i32_0(self.0)
  value
}

///|
pub fn RenderNode::left_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates a new RenderNode that can be used to record batches of drawing operations, and store / apply render properties when drawn.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#RenderNode(java.lang.String)>
pub fn RenderNode::new(name : String?) -> RenderNode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__new.borrow_args(1)
  args.set_string_opt(0, name)
  let made = m_render_node__new.invoke_new(args)
  args.drop_locals()
  m_render_node__new.release_args()
  match made {
    Some(obj) => RenderNode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderNode::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RenderNode::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__offset_left_and_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"offsetLeftAndRight", b"(I)Z", false,
)

///|
/// Offsets the left and right positions for the RenderNode
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#offsetLeftAndRight(int)>
pub fn RenderNode::offset_left_and_right(
  self : RenderNode,
  offset : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__offset_left_and_right.invoke_bool_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn RenderNode::offset_left_and_right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__offset_top_and_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"offsetTopAndBottom", b"(I)Z", false,
)

///|
/// Offsets the top and bottom values for the RenderNode
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#offsetTopAndBottom(int)>
pub fn RenderNode::offset_top_and_bottom(
  self : RenderNode,
  offset : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__offset_top_and_bottom.invoke_bool_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn RenderNode::offset_top_and_bottom_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getPivotX", b"()F", false,
)

///|
/// Returns the pivot value for this display list on the X axis, in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getPivotX()>
pub fn RenderNode::pivot_x(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__pivot_x.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::pivot_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getPivotY", b"()F", false,
)

///|
/// Returns the pivot value for this display list on the Y axis, in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getPivotY()>
pub fn RenderNode::pivot_y(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__pivot_y.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::pivot_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__reset_pivot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"resetPivot", b"()Z", false,
)

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#resetPivot()>
pub fn RenderNode::reset_pivot(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__reset_pivot.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::reset_pivot_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getRight", b"()I", false,
)

///|
/// Gets the right position for the RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getRight()>
pub fn RenderNode::right(self : RenderNode) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__right.invoke_i32_0(self.0)
  value
}

///|
pub fn RenderNode::right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getRotationX", b"()F", false,
)

///|
/// Returns the rotation value for this display list around the X axis, in degrees.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getRotationX()>
pub fn RenderNode::rotation_x(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__rotation_x.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::rotation_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getRotationY", b"()F", false,
)

///|
/// Returns the rotation value for this display list around the Y axis, in degrees.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getRotationY()>
pub fn RenderNode::rotation_y(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__rotation_y.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::rotation_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__rotation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getRotationZ", b"()F", false,
)

///|
/// Returns the rotation value for this display list around the Z axis, in degrees.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getRotationZ()>
pub fn RenderNode::rotation_z(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__rotation_z.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::rotation_z_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getScaleX", b"()F", false,
)

///|
/// Returns the scale value for this display list on the X axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getScaleX()>
pub fn RenderNode::scale_x(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__scale_x.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::scale_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getScaleY", b"()F", false,
)

///|
/// Returns the scale value for this display list on the Y axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getScaleY()>
pub fn RenderNode::scale_y(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__scale_y.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::scale_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setAlpha", b"(F)Z", false,
)

///|
/// Sets the translucency level for the display list.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setAlpha(float)>
pub fn RenderNode::set_alpha(
  self : RenderNode,
  alpha : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_alpha.borrow_args(1)
  args.set_f32(0, alpha)
  let value = m_render_node__set_alpha.invoke_bool(self.0, args)
  m_render_node__set_alpha.release_args()
  value
}

///|
pub fn RenderNode::set_alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_ambient_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setAmbientShadowColor", b"(I)Z", false,
)

///|
/// Sets the color of the ambient shadow that is drawn when the RenderNode has a positive Z or elevation value and is drawn inside of a `Canvas#enableZ()` section.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setAmbientShadowColor(int)>
pub fn RenderNode::set_ambient_shadow_color(
  self : RenderNode,
  color : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__set_ambient_shadow_color.invoke_bool_i32(
    self.0,
    color,
  )
  value
}

///|
pub fn RenderNode::set_ambient_shadow_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_camera_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setCameraDistance", b"(F)Z", false,
)

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which RenderNodes are drawn) from the camera to this RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setCameraDistance(float)>
pub fn RenderNode::set_camera_distance(
  self : RenderNode,
  distance : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_camera_distance.borrow_args(1)
  args.set_f32(0, distance)
  let value = m_render_node__set_camera_distance.invoke_bool(self.0, args)
  m_render_node__set_camera_distance.release_args()
  value
}

///|
pub fn RenderNode::set_camera_distance_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_clip_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setClipRect", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Sets an additional clip on the RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setClipRect(android.graphics.Rect)>
pub fn[T : IsRect] RenderNode::set_clip_rect(
  self : RenderNode,
  rect : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let value = m_render_node__set_clip_rect.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn RenderNode::set_clip_rect_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_clip_to_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setClipToBounds", b"(Z)Z", false,
)

///|
/// Set whether the Render node should clip itself to its bounds.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setClipToBounds(boolean)>
pub fn RenderNode::set_clip_to_bounds(
  self : RenderNode,
  clip_to_bounds : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_clip_to_bounds.borrow_args(1)
  args.set_bool(0, clip_to_bounds)
  let value = m_render_node__set_clip_to_bounds.invoke_bool(self.0, args)
  m_render_node__set_clip_to_bounds.release_args()
  value
}

///|
pub fn RenderNode::set_clip_to_bounds_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_clip_to_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setClipToOutline", b"(Z)Z", false,
)

///|
/// Enables or disables clipping to the outline.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setClipToOutline(boolean)>
pub fn RenderNode::set_clip_to_outline(
  self : RenderNode,
  clip_to_outline : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_clip_to_outline.borrow_args(1)
  args.set_bool(0, clip_to_outline)
  let value = m_render_node__set_clip_to_outline.invoke_bool(self.0, args)
  m_render_node__set_clip_to_outline.release_args()
  value
}

///|
pub fn RenderNode::set_clip_to_outline_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setElevation", b"(F)Z", false,
)

///|
/// Sets the base elevation of this RenderNode in pixels
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setElevation(float)>
pub fn RenderNode::set_elevation(
  self : RenderNode,
  lift : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_elevation.borrow_args(1)
  args.set_f32(0, lift)
  let value = m_render_node__set_elevation.invoke_bool(self.0, args)
  m_render_node__set_elevation.release_args()
  value
}

///|
pub fn RenderNode::set_elevation_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_force_dark_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setForceDarkAllowed", b"(Z)Z", false,
)

///|
/// Sets whether or not to allow force dark to apply to this RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setForceDarkAllowed(boolean)>
pub fn RenderNode::set_force_dark_allowed(
  self : RenderNode,
  allow : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_force_dark_allowed.borrow_args(1)
  args.set_bool(0, allow)
  let value = m_render_node__set_force_dark_allowed.invoke_bool(self.0, args)
  m_render_node__set_force_dark_allowed.release_args()
  value
}

///|
pub fn RenderNode::set_force_dark_allowed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_has_overlapping_rendering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setHasOverlappingRendering", b"(Z)Z", false,
)

///|
/// Sets whether the display list renders content which overlaps.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setHasOverlappingRendering(boolean)>
pub fn RenderNode::set_has_overlapping_rendering(
  self : RenderNode,
  has_overlapping_rendering : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_has_overlapping_rendering.borrow_args(1)
  args.set_bool(0, has_overlapping_rendering)
  let value = m_render_node__set_has_overlapping_rendering.invoke_bool(
    self.0,
    args,
  )
  m_render_node__set_has_overlapping_rendering.release_args()
  value
}

///|
pub fn RenderNode::set_has_overlapping_rendering_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setOutline", b"(Landroid/graphics/Outline;)Z",
  false,
)

///|
/// Sets the outline, defining the shape that casts a shadow, and the path to be clipped if setClipToOutline is set.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setOutline(android.graphics.Outline)>
pub fn[T : IsOutline] RenderNode::set_outline(
  self : RenderNode,
  outline : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match outline {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_outline().as_jobject()
  }
  let value = m_render_node__set_outline.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn RenderNode::set_outline_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setPivotX", b"(F)Z", false,
)

///|
/// Sets the pivot value for the display list on the X axis
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setPivotX(float)>
pub fn RenderNode::set_pivot_x(
  self : RenderNode,
  pivot_x : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_pivot_x.borrow_args(1)
  args.set_f32(0, pivot_x)
  let value = m_render_node__set_pivot_x.invoke_bool(self.0, args)
  m_render_node__set_pivot_x.release_args()
  value
}

///|
pub fn RenderNode::set_pivot_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setPivotY", b"(F)Z", false,
)

///|
/// Sets the pivot value for the display list on the Y axis
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setPivotY(float)>
pub fn RenderNode::set_pivot_y(
  self : RenderNode,
  pivot_y : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_pivot_y.borrow_args(1)
  args.set_f32(0, pivot_y)
  let value = m_render_node__set_pivot_y.invoke_bool(self.0, args)
  m_render_node__set_pivot_y.release_args()
  value
}

///|
pub fn RenderNode::set_pivot_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setPosition", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Sets the position of the RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setPosition(android.graphics.Rect)>
pub fn[T : IsRect] RenderNode::set_position(
  self : RenderNode,
  position : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__set_position.invoke_bool_obj(
    self.0,
    position.as_rect().as_jobject(),
  )
  value
}

///|
pub fn RenderNode::set_position_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_position_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setPosition", b"(IIII)Z", false,
)

///|
/// Sets the position of the RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setPosition(int,%20int,%20int,%20int)>
pub fn RenderNode::set_position_int_int_int_int(
  self : RenderNode,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_position_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_render_node__set_position_int_int_int_int.invoke_bool(
    self.0,
    args,
  )
  m_render_node__set_position_int_int_int_int.release_args()
  value
}

///|
pub fn RenderNode::set_position_int_int_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_project_backwards : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setProjectBackwards", b"(Z)Z", false,
)

///|
/// Sets whether the RenderNode should be drawn immediately after the closest ancestor RenderNode containing a projection receiver.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setProjectBackwards(boolean)>
pub fn RenderNode::set_project_backwards(
  self : RenderNode,
  should_project : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_project_backwards.borrow_args(1)
  args.set_bool(0, should_project)
  let value = m_render_node__set_project_backwards.invoke_bool(self.0, args)
  m_render_node__set_project_backwards.release_args()
  value
}

///|
pub fn RenderNode::set_project_backwards_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_projection_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setProjectionReceiver", b"(Z)Z", false,
)

///|
/// Sets whether the RenderNode is a projection receiver.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setProjectionReceiver(boolean)>
pub fn RenderNode::set_projection_receiver(
  self : RenderNode,
  should_receive : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_projection_receiver.borrow_args(1)
  args.set_bool(0, should_receive)
  let value = m_render_node__set_projection_receiver.invoke_bool(self.0, args)
  m_render_node__set_projection_receiver.release_args()
  value
}

///|
pub fn RenderNode::set_projection_receiver_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_render_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setRenderEffect", b"(Landroid/graphics/RenderEffect;)Z",
  false,
)

///|
/// Configure the `android.graphics.RenderEffect` to apply to this RenderNode.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : IsRenderEffect] RenderNode::set_render_effect(
  self : RenderNode,
  render_effect : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match render_effect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_render_effect().as_jobject()
  }
  let value = m_render_node__set_render_effect.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn RenderNode::set_render_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_render_node__set_rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setRotationX", b"(F)Z", false,
)

///|
/// Sets the rotation value for the display list around the X axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setRotationX(float)>
pub fn RenderNode::set_rotation_x(
  self : RenderNode,
  rotation_x : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_rotation_x.borrow_args(1)
  args.set_f32(0, rotation_x)
  let value = m_render_node__set_rotation_x.invoke_bool(self.0, args)
  m_render_node__set_rotation_x.release_args()
  value
}

///|
pub fn RenderNode::set_rotation_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setRotationY", b"(F)Z", false,
)

///|
/// Sets the rotation value for the display list around the Y axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setRotationY(float)>
pub fn RenderNode::set_rotation_y(
  self : RenderNode,
  rotation_y : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_rotation_y.borrow_args(1)
  args.set_f32(0, rotation_y)
  let value = m_render_node__set_rotation_y.invoke_bool(self.0, args)
  m_render_node__set_rotation_y.release_args()
  value
}

///|
pub fn RenderNode::set_rotation_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_rotation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setRotationZ", b"(F)Z", false,
)

///|
/// Sets the rotation value for the display list around the Z axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setRotationZ(float)>
pub fn RenderNode::set_rotation_z(
  self : RenderNode,
  rotation : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_rotation_z.borrow_args(1)
  args.set_f32(0, rotation)
  let value = m_render_node__set_rotation_z.invoke_bool(self.0, args)
  m_render_node__set_rotation_z.release_args()
  value
}

///|
pub fn RenderNode::set_rotation_z_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setScaleX", b"(F)Z", false,
)

///|
/// Sets the scale value for the display list on the X axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setScaleX(float)>
pub fn RenderNode::set_scale_x(
  self : RenderNode,
  scale_x : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_scale_x.borrow_args(1)
  args.set_f32(0, scale_x)
  let value = m_render_node__set_scale_x.invoke_bool(self.0, args)
  m_render_node__set_scale_x.release_args()
  value
}

///|
pub fn RenderNode::set_scale_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setScaleY", b"(F)Z", false,
)

///|
/// Sets the scale value for the display list on the Y axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setScaleY(float)>
pub fn RenderNode::set_scale_y(
  self : RenderNode,
  scale_y : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_scale_y.borrow_args(1)
  args.set_f32(0, scale_y)
  let value = m_render_node__set_scale_y.invoke_bool(self.0, args)
  m_render_node__set_scale_y.release_args()
  value
}

///|
pub fn RenderNode::set_scale_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_spot_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setSpotShadowColor", b"(I)Z", false,
)

///|
/// Sets the color of the spot shadow that is drawn when the RenderNode has a positive Z or elevation value and is drawn inside of a `Canvas#enableZ()` section.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setSpotShadowColor(int)>
pub fn RenderNode::set_spot_shadow_color(
  self : RenderNode,
  color : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__set_spot_shadow_color.invoke_bool_i32(
    self.0,
    color,
  )
  value
}

///|
pub fn RenderNode::set_spot_shadow_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setTranslationX", b"(F)Z", false,
)

///|
/// Sets the translation value for the display list on the X axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setTranslationX(float)>
pub fn RenderNode::set_translation_x(
  self : RenderNode,
  translation_x : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_translation_x.borrow_args(1)
  args.set_f32(0, translation_x)
  let value = m_render_node__set_translation_x.invoke_bool(self.0, args)
  m_render_node__set_translation_x.release_args()
  value
}

///|
pub fn RenderNode::set_translation_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setTranslationY", b"(F)Z", false,
)

///|
/// Sets the translation value for the display list on the Y axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setTranslationY(float)>
pub fn RenderNode::set_translation_y(
  self : RenderNode,
  translation_y : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_translation_y.borrow_args(1)
  args.set_f32(0, translation_y)
  let value = m_render_node__set_translation_y.invoke_bool(self.0, args)
  m_render_node__set_translation_y.release_args()
  value
}

///|
pub fn RenderNode::set_translation_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setTranslationZ", b"(F)Z", false,
)

///|
/// Sets the translation value for the display list on the Z axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setTranslationZ(float)>
pub fn RenderNode::set_translation_z(
  self : RenderNode,
  translation_z : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_translation_z.borrow_args(1)
  args.set_f32(0, translation_z)
  let value = m_render_node__set_translation_z.invoke_bool(self.0, args)
  m_render_node__set_translation_z.release_args()
  value
}

///|
pub fn RenderNode::set_translation_z_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__set_use_compositing_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"setUseCompositingLayer", b"(ZLandroid/graphics/Paint;)Z",
  false,
)

///|
/// Controls whether or not to force this RenderNode to render to an intermediate buffer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#setUseCompositingLayer(boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] RenderNode::set_use_compositing_layer(
  self : RenderNode,
  force_to_layer : Bool,
  paint : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_render_node__set_use_compositing_layer.borrow_args(2)
  args.set_bool(0, force_to_layer)
  let held1 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_render_node__set_use_compositing_layer.invoke_bool(self.0, args)
  m_render_node__set_use_compositing_layer.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn RenderNode::set_use_compositing_layer_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__spot_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getSpotShadowColor", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getSpotShadowColor()>
pub fn RenderNode::spot_shadow_color(
  self : RenderNode,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__spot_shadow_color.invoke_i32_0(self.0)
  value
}

///|
pub fn RenderNode::spot_shadow_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getTop", b"()I", false,
)

///|
/// Gets the top position for the RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getTop()>
pub fn RenderNode::top(self : RenderNode) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__top.invoke_i32_0(self.0)
  value
}

///|
pub fn RenderNode::top_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getTranslationX", b"()F", false,
)

///|
/// Returns the translation value for this display list on the X axis, in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getTranslationX()>
pub fn RenderNode::translation_x(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__translation_x.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::translation_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getTranslationY", b"()F", false,
)

///|
/// Returns the translation value for this display list on the Y axis, in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getTranslationY()>
pub fn RenderNode::translation_y(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__translation_y.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::translation_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getTranslationZ", b"()F", false,
)

///|
/// Returns the translation value for this display list on the Z axis.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getTranslationZ()>
pub fn RenderNode::translation_z(
  self : RenderNode,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__translation_z.invoke_f32_0(self.0)
  value
}

///|
pub fn RenderNode::translation_z_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__unique_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getUniqueId", b"()J", false,
)

///|
/// Returns the unique ID that identifies this RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getUniqueId()>
pub fn RenderNode::unique_id(
  self : RenderNode,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__unique_id.invoke_i64_0(self.0)
  value
}

///|
pub fn RenderNode::unique_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__use_compositing_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getUseCompositingLayer", b"()Z", false,
)

///|
/// Gets whether or not a compositing layer is forced to be used.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getUseCompositingLayer()>
pub fn RenderNode::use_compositing_layer(
  self : RenderNode,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__use_compositing_layer.invoke_bool_0(self.0)
  value
}

///|
pub fn RenderNode::use_compositing_layer_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_render_node__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RenderNode", b"getWidth", b"()I", false,
)

///|
/// Gets the width of the RenderNode, which is the right - left.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RenderNode#getWidth()>
pub fn RenderNode::width(self : RenderNode) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_render_node__width.invoke_i32_0(self.0)
  value
}

///|
pub fn RenderNode::width_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderNode::cast(obj : T) -> RenderNode? {
  @JniRuntime.cast(obj.as_jobject())
}
