///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate>
/// java: androidx.wear.watchface.WatchFace$EditorDelegate
pub struct WatchFace_EditorDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFace_EditorDelegate with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_EditorDelegate with fn from_jobject(
  obj,
) {
  WatchFace_EditorDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_EditorDelegate with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFace$EditorDelegate")
}

///|
pub impl Eq for WatchFace_EditorDelegate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFace_EditorDelegate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFace_EditorDelegate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFace_EditorDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFace_EditorDelegate with Eq::{equal, not_equal}

///|
pub extend WatchFace_EditorDelegate with Hash::{hash_combine, hash}

///|
pub extend WatchFace_EditorDelegate with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFace_EditorDelegate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFace_EditorDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFace_EditorDelegate with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFace_EditorDelegate {
  fn as_watch_face_editor_delegate(Self) -> WatchFace_EditorDelegate
}

///|
pub impl IsWatchFace_EditorDelegate for WatchFace_EditorDelegate with fn as_watch_face_editor_delegate(
  self,
) {
  self
}

///|
pub extend WatchFace_EditorDelegate with IsWatchFace_EditorDelegate::{
  as_watch_face_editor_delegate,
}

///|
pub impl @JavaLang.IsObject for WatchFace_EditorDelegate with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFace_EditorDelegate with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_editor_delegate__background_thread_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getBackgroundThreadHandler",
  b"()Landroid/os/Handler;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getBackgroundThreadHandler()>
pub fn WatchFace_EditorDelegate::background_thread_handler(
  self : WatchFace_EditorDelegate,
) -> @AndroidOs.Handler {
  let value = m_watch_face_editor_delegate__background_thread_handler.invoke_obj_0(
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
let m_watch_face_editor_delegate__complication_denied_dialog_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getComplicationDeniedDialogIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getComplicationDeniedDialogIntent()>
pub fn WatchFace_EditorDelegate::complication_denied_dialog_intent(
  self : WatchFace_EditorDelegate,
) -> @AndroidContent.Intent? {
  let value = m_watch_face_editor_delegate__complication_denied_dialog_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_watch_face_editor_delegate__complication_rationale_dialog_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getComplicationRationaleDialogIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getComplicationRationaleDialogIntent()>
pub fn WatchFace_EditorDelegate::complication_rationale_dialog_intent(
  self : WatchFace_EditorDelegate,
) -> @AndroidContent.Intent? {
  let value = m_watch_face_editor_delegate__complication_rationale_dialog_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_watch_face_editor_delegate__complication_slots_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getComplicationSlotsManager",
  b"()Landroidx/wear/watchface/ComplicationSlotsManager;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getComplicationSlotsManager()>
pub fn WatchFace_EditorDelegate::complication_slots_manager(
  self : WatchFace_EditorDelegate,
) -> ComplicationSlotsManager {
  let value = m_watch_face_editor_delegate__complication_slots_manager.invoke_obj_0(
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
let m_watch_face_editor_delegate__editor_obscures_watch_face : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getEditorObscuresWatchFace",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getEditorObscuresWatchFace()>
pub fn WatchFace_EditorDelegate::editor_obscures_watch_face(
  self : WatchFace_EditorDelegate,
) -> Bool {
  let value = m_watch_face_editor_delegate__editor_obscures_watch_face.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_watch_face_editor_delegate__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#onDestroy()>
pub fn WatchFace_EditorDelegate::on_destroy(
  self : WatchFace_EditorDelegate,
) -> Unit {
  m_watch_face_editor_delegate__on_destroy.invoke_void_0(self.0)
}

///|
let m_watch_face_editor_delegate__preview_reference_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getPreviewReferenceInstant",
  b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getPreviewReferenceInstant()>
pub fn WatchFace_EditorDelegate::preview_reference_instant(
  self : WatchFace_EditorDelegate,
) -> @JavaTime.Instant {
  let value = m_watch_face_editor_delegate__preview_reference_instant.invoke_obj_0(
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
let m_watch_face_editor_delegate__render_watch_face_to_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"renderWatchFaceToBitmap",
  b"(Landroidx/wear/watchface/RenderParameters;Ljava/time/Instant;Ljava/util/Map;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/RenderParameters;Ljava/time/Instant;Ljava/util/Map<Ljava/lang/Integer;+Landroidx/wear/watchface/complications/data/ComplicationData;>;)Landroid/graphics/Bitmap;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#renderWatchFaceToBitmap(androidx.wear.watchface.RenderParameters,%20java.time.Instant,%20java.util.Map)>
pub fn[T0 : IsRenderParameters, T1 : @JavaTime.IsInstant, T2 : @JavaUtil.IsMap] WatchFace_EditorDelegate::render_watch_face_to_bitmap(
  self : WatchFace_EditorDelegate,
  renderParameters : T0,
  instant : T1,
  slotIdToComplicationData : T2?,
) -> @AndroidGraphics.Bitmap {
  let args = m_watch_face_editor_delegate__render_watch_face_to_bitmap.borrow_args(
    3,
  )
  let held0 = renderParameters.as_render_parameters().as_jobject()
  args.set_obj(0, held0)
  let held1 = instant.as_instant().as_jobject()
  args.set_obj(1, held1)
  let held2 = match slotIdToComplicationData {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_watch_face_editor_delegate__render_watch_face_to_bitmap.invoke_obj(
    self.0,
    args,
  )
  m_watch_face_editor_delegate__render_watch_face_to_bitmap.release_args()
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
let m_watch_face_editor_delegate__screen_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getScreenBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getScreenBounds()>
pub fn WatchFace_EditorDelegate::screen_bounds(
  self : WatchFace_EditorDelegate,
) -> @AndroidGraphics.Rect {
  let value = m_watch_face_editor_delegate__screen_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_watch_face_editor_delegate__set_complication_slot_config_extras_change_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"setComplicationSlotConfigExtrasChangeCallback",
  b"(Landroidx/wear/watchface/WatchFace$ComplicationSlotConfigExtrasChangeCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#setComplicationSlotConfigExtrasChangeCallback(androidx.wear.watchface.WatchFace.ComplicationSlotConfigExtrasChangeCallback)>
pub fn[T : IsWatchFace_ComplicationSlotConfigExtrasChangeCallback] WatchFace_EditorDelegate::set_complication_slot_config_extras_change_callback(
  self : WatchFace_EditorDelegate,
  callback : T?,
) -> Unit {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_watch_face_complication_slot_config_extras_change_callback()
      .as_jobject()
  }
  m_watch_face_editor_delegate__set_complication_slot_config_extras_change_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_editor_delegate__set_editor_obscures_watch_face : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"setEditorObscuresWatchFace",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#setEditorObscuresWatchFace(boolean)>
pub fn WatchFace_EditorDelegate::set_editor_obscures_watch_face(
  self : WatchFace_EditorDelegate,
  value : Bool,
) -> Unit {
  m_watch_face_editor_delegate__set_editor_obscures_watch_face.invoke_void_bool(
    self.0,
    value,
  )
}

///|
let m_watch_face_editor_delegate__set_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"setUserStyle", b"(Landroidx/wear/watchface/style/UserStyle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#setUserStyle(androidx.wear.watchface.style.UserStyle)>
pub fn[T : @AndroidxWearWatchfaceStyle.IsUserStyle] WatchFace_EditorDelegate::set_user_style(
  self : WatchFace_EditorDelegate,
  value : T,
) -> Unit {
  m_watch_face_editor_delegate__set_user_style.invoke_void_obj(
    self.0,
    value.as_user_style().as_jobject(),
  )
}

///|
let m_watch_face_editor_delegate__user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getUserStyle", b"()Landroidx/wear/watchface/style/UserStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getUserStyle()>
pub fn WatchFace_EditorDelegate::user_style(
  self : WatchFace_EditorDelegate,
) -> @AndroidxWearWatchfaceStyle.UserStyle {
  let value = m_watch_face_editor_delegate__user_style.invoke_obj_0(self.0)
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
let m_watch_face_editor_delegate__user_style_schema : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$EditorDelegate", b"getUserStyleSchema", b"()Landroidx/wear/watchface/style/UserStyleSchema;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.EditorDelegate#getUserStyleSchema()>
pub fn WatchFace_EditorDelegate::user_style_schema(
  self : WatchFace_EditorDelegate,
) -> @AndroidxWearWatchfaceStyle.UserStyleSchema {
  let value = m_watch_face_editor_delegate__user_style_schema.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] WatchFace_EditorDelegate::cast(
  obj : T,
) -> WatchFace_EditorDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}
