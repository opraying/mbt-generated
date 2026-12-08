///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState>
/// java: androidx.wear.watchface.WatchState
pub struct WatchState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchState with fn from_jobject(obj) {
  WatchState(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchState with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchState")
}

///|
pub impl Eq for WatchState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchState with Eq::{equal, not_equal}

///|
pub extend WatchState with Hash::{hash_combine, hash}

///|
pub extend WatchState with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchState with fn to_repr(self) {
  @debug.Repr::opaque_("WatchState", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WatchState with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchState {
  fn as_watch_state(Self) -> WatchState
}

///|
pub impl IsWatchState for WatchState with fn as_watch_state(self) {
  self
}

///|
pub extend WatchState with IsWatchState::{as_watch_state}

///|
pub impl @JavaLang.IsObject for WatchState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchState with @JavaLang.IsObject::{as_object}

///|
let m_watch_state__analog_preview_reference_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"getAnalogPreviewReferenceTimeMillis",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#getAnalogPreviewReferenceTimeMillis()>
pub fn WatchState::analog_preview_reference_time_millis(
  self : WatchState,
) -> Int64 {
  let value = m_watch_state__analog_preview_reference_time_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_watch_state__chin_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"getChinHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#getChinHeight()>
pub fn WatchState::chin_height(self : WatchState) -> Int32 {
  let value = m_watch_state__chin_height.invoke_i32_0(self.0)
  value
}

///|
let m_watch_state__digital_preview_reference_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"getDigitalPreviewReferenceTimeMillis",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#getDigitalPreviewReferenceTimeMillis()>
pub fn WatchState::digital_preview_reference_time_millis(
  self : WatchState,
) -> Int64 {
  let value = m_watch_state__digital_preview_reference_time_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_watch_state__has_burn_in_protection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"hasBurnInProtection", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#hasBurnInProtection()>
pub fn WatchState::has_burn_in_protection(self : WatchState) -> Bool {
  let value = m_watch_state__has_burn_in_protection.invoke_bool_0(self.0)
  value
}

///|
let m_watch_state__has_low_bit_ambient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"hasLowBitAmbient", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#hasLowBitAmbient()>
pub fn WatchState::has_low_bit_ambient(self : WatchState) -> Bool {
  let value = m_watch_state__has_low_bit_ambient.invoke_bool_0(self.0)
  value
}

///|
let m_watch_state__interruption_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"getInterruptionFilter", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#getInterruptionFilter()>
pub fn WatchState::interruption_filter(
  self : WatchState,
) -> @KotlinxCoroutinesFlow.StateFlow[@JavaLang.Integer] {
  let value = m_watch_state__interruption_filter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
let m_watch_state__is_ambient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"isAmbient", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#isAmbient()>
pub fn WatchState::is_ambient(
  self : WatchState,
) -> @KotlinxCoroutinesFlow.StateFlow[@JavaLang.Boolean] {
  let value = m_watch_state__is_ambient.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
let m_watch_state__is_battery_low_and_not_charging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"isBatteryLowAndNotCharging", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#isBatteryLowAndNotCharging()>
pub fn WatchState::is_battery_low_and_not_charging(
  self : WatchState,
) -> @KotlinxCoroutinesFlow.StateFlow[@JavaLang.Boolean] {
  let value = m_watch_state__is_battery_low_and_not_charging.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
let m_watch_state__is_headless : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"isHeadless", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#isHeadless()>
pub fn WatchState::is_headless(self : WatchState) -> Bool {
  let value = m_watch_state__is_headless.invoke_bool_0(self.0)
  value
}

///|
let m_watch_state__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"isVisible", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#isVisible()>
pub fn WatchState::is_visible(
  self : WatchState,
) -> @KotlinxCoroutinesFlow.StateFlow[@JavaLang.Boolean] {
  let value = m_watch_state__is_visible.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
let m_watch_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"<init>", b"(Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;ZZJJIZ)V",
  false,
)

///|
/// signature: (Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Integer;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;ZZJJIZ)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#WatchState(kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20boolean,%20boolean,%20long,%20long,%20int,%20boolean)>
pub fn[
  T0 : @KotlinxCoroutinesFlow.IsStateFlow,
  T1 : @KotlinxCoroutinesFlow.IsStateFlow,
  T2 : @KotlinxCoroutinesFlow.IsStateFlow,
  T3 : @KotlinxCoroutinesFlow.IsStateFlow,
] WatchState::new(
  interruption_filter : T0,
  is_ambient : T1,
  is_battery_low_and_not_charging : T2,
  is_visible : T3,
  has_low_bit_ambient : Bool,
  has_burn_in_protection : Bool,
  analog_preview_reference_time_millis : Int64,
  digital_preview_reference_time_millis : Int64,
  chin_height : Int32,
  is_headless : Bool,
) -> WatchState {
  let args = m_watch_state__new.borrow_args(10)
  let held0 = interruption_filter.as_state_flow().as_jobject()
  args.set_obj(0, held0)
  let held1 = is_ambient.as_state_flow().as_jobject()
  args.set_obj(1, held1)
  let held2 = is_battery_low_and_not_charging.as_state_flow().as_jobject()
  args.set_obj(2, held2)
  let held3 = is_visible.as_state_flow().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, has_low_bit_ambient)
  args.set_bool(5, has_burn_in_protection)
  args.set_i64(6, analog_preview_reference_time_millis)
  args.set_i64(7, digital_preview_reference_time_millis)
  args.set_i32(8, chin_height)
  args.set_bool(9, is_headless)
  let made = m_watch_state__new.invoke_new(args)
  m_watch_state__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => WatchState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_state__new_state_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"<init>", b"(Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;ZZJJIZLkotlinx/coroutines/flow/StateFlow;)V",
  false,
)

///|
/// signature: (Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Integer;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;ZZJJIZLkotlinx/coroutines/flow/StateFlow<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#WatchState(kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20boolean,%20boolean,%20long,%20long,%20int,%20boolean,%20kotlinx.coroutines.flow.StateFlow)>
pub fn[
  T0 : @KotlinxCoroutinesFlow.IsStateFlow,
  T1 : @KotlinxCoroutinesFlow.IsStateFlow,
  T2 : @KotlinxCoroutinesFlow.IsStateFlow,
  T3 : @KotlinxCoroutinesFlow.IsStateFlow,
  T10 : @KotlinxCoroutinesFlow.IsStateFlow,
] WatchState::new_state_flow(
  interruption_filter : T0,
  is_ambient : T1,
  is_battery_low_and_not_charging : T2,
  is_visible : T3,
  has_low_bit_ambient : Bool,
  has_burn_in_protection : Bool,
  analog_preview_reference_time_millis : Int64,
  digital_preview_reference_time_millis : Int64,
  chin_height : Int32,
  is_headless : Bool,
  watch_face_instance_id : T10,
) -> WatchState {
  let args = m_watch_state__new_state_flow.borrow_args(11)
  let held0 = interruption_filter.as_state_flow().as_jobject()
  args.set_obj(0, held0)
  let held1 = is_ambient.as_state_flow().as_jobject()
  args.set_obj(1, held1)
  let held2 = is_battery_low_and_not_charging.as_state_flow().as_jobject()
  args.set_obj(2, held2)
  let held3 = is_visible.as_state_flow().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, has_low_bit_ambient)
  args.set_bool(5, has_burn_in_protection)
  args.set_i64(6, analog_preview_reference_time_millis)
  args.set_i64(7, digital_preview_reference_time_millis)
  args.set_i32(8, chin_height)
  args.set_bool(9, is_headless)
  let held10 = watch_face_instance_id.as_state_flow().as_jobject()
  args.set_obj(10, held10)
  let made = m_watch_state__new_state_flow.invoke_new(args)
  m_watch_state__new_state_flow.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held10)
  match made {
    Some(obj) => WatchState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_state__new_state_flow_state_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"<init>", b"(Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;ZZJJIZLkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/flow/StateFlow;)V",
  false,
)

///|
/// signature: (Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Integer;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;ZZJJIZLkotlinx/coroutines/flow/StateFlow<Ljava/lang/String;>;Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#WatchState(kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow,%20boolean,%20boolean,%20long,%20long,%20int,%20boolean,%20kotlinx.coroutines.flow.StateFlow,%20kotlinx.coroutines.flow.StateFlow)>
pub fn[
  T0 : @KotlinxCoroutinesFlow.IsStateFlow,
  T1 : @KotlinxCoroutinesFlow.IsStateFlow,
  T2 : @KotlinxCoroutinesFlow.IsStateFlow,
  T3 : @KotlinxCoroutinesFlow.IsStateFlow,
  T10 : @KotlinxCoroutinesFlow.IsStateFlow,
  T11 : @KotlinxCoroutinesFlow.IsStateFlow,
] WatchState::new_state_flow_state_flow(
  interruption_filter : T0,
  is_ambient : T1,
  is_battery_low_and_not_charging : T2,
  is_visible : T3,
  has_low_bit_ambient : Bool,
  has_burn_in_protection : Bool,
  analog_preview_reference_time_millis : Int64,
  digital_preview_reference_time_millis : Int64,
  chin_height : Int32,
  is_headless : Bool,
  watch_face_instance_id : T10,
  is_locked : T11,
) -> WatchState {
  let args = m_watch_state__new_state_flow_state_flow.borrow_args(12)
  let held0 = interruption_filter.as_state_flow().as_jobject()
  args.set_obj(0, held0)
  let held1 = is_ambient.as_state_flow().as_jobject()
  args.set_obj(1, held1)
  let held2 = is_battery_low_and_not_charging.as_state_flow().as_jobject()
  args.set_obj(2, held2)
  let held3 = is_visible.as_state_flow().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, has_low_bit_ambient)
  args.set_bool(5, has_burn_in_protection)
  args.set_i64(6, analog_preview_reference_time_millis)
  args.set_i64(7, digital_preview_reference_time_millis)
  args.set_i32(8, chin_height)
  args.set_bool(9, is_headless)
  let held10 = watch_face_instance_id.as_state_flow().as_jobject()
  args.set_obj(10, held10)
  let held11 = is_locked.as_state_flow().as_jobject()
  args.set_obj(11, held11)
  let made = m_watch_state__new_state_flow_state_flow.invoke_new(args)
  m_watch_state__new_state_flow_state_flow.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  match made {
    Some(obj) => WatchState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_state__watch_face_instance_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchState", b"getWatchFaceInstanceId", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchState#getWatchFaceInstanceId()>
pub fn WatchState::watch_face_instance_id(
  self : WatchState,
) -> @KotlinxCoroutinesFlow.StateFlow[@JavaLang.JString] {
  let value = m_watch_state__watch_face_instance_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchState::cast(obj : T) -> WatchState? {
  @JniRuntime.cast(obj.as_jobject())
}
