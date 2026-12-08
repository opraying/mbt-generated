///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate>
/// java: androidx.wear.watchface.WatchFaceImpl$WFEditorDelegate
pub struct WatchFaceImpl_WFEditorDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceImpl_WFEditorDelegate with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceImpl_WFEditorDelegate with fn from_jobject(
  obj,
) {
  WatchFaceImpl_WFEditorDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceImpl_WFEditorDelegate with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate")
}

///|
pub impl Eq for WatchFaceImpl_WFEditorDelegate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceImpl_WFEditorDelegate with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceImpl_WFEditorDelegate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceImpl_WFEditorDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceImpl_WFEditorDelegate with Eq::{equal, not_equal}

///|
pub extend WatchFaceImpl_WFEditorDelegate with Hash::{hash_combine, hash}

///|
pub extend WatchFaceImpl_WFEditorDelegate with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceImpl_WFEditorDelegate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceImpl_WFEditorDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceImpl_WFEditorDelegate with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceImpl_WFEditorDelegate {
  fn as_watch_face_impl_wf_editor_delegate(Self) -> WatchFaceImpl_WFEditorDelegate
}

///|
pub impl IsWatchFaceImpl_WFEditorDelegate for WatchFaceImpl_WFEditorDelegate with fn as_watch_face_impl_wf_editor_delegate(
  self,
) {
  self
}

///|
pub extend WatchFaceImpl_WFEditorDelegate with IsWatchFaceImpl_WFEditorDelegate::{
  as_watch_face_impl_wf_editor_delegate,
}

///|
pub impl IsWatchFace_EditorDelegate for WatchFaceImpl_WFEditorDelegate with fn as_watch_face_editor_delegate(
  self,
) {
  WatchFace_EditorDelegate::from_jobject(self.0)
}

///|
pub extend WatchFaceImpl_WFEditorDelegate with IsWatchFace_EditorDelegate::{
  as_watch_face_editor_delegate,
}

///|
pub impl @JavaLang.IsObject for WatchFaceImpl_WFEditorDelegate with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceImpl_WFEditorDelegate with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_impl_wf_editor_delegate__background_thread_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getBackgroundThreadHandler",
  b"()Landroid/os/Handler;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getBackgroundThreadHandler()>
pub fn WatchFaceImpl_WFEditorDelegate::background_thread_handler(
  self : WatchFaceImpl_WFEditorDelegate,
) -> @AndroidOs.Handler {
  let value = m_watch_face_impl_wf_editor_delegate__background_thread_handler.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Handler::from_jobject(obj)
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__complication_denied_dialog_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getComplicationDeniedDialogIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getComplicationDeniedDialogIntent()>
pub fn WatchFaceImpl_WFEditorDelegate::complication_denied_dialog_intent(
  self : WatchFaceImpl_WFEditorDelegate,
) -> @AndroidContent.Intent? {
  let value = m_watch_face_impl_wf_editor_delegate__complication_denied_dialog_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__complication_rationale_dialog_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getComplicationRationaleDialogIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getComplicationRationaleDialogIntent()>
pub fn WatchFaceImpl_WFEditorDelegate::complication_rationale_dialog_intent(
  self : WatchFaceImpl_WFEditorDelegate,
) -> @AndroidContent.Intent? {
  let value = m_watch_face_impl_wf_editor_delegate__complication_rationale_dialog_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__complication_slots_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getComplicationSlotsManager",
  b"()Landroidx/wear/watchface/ComplicationSlotsManager;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getComplicationSlotsManager()>
pub fn WatchFaceImpl_WFEditorDelegate::complication_slots_manager(
  self : WatchFaceImpl_WFEditorDelegate,
) -> ComplicationSlotsManager {
  let value = m_watch_face_impl_wf_editor_delegate__complication_slots_manager.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlotsManager::from_jobject(obj)
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__editor_obscures_watch_face : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getEditorObscuresWatchFace",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getEditorObscuresWatchFace()>
pub fn WatchFaceImpl_WFEditorDelegate::editor_obscures_watch_face(
  self : WatchFaceImpl_WFEditorDelegate,
) -> Bool {
  let value = m_watch_face_impl_wf_editor_delegate__editor_obscures_watch_face.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_watch_face_impl_wf_editor_delegate__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"<init>", b"(Landroidx/wear/watchface/WatchFaceImpl;Landroidx/wear/watchface/control/HeadlessWatchFaceImpl;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/control/HeadlessWatchFaceImpl;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#WFEditorDelegate(androidx.wear.watchface.WatchFaceImpl,%20androidx.wear.watchface.control.HeadlessWatchFaceImpl)>
pub fn[
  T0 : IsWatchFaceImpl,
  T1 : @AndroidxWearWatchfaceControl.IsHeadlessWatchFaceImpl,
] WatchFaceImpl_WFEditorDelegate::new(
  arg0 : T0?,
  headless_watch_face_impl : T1,
) -> WatchFaceImpl_WFEditorDelegate {
  let args = m_watch_face_impl_wf_editor_delegate__new.borrow_args(2)
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_watch_face_impl().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = headless_watch_face_impl
    .as_headless_watch_face_impl()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_watch_face_impl_wf_editor_delegate__new.invoke_new(args)
  m_watch_face_impl_wf_editor_delegate__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WatchFaceImpl_WFEditorDelegate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFaceImpl_WFEditorDelegate::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"onDestroy", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#onDestroy()>
pub fn WatchFaceImpl_WFEditorDelegate::on_destroy(
  self : WatchFaceImpl_WFEditorDelegate,
) -> Unit {
  m_watch_face_impl_wf_editor_delegate__on_destroy.invoke_void_0(self.0)
}

///|
let m_watch_face_impl_wf_editor_delegate__preview_reference_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getPreviewReferenceInstant",
  b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getPreviewReferenceInstant()>
pub fn WatchFaceImpl_WFEditorDelegate::preview_reference_instant(
  self : WatchFaceImpl_WFEditorDelegate,
) -> @JavaTime.Instant {
  let value = m_watch_face_impl_wf_editor_delegate__preview_reference_instant.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__render_watch_face_to_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"renderWatchFaceToBitmap",
  b"(Landroidx/wear/watchface/RenderParameters;Ljava/time/Instant;Ljava/util/Map;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/RenderParameters;Ljava/time/Instant;Ljava/util/Map<Ljava/lang/Integer;+Landroidx/wear/watchface/complications/data/ComplicationData;>;)Landroid/graphics/Bitmap;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#renderWatchFaceToBitmap(androidx.wear.watchface.RenderParameters,%20java.time.Instant,%20java.util.Map)>
pub fn[T0 : IsRenderParameters, T1 : @JavaTime.IsInstant, T2 : @JavaUtil.IsMap] WatchFaceImpl_WFEditorDelegate::render_watch_face_to_bitmap(
  self : WatchFaceImpl_WFEditorDelegate,
  render_parameters : T0,
  instant : T1,
  slot_id_to_complication_data : T2?,
) -> @AndroidGraphics.Bitmap {
  let args = m_watch_face_impl_wf_editor_delegate__render_watch_face_to_bitmap.borrow_args(
    3,
  )
  let held0 = render_parameters.as_render_parameters().as_jobject()
  args.set_obj(0, held0)
  let held1 = instant.as_instant().as_jobject()
  args.set_obj(1, held1)
  let held2 = match slot_id_to_complication_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_watch_face_impl_wf_editor_delegate__render_watch_face_to_bitmap.invoke_obj(
    self.0,
    args,
  )
  m_watch_face_impl_wf_editor_delegate__render_watch_face_to_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__screen_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getScreenBounds",
  b"()Landroid/graphics/Rect;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getScreenBounds()>
pub fn WatchFaceImpl_WFEditorDelegate::screen_bounds(
  self : WatchFaceImpl_WFEditorDelegate,
) -> @AndroidGraphics.Rect {
  let value = m_watch_face_impl_wf_editor_delegate__screen_bounds.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__set_complication_slot_config_extras_change_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"setComplicationSlotConfigExtrasChangeCallback",
  b"(Landroidx/wear/watchface/WatchFace$ComplicationSlotConfigExtrasChangeCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#setComplicationSlotConfigExtrasChangeCallback(androidx.wear.watchface.WatchFace.ComplicationSlotConfigExtrasChangeCallback)>
pub fn[T : IsWatchFace_ComplicationSlotConfigExtrasChangeCallback] WatchFaceImpl_WFEditorDelegate::set_complication_slot_config_extras_change_callback(
  self : WatchFaceImpl_WFEditorDelegate,
  callback : T?,
) -> Unit {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_watch_face_complication_slot_config_extras_change_callback()
      .as_jobject()
  }
  m_watch_face_impl_wf_editor_delegate__set_complication_slot_config_extras_change_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_impl_wf_editor_delegate__set_editor_obscures_watch_face : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"setEditorObscuresWatchFace",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#setEditorObscuresWatchFace(boolean)>
pub fn WatchFaceImpl_WFEditorDelegate::set_editor_obscures_watch_face(
  self : WatchFaceImpl_WFEditorDelegate,
  value : Bool,
) -> Unit {
  m_watch_face_impl_wf_editor_delegate__set_editor_obscures_watch_face.invoke_void_bool(
    self.0,
    value,
  )
}

///|
let m_watch_face_impl_wf_editor_delegate__set_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"setUserStyle", b"(Landroidx/wear/watchface/style/UserStyle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#setUserStyle(androidx.wear.watchface.style.UserStyle)>
pub fn[T : @AndroidxWearWatchfaceStyle.IsUserStyle] WatchFaceImpl_WFEditorDelegate::set_user_style(
  self : WatchFaceImpl_WFEditorDelegate,
  value : T,
) -> Unit {
  m_watch_face_impl_wf_editor_delegate__set_user_style.invoke_void_obj(
    self.0,
    value.as_user_style().as_jobject(),
  )
}

///|
let m_watch_face_impl_wf_editor_delegate__user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getUserStyle", b"()Landroidx/wear/watchface/style/UserStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getUserStyle()>
pub fn WatchFaceImpl_WFEditorDelegate::user_style(
  self : WatchFaceImpl_WFEditorDelegate,
) -> @AndroidxWearWatchfaceStyle.UserStyle {
  let value = m_watch_face_impl_wf_editor_delegate__user_style.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.UserStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearWatchfaceStyle.UserStyle::from_jobject(obj)
  }
}

///|
let m_watch_face_impl_wf_editor_delegate__user_style_schema : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl$WFEditorDelegate", b"getUserStyleSchema",
  b"()Landroidx/wear/watchface/style/UserStyleSchema;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl.WFEditorDelegate#getUserStyleSchema()>
pub fn WatchFaceImpl_WFEditorDelegate::user_style_schema(
  self : WatchFaceImpl_WFEditorDelegate,
) -> @AndroidxWearWatchfaceStyle.UserStyleSchema {
  let value = m_watch_face_impl_wf_editor_delegate__user_style_schema.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.UserStyleSchema::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearWatchfaceStyle.UserStyleSchema::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceImpl_WFEditorDelegate::cast(
  obj : T,
) -> WatchFaceImpl_WFEditorDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}
