///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Companion>
/// java: androidx.wear.watchface.ComplicationSlot$Companion
pub struct ComplicationSlot_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_Companion with fn from_jobject(
  obj,
) {
  ComplicationSlot_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlot$Companion")
}

///|
pub impl Eq for ComplicationSlot_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlot_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlot_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlot_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlot_Companion with Eq::{equal, not_equal}

///|
pub extend ComplicationSlot_Companion with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlot_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlot_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationSlot_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlot_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlot_Companion {
  fn as_complication_slot_companion(Self) -> ComplicationSlot_Companion
}

///|
pub impl IsComplicationSlot_Companion for ComplicationSlot_Companion with fn as_complication_slot_companion(
  self,
) {
  self
}

///|
pub extend ComplicationSlot_Companion with IsComplicationSlot_Companion::{
  as_complication_slot_companion,
}

///|
pub impl @JavaLang.IsObject for ComplicationSlot_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlot_Companion with @JavaLang.IsObject::{as_object}

///|
let m_complication_slot_companion__create_background_complication_slot_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Companion", b"createBackgroundComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Companion#createBackgroundComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
] ComplicationSlot_Companion::create_background_complication_slot_builder(
  self : ComplicationSlot_Companion,
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot_companion__create_background_complication_slot_builder.borrow_args(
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
  let value = m_complication_slot_companion__create_background_complication_slot_builder.invoke_obj(
    self.0,
    args,
  )
  m_complication_slot_companion__create_background_complication_slot_builder.release_args()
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
let m_complication_slot_companion__create_edge_complication_slot_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Companion", b"createEdgeComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/BoundingArc;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/BoundingArc;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Companion#createEdgeComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20androidx.wear.watchface.BoundingArc)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T4 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T5 : IsBoundingArc,
] ComplicationSlot_Companion::create_edge_complication_slot_builder(
  self : ComplicationSlot_Companion,
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds : T4,
  bounding_arc : T5,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot_companion__create_edge_complication_slot_builder.borrow_args(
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
  let value = m_complication_slot_companion__create_edge_complication_slot_builder.invoke_obj(
    self.0,
    args,
  )
  m_complication_slot_companion__create_edge_complication_slot_builder.release_args()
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
let m_complication_slot_companion__create_edge_complication_slot_builder_complication_tap_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Companion", b"createEdgeComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/BoundingArc;Landroidx/wear/watchface/ComplicationTapFilter;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/BoundingArc;Landroidx/wear/watchface/ComplicationTapFilter;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Companion#createEdgeComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20androidx.wear.watchface.BoundingArc,%20androidx.wear.watchface.ComplicationTapFilter)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T4 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T5 : IsBoundingArc,
  T6 : IsComplicationTapFilter,
] ComplicationSlot_Companion::create_edge_complication_slot_builder_complication_tap_filter(
  self : ComplicationSlot_Companion,
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds : T4,
  bounding_arc : T5,
  complication_tap_filter : T6,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot_companion__create_edge_complication_slot_builder_complication_tap_filter.borrow_args(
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
  let value = m_complication_slot_companion__create_edge_complication_slot_builder_complication_tap_filter.invoke_obj(
    self.0,
    args,
  )
  m_complication_slot_companion__create_edge_complication_slot_builder_complication_tap_filter.release_args()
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
let m_complication_slot_companion__create_edge_complication_slot_builder_complication_tap_filter_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Companion", b"createEdgeComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/ComplicationTapFilter;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/ComplicationTapFilter;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Companion#createEdgeComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20androidx.wear.watchface.ComplicationTapFilter)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T4 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T5 : IsComplicationTapFilter,
] ComplicationSlot_Companion::create_edge_complication_slot_builder_complication_tap_filter_builder(
  self : ComplicationSlot_Companion,
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds : T4,
  complication_tap_filter : T5,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot_companion__create_edge_complication_slot_builder_complication_tap_filter_builder.borrow_args(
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
  let value = m_complication_slot_companion__create_edge_complication_slot_builder_complication_tap_filter_builder.invoke_obj(
    self.0,
    args,
  )
  m_complication_slot_companion__create_edge_complication_slot_builder_complication_tap_filter_builder.release_args()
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
let m_complication_slot_companion__create_round_rect_complication_slot_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Companion", b"createRoundRectComplicationSlotBuilder",
  b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;Landroidx/wear/watchface/complications/ComplicationSlotBounds;)Landroidx/wear/watchface/ComplicationSlot$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Companion#createRoundRectComplicationSlotBuilder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20androidx.wear.watchface.complications.ComplicationSlotBounds)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T4 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
] ComplicationSlot_Companion::create_round_rect_complication_slot_builder(
  self : ComplicationSlot_Companion,
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds : T4,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot_companion__create_round_rect_complication_slot_builder.borrow_args(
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
  let value = m_complication_slot_companion__create_round_rect_complication_slot_builder.invoke_obj(
    self.0,
    args,
  )
  m_complication_slot_companion__create_round_rect_complication_slot_builder.release_args()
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
pub fn[T : @JniRuntime.JavaObject] ComplicationSlot_Companion::cast(
  obj : T,
) -> ComplicationSlot_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
