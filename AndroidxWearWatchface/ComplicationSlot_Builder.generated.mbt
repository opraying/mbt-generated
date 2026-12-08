///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder>
/// java: androidx.wear.watchface.ComplicationSlot$Builder
pub struct ComplicationSlot_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_Builder with fn from_jobject(
  obj,
) {
  ComplicationSlot_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_Builder with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlot$Builder")
}

///|
pub impl Eq for ComplicationSlot_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlot_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlot_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlot_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlot_Builder with Eq::{equal, not_equal}

///|
pub extend ComplicationSlot_Builder with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlot_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlot_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationSlot_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlot_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlot_Builder {
  fn as_complication_slot_builder(Self) -> ComplicationSlot_Builder
}

///|
pub impl IsComplicationSlot_Builder for ComplicationSlot_Builder with fn as_complication_slot_builder(
  self,
) {
  self
}

///|
pub extend ComplicationSlot_Builder with IsComplicationSlot_Builder::{
  as_complication_slot_builder,
}

///|
pub impl @JavaLang.IsObject for ComplicationSlot_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlot_Builder with @JavaLang.IsObject::{as_object}

///|
let m_complication_slot_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"build", b"()Landroidx/wear/watchface/ComplicationSlot;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#build()>
pub fn ComplicationSlot_Builder::build(
  self : ComplicationSlot_Builder,
) -> ComplicationSlot {
  let value = m_complication_slot_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot::from_jobject(obj)
  }
}

///|
let m_complication_slot_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"<init>", b"(ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;ILandroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/ComplicationTapFilter;Landroidx/wear/watchface/BoundingArc;)V",
  false,
)

///|
/// signature: (ILandroidx/wear/watchface/CanvasComplicationFactory;Ljava/util/List<+Landroidx/wear/watchface/complications/data/ComplicationType;>;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;ILandroidx/wear/watchface/complications/ComplicationSlotBounds;Landroidx/wear/watchface/ComplicationTapFilter;Landroidx/wear/watchface/BoundingArc;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#Builder(int,%20androidx.wear.watchface.CanvasComplicationFactory,%20java.util.List,%20androidx.wear.watchface.complications.DefaultComplicationDataSourcePolicy,%20int,%20androidx.wear.watchface.complications.ComplicationSlotBounds,%20androidx.wear.watchface.ComplicationTapFilter,%20androidx.wear.watchface.BoundingArc)>
pub fn[
  T1 : IsCanvasComplicationFactory,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidxWearWatchfaceComplications.IsDefaultComplicationDataSourcePolicy,
  T5 : @AndroidxWearWatchfaceComplications.IsComplicationSlotBounds,
  T6 : IsComplicationTapFilter,
  T7 : IsBoundingArc,
] ComplicationSlot_Builder::new(
  id : Int32,
  canvas_complication_factory : T1,
  supported_types : T2,
  default_data_source_policy : T3,
  bounds_type : Int32,
  bounds : T5,
  complication_tap_filter : T6,
  bounding_arc : T7?,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot_builder__new.borrow_args(8)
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
  args.set_i32(4, bounds_type)
  let held5 = bounds.as_complication_slot_bounds().as_jobject()
  args.set_obj(5, held5)
  let held6 = complication_tap_filter.as_complication_tap_filter().as_jobject()
  args.set_obj(6, held6)
  let held7 = match bounding_arc {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bounding_arc().as_jobject()
  }
  args.set_obj(7, held7)
  let made = m_complication_slot_builder__new.invoke_new(args)
  m_complication_slot_builder__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_slot_builder__set_accessibility_traversal_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"setAccessibilityTraversalIndex",
  b"(I)Landroidx/wear/watchface/ComplicationSlot$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#setAccessibilityTraversalIndex(int)>
pub fn ComplicationSlot_Builder::set_accessibility_traversal_index(
  self : ComplicationSlot_Builder,
  accessibility_traversal_index : Int32,
) -> ComplicationSlot_Builder {
  let value = m_complication_slot_builder__set_accessibility_traversal_index.invoke_obj_i32(
    self.0,
    accessibility_traversal_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot_builder__set_config_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"setConfigExtras", b"(Landroid/os/Bundle;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#setConfigExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComplicationSlot_Builder::set_config_extras(
  self : ComplicationSlot_Builder,
  extras : T,
) -> ComplicationSlot_Builder {
  let value = m_complication_slot_builder__set_config_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot_builder__set_default_data_source_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"setDefaultDataSourceType",
  b"(Landroidx/wear/watchface/complications/data/ComplicationType;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#setDefaultDataSourceType(androidx.wear.watchface.complications.data.ComplicationType)>
pub fn[T : @AndroidxWearWatchfaceComplicationsData.IsComplicationType] ComplicationSlot_Builder::set_default_data_source_type(
  self : ComplicationSlot_Builder,
  default_data_source_type : T,
) -> ComplicationSlot_Builder {
  let value = m_complication_slot_builder__set_default_data_source_type.invoke_obj_obj(
    self.0,
    default_data_source_type.as_complication_type().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot_builder__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"setEnabled", b"(Z)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#setEnabled(boolean)>
pub fn ComplicationSlot_Builder::set_enabled(
  self : ComplicationSlot_Builder,
  enabled : Bool,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot_builder__set_enabled.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_complication_slot_builder__set_enabled.invoke_obj(self.0, args)
  m_complication_slot_builder__set_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot_builder__set_fixed_complication_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"setFixedComplicationDataSource",
  b"(Z)Landroidx/wear/watchface/ComplicationSlot$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#setFixedComplicationDataSource(boolean)>
pub fn ComplicationSlot_Builder::set_fixed_complication_data_source(
  self : ComplicationSlot_Builder,
  fixed_complication_data_source : Bool,
) -> ComplicationSlot_Builder {
  let args = m_complication_slot_builder__set_fixed_complication_data_source.borrow_args(
    1,
  )
  args.set_bool(0, fixed_complication_data_source)
  let value = m_complication_slot_builder__set_fixed_complication_data_source.invoke_obj(
    self.0,
    args,
  )
  m_complication_slot_builder__set_fixed_complication_data_source.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot_builder__set_name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"setNameResourceId", b"(Ljava/lang/Integer;)Landroidx/wear/watchface/ComplicationSlot$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#setNameResourceId(java.lang.Integer)>
pub fn[T : @JavaLang.IsInteger] ComplicationSlot_Builder::set_name_resource_id(
  self : ComplicationSlot_Builder,
  name_resource_id : T?,
) -> ComplicationSlot_Builder {
  let held0 = match name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  let value = m_complication_slot_builder__set_name_resource_id.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
let m_complication_slot_builder__set_screen_reader_name_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$Builder", b"setScreenReaderNameResourceId",
  b"(Ljava/lang/Integer;)Landroidx/wear/watchface/ComplicationSlot$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.Builder#setScreenReaderNameResourceId(java.lang.Integer)>
pub fn[T : @JavaLang.IsInteger] ComplicationSlot_Builder::set_screen_reader_name_resource_id(
  self : ComplicationSlot_Builder,
  screen_reader_name_resource_id : T?,
) -> ComplicationSlot_Builder {
  let held0 = match screen_reader_name_resource_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  let value = m_complication_slot_builder__set_screen_reader_name_resource_id.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlot_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlot_Builder::cast(
  obj : T,
) -> ComplicationSlot_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
