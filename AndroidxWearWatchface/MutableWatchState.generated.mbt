///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState>
/// java: androidx.wear.watchface.MutableWatchState
pub struct MutableWatchState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableWatchState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableWatchState with fn from_jobject(obj) {
  MutableWatchState(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableWatchState with fn static_class_name() {
  Some(b"androidx/wear/watchface/MutableWatchState")
}

///|
pub impl Eq for MutableWatchState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableWatchState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableWatchState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableWatchState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableWatchState with Eq::{equal, not_equal}

///|
pub extend MutableWatchState with Hash::{hash_combine, hash}

///|
pub extend MutableWatchState with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableWatchState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MutableWatchState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MutableWatchState with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableWatchState {
  fn as_mutable_watch_state(Self) -> MutableWatchState
}

///|
pub impl IsMutableWatchState for MutableWatchState with fn as_mutable_watch_state(
  self,
) {
  self
}

///|
pub extend MutableWatchState with IsMutableWatchState::{as_mutable_watch_state}

///|
pub impl @JavaLang.IsObject for MutableWatchState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableWatchState with @JavaLang.IsObject::{as_object}

///|
let m_mutable_watch_state__analog_preview_reference_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"getAnalogPreviewReferenceTimeMillis",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#getAnalogPreviewReferenceTimeMillis()>
pub fn MutableWatchState::analog_preview_reference_time_millis(
  self : MutableWatchState,
) -> Int64 {
  let value = m_mutable_watch_state__analog_preview_reference_time_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_mutable_watch_state__as_watch_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"asWatchState", b"()Landroidx/wear/watchface/WatchState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#asWatchState()>
pub fn MutableWatchState::as_watch_state(
  self : MutableWatchState,
) -> WatchState {
  let value = m_mutable_watch_state__as_watch_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchState::from_jobject(obj)
  }
}

///|
let m_mutable_watch_state__chin_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"getChinHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#getChinHeight()>
pub fn MutableWatchState::chin_height(self : MutableWatchState) -> Int32 {
  let value = m_mutable_watch_state__chin_height.invoke_i32_0(self.0)
  value
}

///|
let m_mutable_watch_state__digital_preview_reference_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"getDigitalPreviewReferenceTimeMillis",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#getDigitalPreviewReferenceTimeMillis()>
pub fn MutableWatchState::digital_preview_reference_time_millis(
  self : MutableWatchState,
) -> Int64 {
  let value = m_mutable_watch_state__digital_preview_reference_time_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_mutable_watch_state__get_has_burn_in_protection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"getHasBurnInProtection", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#getHasBurnInProtection()>
pub fn MutableWatchState::get_has_burn_in_protection(
  self : MutableWatchState,
) -> Bool {
  let value = m_mutable_watch_state__get_has_burn_in_protection.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_mutable_watch_state__get_has_low_bit_ambient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"getHasLowBitAmbient", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#getHasLowBitAmbient()>
pub fn MutableWatchState::get_has_low_bit_ambient(
  self : MutableWatchState,
) -> Bool {
  let value = m_mutable_watch_state__get_has_low_bit_ambient.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_mutable_watch_state__interruption_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"getInterruptionFilter", b"()Lkotlinx/coroutines/flow/MutableStateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/MutableStateFlow<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#getInterruptionFilter()>
pub fn MutableWatchState::interruption_filter(
  self : MutableWatchState,
) -> @KotlinxCoroutinesFlow.MutableStateFlow[@JavaLang.Integer] {
  let value = m_mutable_watch_state__interruption_filter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(obj)
  }
}

///|
let m_mutable_watch_state__is_ambient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"isAmbient", b"()Lkotlinx/coroutines/flow/MutableStateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/MutableStateFlow<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#isAmbient()>
pub fn MutableWatchState::is_ambient(
  self : MutableWatchState,
) -> @KotlinxCoroutinesFlow.MutableStateFlow[@JavaLang.Boolean] {
  let value = m_mutable_watch_state__is_ambient.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(obj)
  }
}

///|
let m_mutable_watch_state__is_battery_low_and_not_charging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"isBatteryLowAndNotCharging", b"()Lkotlinx/coroutines/flow/MutableStateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/MutableStateFlow<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#isBatteryLowAndNotCharging()>
pub fn MutableWatchState::is_battery_low_and_not_charging(
  self : MutableWatchState,
) -> @KotlinxCoroutinesFlow.MutableStateFlow[@JavaLang.Boolean] {
  let value = m_mutable_watch_state__is_battery_low_and_not_charging.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(obj)
  }
}

///|
let m_mutable_watch_state__is_headless : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"isHeadless", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#isHeadless()>
pub fn MutableWatchState::is_headless(self : MutableWatchState) -> Bool {
  let value = m_mutable_watch_state__is_headless.invoke_bool_0(self.0)
  value
}

///|
let m_mutable_watch_state__is_locked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"isLocked", b"()Lkotlinx/coroutines/flow/MutableStateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/MutableStateFlow<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#isLocked()>
pub fn MutableWatchState::is_locked(
  self : MutableWatchState,
) -> @KotlinxCoroutinesFlow.MutableStateFlow[@JavaLang.Boolean] {
  let value = m_mutable_watch_state__is_locked.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(obj)
  }
}

///|
let m_mutable_watch_state__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"isVisible", b"()Lkotlinx/coroutines/flow/MutableStateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/MutableStateFlow<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#isVisible()>
pub fn MutableWatchState::is_visible(
  self : MutableWatchState,
) -> @KotlinxCoroutinesFlow.MutableStateFlow[@JavaLang.Boolean] {
  let value = m_mutable_watch_state__is_visible.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(obj)
  }
}

///|
let m_mutable_watch_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#MutableWatchState()>
pub fn MutableWatchState::new() -> MutableWatchState {
  let made = m_mutable_watch_state__new.invoke_new_0()
  match made {
    Some(obj) => MutableWatchState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableWatchState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_mutable_watch_state__set_analog_preview_reference_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"setAnalogPreviewReferenceTimeMillis",
  b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#setAnalogPreviewReferenceTimeMillis(long)>
pub fn MutableWatchState::set_analog_preview_reference_time_millis(
  self : MutableWatchState,
  arg0 : Int64,
) -> Unit {
  m_mutable_watch_state__set_analog_preview_reference_time_millis.invoke_void_i64(
    self.0,
    arg0,
  )
}

///|
let m_mutable_watch_state__set_chin_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"setChinHeight", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#setChinHeight(int)>
pub fn MutableWatchState::set_chin_height(
  self : MutableWatchState,
  value : Int32,
) -> Unit {
  m_mutable_watch_state__set_chin_height.invoke_void_i32(self.0, value)
}

///|
let m_mutable_watch_state__set_digital_preview_reference_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"setDigitalPreviewReferenceTimeMillis",
  b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#setDigitalPreviewReferenceTimeMillis(long)>
pub fn MutableWatchState::set_digital_preview_reference_time_millis(
  self : MutableWatchState,
  arg0 : Int64,
) -> Unit {
  m_mutable_watch_state__set_digital_preview_reference_time_millis.invoke_void_i64(
    self.0,
    arg0,
  )
}

///|
let m_mutable_watch_state__set_has_burn_in_protection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"setHasBurnInProtection", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#setHasBurnInProtection(boolean)>
pub fn MutableWatchState::set_has_burn_in_protection(
  self : MutableWatchState,
  arg0 : Bool,
) -> Unit {
  m_mutable_watch_state__set_has_burn_in_protection.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
let m_mutable_watch_state__set_has_low_bit_ambient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"setHasLowBitAmbient", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#setHasLowBitAmbient(boolean)>
pub fn MutableWatchState::set_has_low_bit_ambient(
  self : MutableWatchState,
  arg0 : Bool,
) -> Unit {
  m_mutable_watch_state__set_has_low_bit_ambient.invoke_void_bool(self.0, arg0)
}

///|
let m_mutable_watch_state__set_headless : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"setHeadless", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#setHeadless(boolean)>
pub fn MutableWatchState::set_headless(
  self : MutableWatchState,
  arg0 : Bool,
) -> Unit {
  m_mutable_watch_state__set_headless.invoke_void_bool(self.0, arg0)
}

///|
let m_mutable_watch_state__watch_face_instance_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/MutableWatchState", b"getWatchFaceInstanceId", b"()Lkotlinx/coroutines/flow/MutableStateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/MutableStateFlow<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/MutableWatchState#getWatchFaceInstanceId()>
pub fn MutableWatchState::watch_face_instance_id(
  self : MutableWatchState,
) -> @KotlinxCoroutinesFlow.MutableStateFlow[@JavaLang.JString] {
  let value = m_mutable_watch_state__watch_face_instance_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutinesFlow.MutableStateFlow::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableWatchState::cast(
  obj : T,
) -> MutableWatchState? {
  @JniRuntime.cast(obj.as_jobject())
}
