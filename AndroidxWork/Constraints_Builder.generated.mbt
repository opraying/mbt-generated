///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder>
/// java: androidx.work.Constraints$Builder
pub struct Constraints_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Constraints_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Constraints_Builder with fn from_jobject(
  obj,
) {
  Constraints_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Constraints_Builder with fn static_class_name() {
  Some(b"androidx/work/Constraints$Builder")
}

///|
pub impl Eq for Constraints_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Constraints_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Constraints_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Constraints_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Constraints_Builder with Eq::{equal, not_equal}

///|
pub extend Constraints_Builder with Hash::{hash_combine, hash}

///|
pub extend Constraints_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Constraints_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Constraints_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Constraints_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraints_Builder {
  fn as_constraints_builder(Self) -> Constraints_Builder
}

///|
pub impl IsConstraints_Builder for Constraints_Builder with fn as_constraints_builder(
  self,
) {
  self
}

///|
pub extend Constraints_Builder with IsConstraints_Builder::{
  as_constraints_builder,
}

///|
pub impl @JavaLang.IsObject for Constraints_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Constraints_Builder with @JavaLang.IsObject::{as_object}

///|
let m_constraints_builder__add_content_uri_trigger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"addContentUriTrigger", b"(Landroid/net/Uri;Z)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#addContentUriTrigger(android.net.Uri,%20boolean)>
pub fn[T : @AndroidNet.IsUri] Constraints_Builder::add_content_uri_trigger(
  self : Constraints_Builder,
  uri : T,
  trigger_for_descendants : Bool,
) -> Constraints_Builder {
  let args = m_constraints_builder__add_content_uri_trigger.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, trigger_for_descendants)
  let value = m_constraints_builder__add_content_uri_trigger.invoke_obj(
    self.0,
    args,
  )
  m_constraints_builder__add_content_uri_trigger.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"build", b"()Landroidx/work/Constraints;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#build()>
pub fn Constraints_Builder::build(self : Constraints_Builder) -> Constraints {
  let value = m_constraints_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints::from_jobject(obj)
  }
}

///|
let m_constraints_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#Builder()>
pub fn Constraints_Builder::new() -> Constraints_Builder {
  let made = m_constraints_builder__new.invoke_new_0()
  match made {
    Some(obj) => Constraints_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints_builder__new_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"<init>", b"(Landroidx/work/Constraints;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#Builder(androidx.work.Constraints)>
pub fn[T : IsConstraints] Constraints_Builder::new_constraints(
  constraints : T,
) -> Constraints_Builder {
  let made = m_constraints_builder__new_constraints.invoke_new_obj(
    constraints.as_constraints().as_jobject(),
  )
  match made {
    Some(obj) => Constraints_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints_builder__set_required_network_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setRequiredNetworkRequest", b"(Landroid/net/NetworkRequest;Landroidx/work/NetworkType;)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setRequiredNetworkRequest(android.net.NetworkRequest,%20androidx.work.NetworkType)>
pub fn[T0 : @AndroidNet.IsNetworkRequest, T1 : IsNetworkType] Constraints_Builder::set_required_network_request(
  self : Constraints_Builder,
  network_request : T0,
  network_type : T1,
) -> Constraints_Builder {
  let value = m_constraints_builder__set_required_network_request.invoke_obj_obj_obj(
    self.0,
    network_request.as_network_request().as_jobject(),
    network_type.as_network_type().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_required_network_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setRequiredNetworkType", b"(Landroidx/work/NetworkType;)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setRequiredNetworkType(androidx.work.NetworkType)>
pub fn[T : IsNetworkType] Constraints_Builder::set_required_network_type(
  self : Constraints_Builder,
  network_type : T,
) -> Constraints_Builder {
  let value = m_constraints_builder__set_required_network_type.invoke_obj_obj(
    self.0,
    network_type.as_network_type().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_requires_battery_not_low : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setRequiresBatteryNotLow", b"(Z)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setRequiresBatteryNotLow(boolean)>
pub fn Constraints_Builder::set_requires_battery_not_low(
  self : Constraints_Builder,
  requires_battery_not_low : Bool,
) -> Constraints_Builder {
  let args = m_constraints_builder__set_requires_battery_not_low.borrow_args(1)
  args.set_bool(0, requires_battery_not_low)
  let value = m_constraints_builder__set_requires_battery_not_low.invoke_obj(
    self.0,
    args,
  )
  m_constraints_builder__set_requires_battery_not_low.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_requires_charging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setRequiresCharging", b"(Z)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setRequiresCharging(boolean)>
pub fn Constraints_Builder::set_requires_charging(
  self : Constraints_Builder,
  requires_charging : Bool,
) -> Constraints_Builder {
  let args = m_constraints_builder__set_requires_charging.borrow_args(1)
  args.set_bool(0, requires_charging)
  let value = m_constraints_builder__set_requires_charging.invoke_obj(
    self.0,
    args,
  )
  m_constraints_builder__set_requires_charging.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_requires_device_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setRequiresDeviceIdle", b"(Z)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setRequiresDeviceIdle(boolean)>
pub fn Constraints_Builder::set_requires_device_idle(
  self : Constraints_Builder,
  requires_device_idle : Bool,
) -> Constraints_Builder {
  let args = m_constraints_builder__set_requires_device_idle.borrow_args(1)
  args.set_bool(0, requires_device_idle)
  let value = m_constraints_builder__set_requires_device_idle.invoke_obj(
    self.0,
    args,
  )
  m_constraints_builder__set_requires_device_idle.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_requires_storage_not_low : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setRequiresStorageNotLow", b"(Z)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setRequiresStorageNotLow(boolean)>
pub fn Constraints_Builder::set_requires_storage_not_low(
  self : Constraints_Builder,
  requires_storage_not_low : Bool,
) -> Constraints_Builder {
  let args = m_constraints_builder__set_requires_storage_not_low.borrow_args(1)
  args.set_bool(0, requires_storage_not_low)
  let value = m_constraints_builder__set_requires_storage_not_low.invoke_obj(
    self.0,
    args,
  )
  m_constraints_builder__set_requires_storage_not_low.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_trigger_content_max_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setTriggerContentMaxDelay", b"(Ljava/time/Duration;)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setTriggerContentMaxDelay(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] Constraints_Builder::set_trigger_content_max_delay(
  self : Constraints_Builder,
  duration : T,
) -> Constraints_Builder {
  let value = m_constraints_builder__set_trigger_content_max_delay.invoke_obj_obj(
    self.0,
    duration.as_duration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_trigger_content_max_delay_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setTriggerContentMaxDelay", b"(JLjava/util/concurrent/TimeUnit;)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setTriggerContentMaxDelay(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] Constraints_Builder::set_trigger_content_max_delay_long_time_unit(
  self : Constraints_Builder,
  duration : Int64,
  time_unit : T,
) -> Constraints_Builder {
  let args = m_constraints_builder__set_trigger_content_max_delay_long_time_unit.borrow_args(
    2,
  )
  args.set_i64(0, duration)
  let held1 = time_unit.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_constraints_builder__set_trigger_content_max_delay_long_time_unit.invoke_obj(
    self.0,
    args,
  )
  m_constraints_builder__set_trigger_content_max_delay_long_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_trigger_content_update_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setTriggerContentUpdateDelay", b"(Ljava/time/Duration;)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setTriggerContentUpdateDelay(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] Constraints_Builder::set_trigger_content_update_delay(
  self : Constraints_Builder,
  duration : T,
) -> Constraints_Builder {
  let value = m_constraints_builder__set_trigger_content_update_delay.invoke_obj_obj(
    self.0,
    duration.as_duration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
let m_constraints_builder__set_trigger_content_update_delay_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints$Builder", b"setTriggerContentUpdateDelay", b"(JLjava/util/concurrent/TimeUnit;)Landroidx/work/Constraints$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Builder#setTriggerContentUpdateDelay(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] Constraints_Builder::set_trigger_content_update_delay_long_time_unit(
  self : Constraints_Builder,
  duration : Int64,
  time_unit : T,
) -> Constraints_Builder {
  let args = m_constraints_builder__set_trigger_content_update_delay_long_time_unit.borrow_args(
    2,
  )
  args.set_i64(0, duration)
  let held1 = time_unit.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_constraints_builder__set_trigger_content_update_delay_long_time_unit.invoke_obj(
    self.0,
    args,
  )
  m_constraints_builder__set_trigger_content_update_delay_long_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Constraints_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Constraints_Builder::cast(
  obj : T,
) -> Constraints_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
