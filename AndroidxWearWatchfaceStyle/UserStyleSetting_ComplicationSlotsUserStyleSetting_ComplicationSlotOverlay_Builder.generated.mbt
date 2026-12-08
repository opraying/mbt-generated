///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay.Builder>
/// java: androidx.wear.watchface.style.UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder
pub struct UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn from_jobject(
  obj,
) {
  UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder(
    obj,
  )
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder",
  )
}

///|
pub impl Eq for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder {
  fn as_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder(
    Self,
  ) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder
}

///|
pub impl IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn as_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::{
  as_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder",
  b"build", b"()Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay.Builder#build()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::build(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder",
  b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay.Builder#Builder(int)>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::new(
  complication_slot_id : Int32,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder {
  let made = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__new.invoke_new_i32(
    complication_slot_id,
  )
  match made {
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_accessibility_traversal_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder",
  b"setAccessibilityTraversalIndex", b"(I)Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay.Builder#setAccessibilityTraversalIndex(int)>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::set_accessibility_traversal_index(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder,
  accessibility_traversal_index : Int32,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_accessibility_traversal_index.invoke_obj_i32(
    self.0,
    accessibility_traversal_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_complication_slot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder",
  b"setComplicationSlotBounds", b"(Landroidx/wear/watchface/complications/ComplicationSlotBounds;)Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay.Builder#setComplicationSlotBounds(androidx.wear.watchface.complications.ComplicationSlotBounds)>
pub fn[T : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::set_complication_slot_bounds(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder,
  complication_slot_bounds : T,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_complication_slot_bounds.invoke_obj_obj(
    self.0,
    complication_slot_bounds.as_complication_slot_bounds().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder",
  b"setEnabled", b"(Z)Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay.Builder#setEnabled(boolean)>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::set_enabled(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder,
  enabled : Bool,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder {
  let args = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_enabled.invoke_obj(
    self.0,
    args,
  )
  m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder",
  b"setNameResourceId", b"(I)Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay.Builder#setNameResourceId(int)>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::set_name_resource_id(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder,
  name_resource_id : Int32,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_name_resource_id.invoke_obj_i32(
    self.0,
    name_resource_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_screen_reader_name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder",
  b"setScreenReaderNameResourceId", b"(I)Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay.Builder#setScreenReaderNameResourceId(int)>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::set_screen_reader_name_resource_id(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder,
  screen_reader_name_resource_id : Int32,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay_builder__set_screen_reader_name_resource_id.invoke_obj_i32(
    self.0,
    screen_reader_name_resource_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder::cast(
  obj : T,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
