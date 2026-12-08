///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay>
/// java: androidx.wear.watchface.style.UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay
pub struct UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn from_jobject(
  obj,
) {
  UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay(
    obj,
  )
}

///|
pub impl @JniRuntime.JavaObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  )
}

///|
pub impl Eq for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with Eq::{
  equal,
  not_equal,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay {
  fn as_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay(
    Self,
  ) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay
}

///|
pub impl IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn as_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay(
  self,
) {
  self
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with IsUserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::{
  as_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay,
}

///|
pub impl @JavaLang.IsObject for UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay with @JavaLang.IsObject::{
  as_object,
}

///|
let f_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"Companion", b"Landroidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#Companion>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::get_companion() -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Companion {
  match
    f_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay_Companion::from_jobject(
        obj,
      )
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__accessibility_traversal_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"getAccessibilityTraversalIndex", b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#getAccessibilityTraversalIndex()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::accessibility_traversal_index(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
) -> @JavaLang.Integer? {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__accessibility_traversal_index.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__complication_slot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"getComplicationSlotBounds", b"()Landroidx/wear/watchface/complications/ComplicationSlotBounds;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#getComplicationSlotBounds()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::complication_slot_bounds(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
) -> @AndroidxWearWatchfaceComplications.ComplicationSlotBounds? {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__complication_slot_bounds.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearWatchfaceComplications.ComplicationSlotBounds::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__complication_slot_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"getComplicationSlotId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#getComplicationSlotId()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::complication_slot_id(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
) -> Int32 {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__complication_slot_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::equals(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#hashCode()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::hash_code(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
) -> Int32 {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"isEnabled", b"()Ljava/lang/Boolean;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#isEnabled()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::is_enabled(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
) -> @JavaLang.Boolean? {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__is_enabled.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Boolean::from_jobject(obj))
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"getNameResourceId", b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#getNameResourceId()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::name_resource_id(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
) -> @JavaLang.Integer? {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__name_resource_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"<init>", b"(Landroidx/wear/watchface/style/data/ComplicationOverlayWireFormat;Ljava/util/Map;Ljava/lang/Integer;Ljava/lang/Integer;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/data/ComplicationOverlayWireFormat;Ljava/util/Map<Ljava/lang/Integer;+Landroid/graphics/RectF;>;Ljava/lang/Integer;Ljava/lang/Integer;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#ComplicationSlotOverlay(androidx.wear.watchface.style.data.ComplicationOverlayWireFormat,%20java.util.Map,%20java.lang.Integer,%20java.lang.Integer)>
pub fn[
  T0 : @AndroidxWearWatchfaceStyleData.IsComplicationOverlayWireFormat,
  T1 : @JavaUtil.IsMap,
  T2 : @JavaLang.IsInteger,
  T3 : @JavaLang.IsInteger,
] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::new(
  wire_format : T0,
  per_complication_type_margins : T1?,
  name_resource_id : T2?,
  screen_reader_name_resource_id : T3?,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay {
  let args = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new.borrow_args(
    4,
  )
  let held0 = wire_format.as_complication_overlay_wire_format().as_jobject()
  args.set_obj(0, held0)
  let held1 = match per_complication_type_margins {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match screen_reader_name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new.invoke_new(
    args,
  )
  m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new_int_boolean_complication_slot_bounds_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"<init>", b"(ILjava/lang/Boolean;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Ljava/lang/Integer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#ComplicationSlotOverlay(int,%20java.lang.Boolean,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20java.lang.Integer)>
pub fn[
  T1 : @JavaLang.IsBoolean,
  T2 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T3 : @JavaLang.IsInteger,
] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::new_int_boolean_complication_slot_bounds_integer(
  complication_slot_id : Int32,
  enabled : T1?,
  complication_slot_bounds : T2?,
  accessibility_traversal_index : T3?,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay {
  let args = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new_int_boolean_complication_slot_bounds_integer.borrow_args(
    4,
  )
  args.set_i32(0, complication_slot_id)
  let held1 = match enabled {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_boolean().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match complication_slot_bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_slot_bounds().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match accessibility_traversal_index {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new_int_boolean_complication_slot_bounds_integer.invoke_new(
    args,
  )
  m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new_int_boolean_complication_slot_bounds_integer.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new_int_boolean_complication_slot_bounds_integer_integer_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"<init>", b"(ILjava/lang/Boolean;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#ComplicationSlotOverlay(int,%20java.lang.Boolean,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20java.lang.Integer,%20java.lang.Integer,%20java.lang.Integer)>
pub fn[
  T1 : @JavaLang.IsBoolean,
  T2 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T3 : @JavaLang.IsInteger,
  T4 : @JavaLang.IsInteger,
  T5 : @JavaLang.IsInteger,
] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::new_int_boolean_complication_slot_bounds_integer_integer_integer(
  complication_slot_id : Int32,
  enabled : T1?,
  complication_slot_bounds : T2?,
  accessibility_traversal_index : T3?,
  name_resource_id : T4?,
  screen_reader_name_resource_id : T5?,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay {
  let args = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new_int_boolean_complication_slot_bounds_integer_integer_integer.borrow_args(
    6,
  )
  args.set_i32(0, complication_slot_id)
  let held1 = match enabled {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_boolean().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match complication_slot_bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_slot_bounds().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match accessibility_traversal_index {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match screen_reader_name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(5, held5)
  let made = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new_int_boolean_complication_slot_bounds_integer_integer_integer.invoke_new(
    args,
  )
  m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__new_int_boolean_complication_slot_bounds_integer_integer_integer.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) =>
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__screen_reader_name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"getScreenReaderNameResourceId", b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#getScreenReaderNameResourceId()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::screen_reader_name_resource_id(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
) -> @JavaLang.Integer? {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__screen_reader_name_resource_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleSetting$ComplicationSlotsUserStyleSetting$ComplicationSlotOverlay",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleSetting.ComplicationSlotsUserStyleSetting.ComplicationSlotOverlay#toString()>
pub fn UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::to_string_(
  self : UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay,
) -> String {
  let value = m_user_style_setting_complication_slots_user_style_setting_complication_slot_overlay__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay::cast(
  obj : T,
) -> UserStyleSetting_ComplicationSlotsUserStyleSetting_ComplicationSlotOverlay? {
  @JniRuntime.cast(obj.as_jobject())
}
