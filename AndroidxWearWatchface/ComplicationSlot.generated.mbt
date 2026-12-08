///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot>
/// java: androidx.wear.watchface.ComplicationSlot
pub struct ComplicationSlot(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot with fn from_jobject(obj) {
  ComplicationSlot(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlot")
}

///|
pub impl Eq for ComplicationSlot with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlot with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlot with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlot with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlot with Eq::{equal, not_equal}

///|
pub extend ComplicationSlot with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlot with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlot with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationSlot",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlot with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlot {
  fn as_complication_slot(Self) -> ComplicationSlot
}

///|
pub impl IsComplicationSlot for ComplicationSlot with fn as_complication_slot(
  self,
) {
  self
}

///|
pub extend ComplicationSlot with IsComplicationSlot::{as_complication_slot}

///|
pub impl @JavaLang.IsObject for ComplicationSlot with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlot with @JavaLang.IsObject::{as_object}

///|
let f_complication_slot__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"Companion", b"Landroidx/wear/watchface/ComplicationSlot$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#Companion>
pub fn ComplicationSlot::get_companion() -> ComplicationSlot_Companion {
  match f_complication_slot__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Companion::from_jobject(obj)
  }
}

///|
let f_complication_slot__complication_slots_manager : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"complicationSlotsManager", b"Landroidx/wear/watchface/ComplicationSlotsManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#complicationSlotsManager>
pub fn ComplicationSlot::get_complication_slots_manager(
  self : ComplicationSlot,
) -> ComplicationSlotsManager? {
  match f_complication_slot__complication_slots_manager.get_obj(self.0) {
    None => None
    Some(obj) => Some(ComplicationSlotsManager::from_jobject(obj))
  }
}

///|
pub fn ComplicationSlot::set_complication_slots_manager(
  self : ComplicationSlot,
  value : ComplicationSlotsManager,
) -> Unit {
  f_complication_slot__complication_slots_manager.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_complication_slot__accessibility_traversal_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getAccessibilityTraversalIndex",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getAccessibilityTraversalIndex()>
pub fn ComplicationSlot::accessibility_traversal_index(
  self : ComplicationSlot,
) -> Int32 {
  let value = m_complication_slot__accessibility_traversal_index.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_complication_slot__bounding_arc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getBoundingArc", b"()Landroidx/wear/watchface/BoundingArc;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getBoundingArc()>
pub fn ComplicationSlot::bounding_arc(self : ComplicationSlot) -> BoundingArc? {
  let value = m_complication_slot__bounding_arc.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BoundingArc::from_jobject(obj))
  }
}

///|
let m_complication_slot__bounds_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getBoundsType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getBoundsType()>
pub fn ComplicationSlot::bounds_type(self : ComplicationSlot) -> Int32 {
  let value = m_complication_slot__bounds_type.invoke_i32_0(self.0)
  value
}

///|
let m_complication_slot__canvas_complication_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getCanvasComplicationFactory", b"()Landroidx/wear/watchface/CanvasComplicationFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getCanvasComplicationFactory()>
pub fn ComplicationSlot::canvas_complication_factory(
  self : ComplicationSlot,
) -> CanvasComplicationFactory {
  let value = m_complication_slot__canvas_complication_factory.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CanvasComplicationFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CanvasComplicationFactory::from_jobject(obj)
  }
}

///|
let m_complication_slot__complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getComplicationData", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Landroidx/wear/watchface/complications/data/ComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getComplicationData()>
pub fn ComplicationSlot::complication_data(
  self : ComplicationSlot,
) -> @KotlinxCoroutinesFlow.StateFlow[
  @AndroidxWearWatchfaceComplicationsData.ComplicationData,
] {
  let value = m_complication_slot__complication_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
let m_complication_slot__complication_slot_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getComplicationSlotBounds", b"()Landroidx/wear/watchface/complications/ComplicationSlotBounds;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getComplicationSlotBounds()>
pub fn ComplicationSlot::complication_slot_bounds(
  self : ComplicationSlot,
) -> @AndroidxWearWatchfaceComplications.ComplicationSlotBounds {
  let value = m_complication_slot__complication_slot_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplications.ComplicationSlotBounds::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplications.ComplicationSlotBounds::from_jobject(
        obj,
      )
  }
}

///|
let m_complication_slot__compute_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"computeBounds", b"(Landroid/graphics/Rect;)Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#computeBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ComplicationSlot::compute_bounds(
  self : ComplicationSlot,
  screen : T,
) -> @AndroidGraphics.Rect {
  let value = m_complication_slot__compute_bounds.invoke_obj_obj(
    self.0,
    screen.as_rect().as_jobject(),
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
let m_complication_slot__compute_bounds_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"computeBounds", b"(Landroid/graphics/Rect;Z)Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#computeBounds(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] ComplicationSlot::compute_bounds_bool(
  self : ComplicationSlot,
  screen : T,
  apply_margins : Bool,
) -> @AndroidGraphics.Rect {
  let args = m_complication_slot__compute_bounds_bool.borrow_args(2)
  let held0 = screen.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, apply_margins)
  let value = m_complication_slot__compute_bounds_bool.invoke_obj(self.0, args)
  m_complication_slot__compute_bounds_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_complication_slot__compute_bounds_complication_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"computeBounds", b"(Landroid/graphics/Rect;Landroidx/wear/watchface/complications/data/ComplicationType;)Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#computeBounds(android.graphics.Rect,%20androidx.wear.watchface.complications.data.ComplicationType)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidxWearWatchfaceComplicationsData.IsComplicationType,
] ComplicationSlot::compute_bounds_complication_type(
  self : ComplicationSlot,
  screen : T0,
  complication_type : T1,
) -> @AndroidGraphics.Rect {
  let value = m_complication_slot__compute_bounds_complication_type.invoke_obj_obj_obj(
    self.0,
    screen.as_rect().as_jobject(),
    complication_type.as_complication_type().as_jobject(),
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
let m_complication_slot__compute_bounds_complication_type_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"computeBounds", b"(Landroid/graphics/Rect;Landroidx/wear/watchface/complications/data/ComplicationType;Z)Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#computeBounds(android.graphics.Rect,%20androidx.wear.watchface.complications.data.ComplicationType,%20boolean)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidxWearWatchfaceComplicationsData.IsComplicationType,
] ComplicationSlot::compute_bounds_complication_type_bool(
  self : ComplicationSlot,
  screen : T0,
  complication_type : T1,
  apply_margins : Bool,
) -> @AndroidGraphics.Rect {
  let args = m_complication_slot__compute_bounds_complication_type_bool.borrow_args(
    3,
  )
  let held0 = screen.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = complication_type.as_complication_type().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, apply_margins)
  let value = m_complication_slot__compute_bounds_complication_type_bool.invoke_obj(
    self.0,
    args,
  )
  m_complication_slot__compute_bounds_complication_type_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_complication_slot__config_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getConfigExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getConfigExtras()>
pub fn ComplicationSlot::config_extras(
  self : ComplicationSlot,
) -> @AndroidOs.Bundle {
  let value = m_complication_slot__config_extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_complication_slot__create_background_complication_slot_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"createBackgroundComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  true,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#createBackgroundComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
] ComplicationSlot::create_background_complication_slot_builder(
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot__create_background_complication_slot_builder.borrow_args(
    4,
  )
  args.set_i32(0, id)
  let held1 = canvas_complication_factory
    .as_canvas_complication_factory()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = supported_types.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = default_data_source_policy
    .as_default_complication_data_source_policy()
    .as_jobject()
  args.set_obj(3, held3)
  let value = m_complication_slot__create_background_complication_slot_builder.invoke_static_obj(
    args,
  )
  m_complication_slot__create_background_complication_slot_builder.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot__create_edge_complication_slot_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"createEdgeComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/BoundingArc;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  true,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/BoundingArc;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#createEdgeComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20androidx.wear.watchface.BoundingArc)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T4 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T5 : IsBoundingArc,
] ComplicationSlot::create_edge_complication_slot_builder(
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds : T4,
  bounding_arc : T5,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot__create_edge_complication_slot_builder.borrow_args(
    6,
  )
  args.set_i32(0, id)
  let held1 = canvas_complication_factory
    .as_canvas_complication_factory()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = supported_types.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = default_data_source_policy
    .as_default_complication_data_source_policy()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = bounds.as_complication_slot_bounds().as_jobject()
  args.set_obj(4, held4)
  let held5 = bounding_arc.as_bounding_arc().as_jobject()
  args.set_obj(5, held5)
  let value = m_complication_slot__create_edge_complication_slot_builder.invoke_static_obj(
    args,
  )
  m_complication_slot__create_edge_complication_slot_builder.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot__create_edge_complication_slot_builder_complication_tap_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"createEdgeComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/BoundingArc;Landroidx/wear/watchface/ComplicationTapFilter;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  true,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/BoundingArc;Landroidx/wear/watchface/ComplicationTapFilter;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#createEdgeComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20androidx.wear.watchface.BoundingArc,%20androidx.wear.watchface.ComplicationTapFilter)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T4 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T5 : IsBoundingArc,
  T6 : IsComplicationTapFilter,
] ComplicationSlot::create_edge_complication_slot_builder_complication_tap_filter(
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds : T4,
  bounding_arc : T5,
  complication_tap_filter : T6,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot__create_edge_complication_slot_builder_complication_tap_filter.borrow_args(
    7,
  )
  args.set_i32(0, id)
  let held1 = canvas_complication_factory
    .as_canvas_complication_factory()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = supported_types.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = default_data_source_policy
    .as_default_complication_data_source_policy()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = bounds.as_complication_slot_bounds().as_jobject()
  args.set_obj(4, held4)
  let held5 = bounding_arc.as_bounding_arc().as_jobject()
  args.set_obj(5, held5)
  let held6 = complication_tap_filter.as_complication_tap_filter().as_jobject()
  args.set_obj(6, held6)
  let value = m_complication_slot__create_edge_complication_slot_builder_complication_tap_filter.invoke_static_obj(
    args,
  )
  m_complication_slot__create_edge_complication_slot_builder_complication_tap_filter.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot__create_edge_complication_slot_builder_complication_tap_filter_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"createEdgeComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/ComplicationTapFilter;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  true,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/ComplicationTapFilter;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#createEdgeComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20androidx.wear.watchface.ComplicationTapFilter)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T4 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T5 : IsComplicationTapFilter,
] ComplicationSlot::create_edge_complication_slot_builder_complication_tap_filter_builder(
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds : T4,
  complication_tap_filter : T5,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot__create_edge_complication_slot_builder_complication_tap_filter_builder.borrow_args(
    6,
  )
  args.set_i32(0, id)
  let held1 = canvas_complication_factory
    .as_canvas_complication_factory()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = supported_types.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = default_data_source_policy
    .as_default_complication_data_source_policy()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = bounds.as_complication_slot_bounds().as_jobject()
  args.set_obj(4, held4)
  let held5 = complication_tap_filter.as_complication_tap_filter().as_jobject()
  args.set_obj(5, held5)
  let value = m_complication_slot__create_edge_complication_slot_builder_complication_tap_filter_builder.invoke_static_obj(
    args,
  )
  m_complication_slot__create_edge_complication_slot_builder_complication_tap_filter_builder.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot__create_round_rect_complication_slot_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"createRoundRectComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  true,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#createRoundRectComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.ComplicationSlotBounds)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T4 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
] ComplicationSlot::create_round_rect_complication_slot_builder(
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds : T4,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot__create_round_rect_complication_slot_builder.borrow_args(
    5,
  )
  args.set_i32(0, id)
  let held1 = canvas_complication_factory
    .as_canvas_complication_factory()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = supported_types.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = default_data_source_policy
    .as_default_complication_data_source_policy()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = bounds.as_complication_slot_bounds().as_jobject()
  args.set_obj(4, held4)
  let value = m_complication_slot__create_round_rect_complication_slot_builder.invoke_static_obj(
    args,
  )
  m_complication_slot__create_round_rect_complication_slot_builder.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot__default_data_source_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getDefaultDataSourcePolicy", b"()Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getDefaultDataSourcePolicy()>
pub fn ComplicationSlot::default_data_source_policy(
  self : ComplicationSlot,
) -> @AndroidxWearWatchfaceComplications.DefaultComplicationDataSourcePolicy {
  let value = m_complication_slot__default_data_source_policy.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplications.DefaultComplicationDataSourcePolicy::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplications.DefaultComplicationDataSourcePolicy::from_jobject(
        obj,
      )
  }
}

///|
let m_complication_slot__default_data_source_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getDefaultDataSourceType", b"()Landroidx/wear/watchface/complications/data/ComplicationType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getDefaultDataSourceType()>
pub fn ComplicationSlot::default_data_source_type(
  self : ComplicationSlot,
) -> @AndroidxWearWatchfaceComplicationsData.ComplicationType {
  let value = m_complication_slot__default_data_source_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplicationsData.ComplicationType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplicationsData.ComplicationType::from_jobject(
        obj,
      )
  }
}

///|
let m_complication_slot__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ComplicationSlot::equals(
  self : ComplicationSlot,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_complication_slot__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_complication_slot__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#hashCode()>
pub fn ComplicationSlot::hash_code(self : ComplicationSlot) -> Int32 {
  let value = m_complication_slot__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_complication_slot__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getId()>
pub fn ComplicationSlot::id(self : ComplicationSlot) -> Int32 {
  let value = m_complication_slot__id.invoke_i32_0(self.0)
  value
}

///|
let m_complication_slot__is_active_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"isActiveAt", b"(Ljava/time/Instant;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#isActiveAt(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] ComplicationSlot::is_active_at(
  self : ComplicationSlot,
  instant : T,
) -> Bool {
  let value = m_complication_slot__is_active_at.invoke_bool_obj(
    self.0,
    instant.as_instant().as_jobject(),
  )
  value
}

///|
let m_complication_slot__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#isEnabled()>
pub fn ComplicationSlot::is_enabled(self : ComplicationSlot) -> Bool {
  let value = m_complication_slot__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_complication_slot__is_fixed_complication_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"isFixedComplicationDataSource",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#isFixedComplicationDataSource()>
pub fn ComplicationSlot::is_fixed_complication_data_source(
  self : ComplicationSlot,
) -> Bool {
  let value = m_complication_slot__is_fixed_complication_data_source.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_complication_slot__is_initially_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"isInitiallyEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#isInitiallyEnabled()>
pub fn ComplicationSlot::is_initially_enabled(self : ComplicationSlot) -> Bool {
  let value = m_complication_slot__is_initially_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_complication_slot__name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getNameResourceId", b"()Ljava/lang/Integer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getNameResourceId()>
pub fn ComplicationSlot::name_resource_id(
  self : ComplicationSlot,
) -> @JavaLang.Integer? {
  let value = m_complication_slot__name_resource_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_complication_slot__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"<init>", b"(IIILandroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/data/ComplicationType;ZLandroid/os/Bundle;ZLandroidx/wear/watchface/ComplicationTapFilter;Ljava/lang/Integer;Ljava/lang/Integer;Landroidx/wear/watchface/BoundingArc;)V",
  false,
)

///|
/// signature: (IIILandroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/data/ComplicationType;ZLandroid/os/Bundle;ZLandroidx/wear/watchface/ComplicationTapFilter;Ljava/lang/Integer;Ljava/lang/Integer;Landroidx/wear/watchface/BoundingArc;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#ComplicationSlot(int,%20int,%20int,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.data.ComplicationType,%20boolean,%20android.os.Bundle,%20boolean,%20androidx.wear.watchface.ComplicationTapFilter,%20java.lang.Integer,%20java.lang.Integer,%20androidx.wear.watchface.BoundingArc)>
pub fn[
  T3 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T4 : IsCanvasComplicationFactory,
  T5 : @JavaUtil.IsList,
  T6 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T7 : @AndroidxWearWatchfaceComplicationsData.IsComplicationType,
  T9 : @AndroidOs.IsBundle,
  T11 : IsComplicationTapFilter,
  T12 : @JavaLang.IsInteger,
  T13 : @JavaLang.IsInteger,
  T14 : IsBoundingArc,
] ComplicationSlot::new(
  id : Int32,
  accessibility_traversal_index : Int32,
  bounds_type : Int32,
  bounds : T3,
  canvas_complication_factory : T4,
  supported_types : T5,
  default_policy : T6,
  default_data_source_type : T7,
  initially_enabled : Bool,
  config_extras : T9,
  fixed_complication_data_source : Bool,
  tap_filter : T11,
  name_resource_id : T12?,
  screen_reader_name_resource_id : T13?,
  bounding_arc : T14?,
) -> ComplicationSlot {
  let args = m_complication_slot__new.borrow_args(15)
  args.set_i32(0, id)
  args.set_i32(1, accessibility_traversal_index)
  args.set_i32(2, bounds_type)
  let held3 = bounds.as_complication_slot_bounds().as_jobject()
  args.set_obj(3, held3)
  let held4 = canvas_complication_factory
    .as_canvas_complication_factory()
    .as_jobject()
  args.set_obj(4, held4)
  let held5 = supported_types.as_list().as_jobject()
  args.set_obj(5, held5)
  let held6 = default_policy
    .as_default_complication_data_source_policy()
    .as_jobject()
  args.set_obj(6, held6)
  let held7 = default_data_source_type.as_complication_type().as_jobject()
  args.set_obj(7, held7)
  args.set_bool(8, initially_enabled)
  let held9 = config_extras.as_bundle().as_jobject()
  args.set_obj(9, held9)
  args.set_bool(10, fixed_complication_data_source)
  let held11 = tap_filter.as_complication_tap_filter().as_jobject()
  args.set_obj(11, held11)
  let held12 = match name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(12, held12)
  let held13 = match screen_reader_name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(13, held13)
  let held14 = match bounding_arc {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bounding_arc().as_jobject()
  }
  args.set_obj(14, held14)
  let made = m_complication_slot__new.invoke_new(args)
  m_complication_slot__new.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held11)
  @JniRuntime.keepalive(held12)
  @JniRuntime.keepalive(held13)
  @JniRuntime.keepalive(held14)
  match made {
    Some(obj) => ComplicationSlot::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_slot__render : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"render", b"(Landroid/graphics/Canvas;Ljava/time/ZonedDateTime;Landroidx/wear/watchface/RenderParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#render(android.graphics.Canvas,%20java.time.ZonedDateTime,%20androidx.wear.watchface.RenderParameters)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @JavaTime.IsZonedDateTime,
  T2 : IsRenderParameters,
] ComplicationSlot::render(
  self : ComplicationSlot,
  canvas : T0,
  zoned_date_time : T1,
  render_parameters : T2,
) -> Unit {
  let args = m_complication_slot__render.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = zoned_date_time.as_zoned_date_time().as_jobject()
  args.set_obj(1, held1)
  let held2 = render_parameters.as_render_parameters().as_jobject()
  args.set_obj(2, held2)
  m_complication_slot__render.invoke_void(self.0, args)
  m_complication_slot__render.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_complication_slot__render_highlight_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"renderHighlightLayer", b"(Landroid/graphics/Canvas;Ljava/time/ZonedDateTime;Landroidx/wear/watchface/RenderParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#renderHighlightLayer(android.graphics.Canvas,%20java.time.ZonedDateTime,%20androidx.wear.watchface.RenderParameters)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @JavaTime.IsZonedDateTime,
  T2 : IsRenderParameters,
] ComplicationSlot::render_highlight_layer(
  self : ComplicationSlot,
  canvas : T0,
  zoned_date_time : T1,
  render_parameters : T2,
) -> Unit {
  let args = m_complication_slot__render_highlight_layer.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = zoned_date_time.as_zoned_date_time().as_jobject()
  args.set_obj(1, held1)
  let held2 = render_parameters.as_render_parameters().as_jobject()
  args.set_obj(2, held2)
  m_complication_slot__render_highlight_layer.invoke_void(self.0, args)
  m_complication_slot__render_highlight_layer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_complication_slot__renderer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getRenderer", b"()Landroidx/wear/watchface/CanvasComplication;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getRenderer()>
pub fn ComplicationSlot::renderer(
  self : ComplicationSlot,
) -> CanvasComplication {
  let value = m_complication_slot__renderer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CanvasComplication::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CanvasComplication::from_jobject(obj)
  }
}

///|
let m_complication_slot__screen_reader_name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getScreenReaderNameResourceId",
  b"()Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getScreenReaderNameResourceId()>
pub fn ComplicationSlot::screen_reader_name_resource_id(
  self : ComplicationSlot,
) -> @JavaLang.Integer? {
  let value = m_complication_slot__screen_reader_name_resource_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let m_complication_slot__set_config_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"setConfigExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#setConfigExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComplicationSlot::set_config_extras(
  self : ComplicationSlot,
  value : T,
) -> Unit {
  m_complication_slot__set_config_extras.invoke_void_obj(
    self.0,
    value.as_bundle().as_jobject(),
  )
}

///|
let m_complication_slot__supported_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getSupportedTypes", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/complications/data/ComplicationType;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getSupportedTypes()>
pub fn ComplicationSlot::supported_types(
  self : ComplicationSlot,
) -> @JavaUtil.List[@AndroidxWearWatchfaceComplicationsData.ComplicationType] {
  let value = m_complication_slot__supported_types.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_complication_slot__tap_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot", b"getTapFilter", b"()Landroidx/wear/watchface/ComplicationTapFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot#getTapFilter()>
pub fn ComplicationSlot::tap_filter(
  self : ComplicationSlot,
) -> ComplicationTapFilter {
  let value = m_complication_slot__tap_filter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationTapFilter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationTapFilter::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlot::cast(
  obj : T,
) -> ComplicationSlot? {
  @JniRuntime.cast(obj.as_jobject())
}
