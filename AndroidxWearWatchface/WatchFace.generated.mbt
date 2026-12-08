///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace>
/// java: androidx.wear.watchface.WatchFace
pub struct WatchFace(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFace with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFace with fn from_jobject(obj) {
  WatchFace(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFace with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFace")
}

///|
pub impl Eq for WatchFace with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFace with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFace with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFace with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFace with Eq::{equal, not_equal}

///|
pub extend WatchFace with Hash::{hash_combine, hash}

///|
pub extend WatchFace with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFace with fn to_repr(self) {
  @debug.Repr::opaque_("WatchFace", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WatchFace with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFace {
  fn as_watch_face(Self) -> WatchFace
}

///|
pub impl IsWatchFace for WatchFace with fn as_watch_face(self) {
  self
}

///|
pub extend WatchFace with IsWatchFace::{as_watch_face}

///|
pub impl @JavaLang.IsObject for WatchFace with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFace with @JavaLang.IsObject::{as_object}

///|
let f_watch_face__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/WatchFace", b"Companion", b"Landroidx/wear/watchface/WatchFace$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#Companion>
pub fn WatchFace::get_companion() -> WatchFace_Companion {
  match f_watch_face__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFace_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFace_Companion::from_jobject(obj)
  }
}

///|
let m_watch_face__clear_all_editor_delegates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"clearAllEditorDelegates", b"()V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#clearAllEditorDelegates()>
pub fn WatchFace::clear_all_editor_delegates() -> Unit {
  m_watch_face__clear_all_editor_delegates.invoke_static_void_0()
}

///|
let m_watch_face__get_or_create_editor_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"getOrCreateEditorDelegate", b"(Landroid/content/ComponentName;)Lkotlinx/coroutines/CompletableDeferred;",
  true,
)

///|
/// signature: (Landroid/content/ComponentName;)Lkotlinx/coroutines/CompletableDeferred<Landroidx/wear/watchface/WatchFace$EditorDelegate;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#getOrCreateEditorDelegate(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] WatchFace::get_or_create_editor_delegate(
  component_name : T,
) -> @KotlinxCoroutines.CompletableDeferred[WatchFace_EditorDelegate] {
  let value = m_watch_face__get_or_create_editor_delegate.invoke_static_obj_obj(
    component_name.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.CompletableDeferred::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutines.CompletableDeferred::from_jobject(obj)
  }
}

///|
let m_watch_face__is_legacy_watch_face_overlay_style_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"isLegacyWatchFaceOverlayStyleSupported",
  b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#isLegacyWatchFaceOverlayStyleSupported()>
pub fn WatchFace::is_legacy_watch_face_overlay_style_supported() -> Bool {
  let value = m_watch_face__is_legacy_watch_face_overlay_style_supported.invoke_static_bool_0()
  value
}

///|
let m_watch_face__legacy_watch_face_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"getLegacyWatchFaceStyle", b"()Landroidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#getLegacyWatchFaceStyle()>
pub fn WatchFace::legacy_watch_face_style(
  self : WatchFace,
) -> WatchFace_LegacyWatchFaceOverlayStyle {
  let value = m_watch_face__legacy_watch_face_style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFace_LegacyWatchFaceOverlayStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WatchFace_LegacyWatchFaceOverlayStyle::from_jobject(obj)
  }
}

///|
let m_watch_face__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"<init>", b"(ILandroidx/wear/watchface/Renderer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#WatchFace(int,%20androidx.wear.watchface.Renderer)>
pub fn[T : IsRenderer] WatchFace::new(
  watch_face_type : Int32,
  renderer : T,
) -> WatchFace {
  let args = m_watch_face__new.borrow_args(2)
  args.set_i32(0, watch_face_type)
  let held1 = renderer.as_renderer().as_jobject()
  args.set_obj(1, held1)
  let made = m_watch_face__new.invoke_new(args)
  m_watch_face__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WatchFace::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFace::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face__overlay_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"getOverlayStyle", b"()Landroidx/wear/watchface/WatchFace$OverlayStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#getOverlayStyle()>
pub fn WatchFace::overlay_style(self : WatchFace) -> WatchFace_OverlayStyle {
  let value = m_watch_face__overlay_style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFace_OverlayStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFace_OverlayStyle::from_jobject(obj)
  }
}

///|
let m_watch_face__override_preview_reference_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"getOverridePreviewReferenceInstant", b"()Ljava/time/Instant;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#getOverridePreviewReferenceInstant()>
pub fn WatchFace::override_preview_reference_instant(
  self : WatchFace,
) -> @JavaTime.Instant? {
  let value = m_watch_face__override_preview_reference_instant.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaTime.Instant::from_jobject(obj))
  }
}

///|
let m_watch_face__register_editor_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"registerEditorDelegate", b"(Landroid/content/ComponentName;Landroidx/wear/watchface/WatchFace$EditorDelegate;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#registerEditorDelegate(android.content.ComponentName,%20androidx.wear.watchface.WatchFace.EditorDelegate)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : IsWatchFace_EditorDelegate] WatchFace::register_editor_delegate(
  component_name : T0,
  editor_delegate : T1,
) -> Unit {
  let args = m_watch_face__register_editor_delegate.borrow_args(2)
  let held0 = component_name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = editor_delegate.as_watch_face_editor_delegate().as_jobject()
  args.set_obj(1, held1)
  m_watch_face__register_editor_delegate.invoke_static_void(args)
  m_watch_face__register_editor_delegate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_watch_face__renderer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"getRenderer", b"()Landroidx/wear/watchface/Renderer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#getRenderer()>
pub fn WatchFace::renderer(self : WatchFace) -> Renderer {
  let value = m_watch_face__renderer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Renderer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Renderer::from_jobject(obj)
  }
}

///|
let m_watch_face__set_complication_denied_dialog_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"setComplicationDeniedDialogIntent", b"(Landroid/content/Intent;)Landroidx/wear/watchface/WatchFace;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#setComplicationDeniedDialogIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFace::set_complication_denied_dialog_intent(
  self : WatchFace,
  complication_denied_dialog_intent : T?,
) -> WatchFace {
  let held0 = match complication_denied_dialog_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_watch_face__set_complication_denied_dialog_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFace::from_jobject(obj)
  }
}

///|
let m_watch_face__set_complication_rationale_dialog_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"setComplicationRationaleDialogIntent",
  b"(Landroid/content/Intent;)Landroidx/wear/watchface/WatchFace;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#setComplicationRationaleDialogIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFace::set_complication_rationale_dialog_intent(
  self : WatchFace,
  complication_rationale_dialog_intent : T?,
) -> WatchFace {
  let held0 = match complication_rationale_dialog_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_watch_face__set_complication_rationale_dialog_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFace::from_jobject(obj)
  }
}

///|
let m_watch_face__set_legacy_watch_face_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"setLegacyWatchFaceStyle", b"(Landroidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle;)Landroidx/wear/watchface/WatchFace;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#setLegacyWatchFaceStyle(androidx.wear.watchface.WatchFace.LegacyWatchFaceOverlayStyle)>
pub fn[T : IsWatchFace_LegacyWatchFaceOverlayStyle] WatchFace::set_legacy_watch_face_style(
  self : WatchFace,
  legacy_watch_face_style : T,
) -> WatchFace {
  let value = m_watch_face__set_legacy_watch_face_style.invoke_obj_obj(
    self.0,
    legacy_watch_face_style
    .as_watch_face_legacy_watch_face_overlay_style()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFace::from_jobject(obj)
  }
}

///|
let m_watch_face__set_overlay_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"setOverlayStyle", b"(Landroidx/wear/watchface/WatchFace$OverlayStyle;)Landroidx/wear/watchface/WatchFace;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#setOverlayStyle(androidx.wear.watchface.WatchFace.OverlayStyle)>
pub fn[T : IsWatchFace_OverlayStyle] WatchFace::set_overlay_style(
  self : WatchFace,
  watch_face_overlay_style : T,
) -> WatchFace {
  let value = m_watch_face__set_overlay_style.invoke_obj_obj(
    self.0,
    watch_face_overlay_style.as_watch_face_overlay_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFace::from_jobject(obj)
  }
}

///|
let m_watch_face__set_override_preview_reference_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"setOverridePreviewReferenceInstant", b"(Ljava/time/Instant;)Landroidx/wear/watchface/WatchFace;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#setOverridePreviewReferenceInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] WatchFace::set_override_preview_reference_instant(
  self : WatchFace,
  preview_reference_time_millis : T,
) -> WatchFace {
  let value = m_watch_face__set_override_preview_reference_instant.invoke_obj_obj(
    self.0,
    preview_reference_time_millis.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFace::from_jobject(obj)
  }
}

///|
let m_watch_face__set_tap_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"setTapListener", b"(Landroidx/wear/watchface/WatchFace$TapListener;)Landroidx/wear/watchface/WatchFace;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#setTapListener(androidx.wear.watchface.WatchFace.TapListener)>
pub fn[T : IsWatchFace_TapListener] WatchFace::set_tap_listener(
  self : WatchFace,
  tap_listener : T?,
) -> WatchFace {
  let held0 = match tap_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_watch_face_tap_listener().as_jobject()
  }
  let value = m_watch_face__set_tap_listener.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFace::from_jobject(obj)
  }
}

///|
let m_watch_face__set_watch_face_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"setWatchFaceType", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#setWatchFaceType(int)>
pub fn WatchFace::set_watch_face_type(self : WatchFace, arg0 : Int32) -> Unit {
  m_watch_face__set_watch_face_type.invoke_void_i32(self.0, arg0)
}

///|
let m_watch_face__watch_face_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace", b"getWatchFaceType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace#getWatchFaceType()>
pub fn WatchFace::watch_face_type(self : WatchFace) -> Int32 {
  let value = m_watch_face__watch_face_type.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFace::cast(obj : T) -> WatchFace? {
  @JniRuntime.cast(obj.as_jobject())
}
