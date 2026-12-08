///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluator>
/// java: androidx.wear.watchface.complications.data.ComplicationDataEvaluator
pub struct ComplicationDataEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluator with fn from_jobject(
  obj,
) {
  ComplicationDataEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataEvaluator with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ComplicationDataEvaluator")
}

///|
pub impl Eq for ComplicationDataEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDataEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDataEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDataEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDataEvaluator with Eq::{equal, not_equal}

///|
pub extend ComplicationDataEvaluator with Hash::{hash_combine, hash}

///|
pub extend ComplicationDataEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationDataEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationDataEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDataEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationDataEvaluator {
  fn as_complication_data_evaluator(Self) -> ComplicationDataEvaluator
}

///|
pub impl IsComplicationDataEvaluator for ComplicationDataEvaluator with fn as_complication_data_evaluator(
  self,
) {
  self
}

///|
pub extend ComplicationDataEvaluator with IsComplicationDataEvaluator::{
  as_complication_data_evaluator,
}

///|
pub impl @JavaLang.IsObject for ComplicationDataEvaluator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDataEvaluator with @JavaLang.IsObject::{as_object}

///|
let f_complication_data_evaluator__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationDataEvaluator", b"Companion",
  b"Landroidx/wear/watchface/complications/data/ComplicationDataEvaluator$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluator#Companion>
pub fn ComplicationDataEvaluator::get_companion() -> ComplicationDataEvaluator_Companion {
  match f_complication_data_evaluator__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationDataEvaluator_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ComplicationDataEvaluator_Companion::from_jobject(obj)
  }
}

///|
let m_complication_data_evaluator__evaluate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationDataEvaluator", b"evaluate",
  b"(Landroid/support/wearable/complications/ComplicationData;)Lkotlinx/coroutines/flow/Flow;",
  false,
)

///|
/// signature: (Landroid/support/wearable/complications/ComplicationData;)Lkotlinx/coroutines/flow/Flow<Landroid/support/wearable/complications/ComplicationData;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluator#evaluate(android.support.wearable.complications.ComplicationData)>
pub fn[T : @AndroidSupportWearableComplications.IsComplicationData] ComplicationDataEvaluator::evaluate(
  self : ComplicationDataEvaluator,
  unevaluated_data : T,
) -> @KotlinxCoroutinesFlow.Flow[
  @AndroidSupportWearableComplications.ComplicationData,
] {
  let value = m_complication_data_evaluator__evaluate.invoke_obj_obj(
    self.0,
    unevaluated_data.as_complication_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.Flow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.Flow::from_jobject(obj)
  }
}

///|
let m_complication_data_evaluator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationDataEvaluator", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluator#ComplicationDataEvaluator()>
pub fn ComplicationDataEvaluator::new() -> ComplicationDataEvaluator {
  let made = m_complication_data_evaluator__new.invoke_new_0()
  match made {
    Some(obj) => ComplicationDataEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationDataEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_data_evaluator__new_state_store_platform_time_update_notifier_map_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationDataEvaluator", b"<init>",
  b"(Landroidx/wear/protolayout/expression/pipeline/StateStore;Landroidx/wear/protolayout/expression/pipeline/PlatformTimeUpdateNotifier;Ljava/util/Map;Z)V",
  false,
)

///|
/// signature: (Landroidx/wear/protolayout/expression/pipeline/StateStore;Landroidx/wear/protolayout/expression/pipeline/PlatformTimeUpdateNotifier;Ljava/util/Map<Landroidx/wear/protolayout/expression/pipeline/PlatformDataProvider;+Ljava/util/Set<+Landroidx/wear/protolayout/expression/PlatformDataKey<*>;>;>;Z)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluator#ComplicationDataEvaluator(androidx.wear.protolayout.expression.pipeline.StateStore,%20androidx.wear.protolayout.expression.pipeline.PlatformTimeUpdateNotifier,%20java.util.Map,%20boolean)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionPipeline.IsStateStore,
  T1 : @AndroidxWearProtolayoutExpressionPipeline.IsPlatformTimeUpdateNotifier,
  T2 : @JavaUtil.IsMap,
] ComplicationDataEvaluator::new_state_store_platform_time_update_notifier_map_bool(
  state_store : T0?,
  platform_time_update_notifier : T1?,
  platform_data_providers : T2,
  keep_dynamic_values : Bool,
) -> ComplicationDataEvaluator {
  let args = m_complication_data_evaluator__new_state_store_platform_time_update_notifier_map_bool.borrow_args(
    4,
  )
  let held0 = match state_store {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_state_store().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match platform_time_update_notifier {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_platform_time_update_notifier().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = platform_data_providers.as_map().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, keep_dynamic_values)
  let made = m_complication_data_evaluator__new_state_store_platform_time_update_notifier_map_bool.invoke_new(
    args,
  )
  m_complication_data_evaluator__new_state_store_platform_time_update_notifier_map_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ComplicationDataEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationDataEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_data_evaluator__new_state_store_platform_time_update_notifier_map_bool_supplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationDataEvaluator", b"<init>",
  b"(Landroidx/wear/protolayout/expression/pipeline/StateStore;Landroidx/wear/protolayout/expression/pipeline/PlatformTimeUpdateNotifier;Ljava/util/Map;ZLjava/util/function/Supplier;)V",
  false,
)

///|
/// signature: (Landroidx/wear/protolayout/expression/pipeline/StateStore;Landroidx/wear/protolayout/expression/pipeline/PlatformTimeUpdateNotifier;Ljava/util/Map<Landroidx/wear/protolayout/expression/pipeline/PlatformDataProvider;+Ljava/util/Set<+Landroidx/wear/protolayout/expression/PlatformDataKey<*>;>;>;ZLjava/util/function/Supplier<Ljava/time/Instant;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDataEvaluator#ComplicationDataEvaluator(androidx.wear.protolayout.expression.pipeline.StateStore,%20androidx.wear.protolayout.expression.pipeline.PlatformTimeUpdateNotifier,%20java.util.Map,%20boolean,%20java.util.function.Supplier)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionPipeline.IsStateStore,
  T1 : @AndroidxWearProtolayoutExpressionPipeline.IsPlatformTimeUpdateNotifier,
  T2 : @JavaUtil.IsMap,
  T4 : @JavaUtilFunction.IsSupplier,
] ComplicationDataEvaluator::new_state_store_platform_time_update_notifier_map_bool_supplier(
  state_store : T0?,
  platform_time_update_notifier : T1?,
  platform_data_providers : T2,
  keep_dynamic_values : Bool,
  clock : T4?,
) -> ComplicationDataEvaluator {
  let args = m_complication_data_evaluator__new_state_store_platform_time_update_notifier_map_bool_supplier.borrow_args(
    5,
  )
  let held0 = match state_store {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_state_store().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match platform_time_update_notifier {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_platform_time_update_notifier().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = platform_data_providers.as_map().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, keep_dynamic_values)
  let held4 = match clock {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_supplier().as_jobject()
  }
  args.set_obj(4, held4)
  let made = m_complication_data_evaluator__new_state_store_platform_time_update_notifier_map_bool_supplier.invoke_new(
    args,
  )
  m_complication_data_evaluator__new_state_store_platform_time_update_notifier_map_bool_supplier.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => ComplicationDataEvaluator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationDataEvaluator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDataEvaluator::cast(
  obj : T,
) -> ComplicationDataEvaluator? {
  @JniRuntime.cast(obj.as_jobject())
}
