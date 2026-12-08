///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotInflationFactory>
/// java: androidx.wear.watchface.ComplicationSlotInflationFactory
pub struct ComplicationSlotInflationFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotInflationFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotInflationFactory with fn from_jobject(
  obj,
) {
  ComplicationSlotInflationFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotInflationFactory with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlotInflationFactory")
}

///|
pub impl Eq for ComplicationSlotInflationFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlotInflationFactory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlotInflationFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlotInflationFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlotInflationFactory with Eq::{equal, not_equal}

///|
pub extend ComplicationSlotInflationFactory with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlotInflationFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlotInflationFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationSlotInflationFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlotInflationFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlotInflationFactory {
  fn as_complication_slot_inflation_factory(Self) -> ComplicationSlotInflationFactory
}

///|
pub impl IsComplicationSlotInflationFactory for ComplicationSlotInflationFactory with fn as_complication_slot_inflation_factory(
  self,
) {
  self
}

///|
pub extend ComplicationSlotInflationFactory with IsComplicationSlotInflationFactory::{
  as_complication_slot_inflation_factory,
}

///|
pub impl @JavaLang.IsObject for ComplicationSlotInflationFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlotInflationFactory with @JavaLang.IsObject::{as_object}

///|
let m_complication_slot_inflation_factory__get_canvas_complication_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotInflationFactory", b"getCanvasComplicationFactory",
  b"(I)Landroidx/wear/watchface/CanvasComplicationFactory;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotInflationFactory#getCanvasComplicationFactory(int)>
pub fn ComplicationSlotInflationFactory::get_canvas_complication_factory(
  self : ComplicationSlotInflationFactory,
  arg0 : Int32,
) -> CanvasComplicationFactory {
  let value = m_complication_slot_inflation_factory__get_canvas_complication_factory.invoke_obj_i32(
    self.0,
    arg0,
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
let m_complication_slot_inflation_factory__get_edge_complication_tap_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotInflationFactory", b"getEdgeComplicationTapFilter",
  b"(I)Landroidx/wear/watchface/ComplicationTapFilter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotInflationFactory#getEdgeComplicationTapFilter(int)>
pub fn ComplicationSlotInflationFactory::get_edge_complication_tap_filter(
  self : ComplicationSlotInflationFactory,
  slot_id : Int32,
) -> ComplicationTapFilter {
  let value = m_complication_slot_inflation_factory__get_edge_complication_tap_filter.invoke_obj_i32(
    self.0,
    slot_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationTapFilter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationTapFilter::from_jobject(obj)
  }
}

///|
let m_complication_slot_inflation_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotInflationFactory", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotInflationFactory#ComplicationSlotInflationFactory()>
pub fn ComplicationSlotInflationFactory::new() -> ComplicationSlotInflationFactory {
  let made = m_complication_slot_inflation_factory__new.invoke_new_0()
  match made {
    Some(obj) => ComplicationSlotInflationFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotInflationFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlotInflationFactory::cast(
  obj : T,
) -> ComplicationSlotInflationFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
