///|
/// Provides an interface to the root-Surface of a View Hierarchy or Window.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl>
/// java: android.view.AttachedSurfaceControl
pub struct AttachedSurfaceControl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AttachedSurfaceControl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AttachedSurfaceControl with fn from_jobject(
  obj,
) {
  AttachedSurfaceControl(obj)
}

///|
pub impl @JniRuntime.JavaObject for AttachedSurfaceControl with fn static_class_name() {
  Some(b"android/view/AttachedSurfaceControl")
}

///|
pub impl Eq for AttachedSurfaceControl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AttachedSurfaceControl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AttachedSurfaceControl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AttachedSurfaceControl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AttachedSurfaceControl with Eq::{equal, not_equal}

///|
pub extend AttachedSurfaceControl with Hash::{hash_combine, hash}

///|
pub extend AttachedSurfaceControl with Show::{output, to_string}

///|
pub impl @debug.Debug for AttachedSurfaceControl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AttachedSurfaceControl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AttachedSurfaceControl with @debug.Debug::{to_repr}

///|
pub(open) trait IsAttachedSurfaceControl {
  fn as_attached_surface_control(Self) -> AttachedSurfaceControl
}

///|
pub impl IsAttachedSurfaceControl for AttachedSurfaceControl with fn as_attached_surface_control(
  self,
) {
  self
}

///|
pub extend AttachedSurfaceControl with IsAttachedSurfaceControl::{
  as_attached_surface_control,
}

///|
pub impl @JavaLang.IsObject for AttachedSurfaceControl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AttachedSurfaceControl with @JavaLang.IsObject::{as_object}

///|
let m_attached_surface_control__add_on_buffer_transform_hint_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl", b"addOnBufferTransformHintChangedListener",
  b"(Landroid/view/AttachedSurfaceControl$OnBufferTransformHintChangedListener;)V",
  false,
)

///|
/// Registers a `OnBufferTransformHintChangedListener` to receive notifications about when the transform hint changes.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl#addOnBufferTransformHintChangedListener(android.view.AttachedSurfaceControl.OnBufferTransformHintChangedListener)>
pub fn[T : IsAttachedSurfaceControl_OnBufferTransformHintChangedListener] AttachedSurfaceControl::add_on_buffer_transform_hint_changed_listener(
  self : AttachedSurfaceControl,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  m_attached_surface_control__add_on_buffer_transform_hint_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_attached_surface_control_on_buffer_transform_hint_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn AttachedSurfaceControl::add_on_buffer_transform_hint_changed_listener_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_attached_surface_control__apply_transaction_on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl", b"applyTransactionOnDraw", b"(Landroid/view/SurfaceControl$Transaction;)Z",
  false,
)

///|
/// Consume the passed in transaction, and request the View hierarchy to apply it atomically with the next draw.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl#applyTransactionOnDraw(android.view.SurfaceControl.Transaction)>
pub fn[T : IsSurfaceControl_Transaction] AttachedSurfaceControl::apply_transaction_on_draw(
  self : AttachedSurfaceControl,
  t : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attached_surface_control__apply_transaction_on_draw.invoke_bool_obj(
    self.0,
    t.as_surface_control_transaction().as_jobject(),
  )
  value
}

///|
pub fn AttachedSurfaceControl::apply_transaction_on_draw_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attached_surface_control__buffer_transform_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl", b"getBufferTransformHint", b"()I", false,
)

///|
/// The transform hint can be used by a buffer producer to pre-rotate the rendering such that the final transformation in the system composer is identity.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl#getBufferTransformHint()>
pub fn AttachedSurfaceControl::buffer_transform_hint(
  self : AttachedSurfaceControl,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_attached_surface_control__buffer_transform_hint.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn AttachedSurfaceControl::buffer_transform_hint_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_attached_surface_control__build_reparent_transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl", b"buildReparentTransaction", b"(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;",
  false,
)

///|
/// Create a transaction which will reparent `child` to the View hierarchy root SurfaceControl.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl#buildReparentTransaction(android.view.SurfaceControl)>
pub fn[T : IsSurfaceControl] AttachedSurfaceControl::build_reparent_transaction(
  self : AttachedSurfaceControl,
  child : T,
) -> SurfaceControl_Transaction? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attached_surface_control__build_reparent_transaction.invoke_obj_obj(
    self.0,
    child.as_surface_control().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SurfaceControl_Transaction::from_jobject(obj))
  }
}

///|
pub fn AttachedSurfaceControl::build_reparent_transaction_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attached_surface_control__input_transfer_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl", b"getInputTransferToken", b"()Landroid/window/InputTransferToken;",
  false,
)

///|
/// Gets the token used for associating this `AttachedSurfaceControl` with an embedded `SurfaceControlViewHost` or `SurfaceControl`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl#getInputTransferToken()>
pub fn AttachedSurfaceControl::input_transfer_token(
  self : AttachedSurfaceControl,
) -> @AndroidWindow.InputTransferToken raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_attached_surface_control__input_transfer_token.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWindow.InputTransferToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWindow.InputTransferToken::from_jobject(obj)
  }
}

///|
pub fn AttachedSurfaceControl::input_transfer_token_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_attached_surface_control__remove_on_buffer_transform_hint_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl", b"removeOnBufferTransformHintChangedListener",
  b"(Landroid/view/AttachedSurfaceControl$OnBufferTransformHintChangedListener;)V",
  false,
)

///|
/// Unregisters a `OnBufferTransformHintChangedListener`.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl#removeOnBufferTransformHintChangedListener(android.view.AttachedSurfaceControl.OnBufferTransformHintChangedListener)>
pub fn[T : IsAttachedSurfaceControl_OnBufferTransformHintChangedListener] AttachedSurfaceControl::remove_on_buffer_transform_hint_changed_listener(
  self : AttachedSurfaceControl,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  m_attached_surface_control__remove_on_buffer_transform_hint_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_attached_surface_control_on_buffer_transform_hint_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn AttachedSurfaceControl::remove_on_buffer_transform_hint_changed_listener_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_attached_surface_control__set_child_bounding_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl", b"setChildBoundingInsets", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Set a crop region on all children parented to the layer represented by this AttachedSurfaceControl.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl#setChildBoundingInsets(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AttachedSurfaceControl::set_child_bounding_insets(
  self : AttachedSurfaceControl,
  insets : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_attached_surface_control__set_child_bounding_insets.invoke_void_obj(
    self.0,
    insets.as_rect().as_jobject(),
  )
}

///|
pub fn AttachedSurfaceControl::set_child_bounding_insets_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_attached_surface_control__set_touchable_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/AttachedSurfaceControl", b"setTouchableRegion", b"(Landroid/graphics/Region;)V",
  false,
)

///|
/// Sets the touchable region for this SurfaceControl, expressed in surface local coordinates.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/AttachedSurfaceControl#setTouchableRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] AttachedSurfaceControl::set_touchable_region(
  self : AttachedSurfaceControl,
  r : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match r {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_region().as_jobject()
  }
  m_attached_surface_control__set_touchable_region.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn AttachedSurfaceControl::set_touchable_region_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] AttachedSurfaceControl::cast(
  obj : T,
) -> AttachedSurfaceControl? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.AttachedSurfaceControl`.
pub fn AttachedSurfaceControl::implement(
  build_reparent_transaction? : (SurfaceControl) -> SurfaceControl_Transaction? raise?,
  apply_transaction_on_draw? : (SurfaceControl_Transaction) -> Bool raise?,
) -> AttachedSurfaceControl raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/AttachedSurfaceControl"],
    (__sig, __args) => {
      if __sig ==
        "buildReparentTransaction(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;" &&
        __args.length() >= 1 {
        match build_reparent_transaction {
          None => None
          Some(__cb) => {
            let __a0 : SurfaceControl = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                SurfaceControl::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => SurfaceControl::from_jobject(obj)
            }
            match __cb(__a0) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig ==
        "applyTransactionOnDraw(Landroid/view/SurfaceControl$Transaction;)Z" &&
        __args.length() >= 1 {
        match apply_transaction_on_draw {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : SurfaceControl_Transaction = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                SurfaceControl_Transaction::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => SurfaceControl_Transaction::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  AttachedSurfaceControl::from_jobject(__proxy)
}
