///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints>
/// java: androidx.work.Constraints
pub struct Constraints(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Constraints with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Constraints with fn from_jobject(obj) {
  Constraints(obj)
}

///|
pub impl @JniRuntime.JavaObject for Constraints with fn static_class_name() {
  Some(b"androidx/work/Constraints")
}

///|
pub impl Eq for Constraints with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Constraints with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Constraints with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Constraints with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Constraints with Eq::{equal, not_equal}

///|
pub extend Constraints with Hash::{hash_combine, hash}

///|
pub extend Constraints with Show::{output, to_string}

///|
pub impl @debug.Debug for Constraints with fn to_repr(self) {
  @debug.Repr::opaque_("Constraints", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Constraints with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraints {
  fn as_constraints(Self) -> Constraints
}

///|
pub impl IsConstraints for Constraints with fn as_constraints(self) {
  self
}

///|
pub extend Constraints with IsConstraints::{as_constraints}

///|
pub impl @JavaLang.IsObject for Constraints with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Constraints with @JavaLang.IsObject::{as_object}

///|
let f_constraints__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/Constraints", b"Companion", b"Landroidx/work/Constraints$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#Companion>
pub fn Constraints::get_companion() -> Constraints_Companion {
  match f_constraints__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Constraints_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints_Companion::from_jobject(obj)
  }
}

///|
let f_constraints__none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/Constraints", b"NONE", b"Landroidx/work/Constraints;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#NONE>
pub fn Constraints::get_none() -> Constraints {
  match f_constraints__none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Constraints::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Constraints::from_jobject(obj)
  }
}

///|
let m_constraints__content_trigger_max_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"getContentTriggerMaxDelayMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#getContentTriggerMaxDelayMillis()>
pub fn Constraints::content_trigger_max_delay_millis(
  self : Constraints,
) -> Int64 {
  let value = m_constraints__content_trigger_max_delay_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_constraints__content_trigger_update_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"getContentTriggerUpdateDelayMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#getContentTriggerUpdateDelayMillis()>
pub fn Constraints::content_trigger_update_delay_millis(
  self : Constraints,
) -> Int64 {
  let value = m_constraints__content_trigger_update_delay_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_constraints__content_uri_triggers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"getContentUriTriggers", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Landroidx/work/Constraints$ContentUriTrigger;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#getContentUriTriggers()>
pub fn Constraints::content_uri_triggers(
  self : Constraints,
) -> @JavaUtil.Set[Constraints_ContentUriTrigger] {
  let value = m_constraints__content_uri_triggers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_constraints__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Constraints::equals(
  self : Constraints,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_constraints__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_constraints__has_content_uri_triggers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"hasContentUriTriggers", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#hasContentUriTriggers()>
pub fn Constraints::has_content_uri_triggers(self : Constraints) -> Bool {
  let value = m_constraints__has_content_uri_triggers.invoke_bool_0(self.0)
  value
}

///|
let m_constraints__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#hashCode()>
pub fn Constraints::hash_code(self : Constraints) -> Int32 {
  let value = m_constraints__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_constraints__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"<init>", b"(Landroidx/work/Constraints;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#Constraints(androidx.work.Constraints)>
pub fn[T : IsConstraints] Constraints::new(other : T) -> Constraints {
  let made = m_constraints__new.invoke_new_obj(
    other.as_constraints().as_jobject(),
  )
  match made {
    Some(obj) => Constraints::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints__new_network_request_compat_network_type_bool_bool_bool_bool_long_long_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"<init>", b"(Landroidx/work/impl/utils/NetworkRequestCompat;Landroidx/work/NetworkType;ZZZZJJLjava/util/Set;)V",
  false,
)

///|
/// signature: (Landroidx/work/impl/utils/NetworkRequestCompat;Landroidx/work/NetworkType;ZZZZJJLjava/util/Set<Landroidx/work/Constraints$ContentUriTrigger;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#Constraints(androidx.work.impl.utils.NetworkRequestCompat,%20androidx.work.NetworkType,%20boolean,%20boolean,%20boolean,%20boolean,%20long,%20long,%20java.util.Set)>
pub fn[
  T0 : @AndroidxWorkImplUtils.IsNetworkRequestCompat,
  T1 : IsNetworkType,
  T8 : @JavaUtil.IsSet,
] Constraints::new_network_request_compat_network_type_bool_bool_bool_bool_long_long_set(
  required_network_request_compat : T0,
  required_network_type : T1,
  requires_charging : Bool,
  requires_device_idle : Bool,
  requires_battery_not_low : Bool,
  requires_storage_not_low : Bool,
  content_trigger_update_delay_millis : Int64,
  content_trigger_max_delay_millis : Int64,
  content_uri_triggers : T8,
) -> Constraints {
  let args = m_constraints__new_network_request_compat_network_type_bool_bool_bool_bool_long_long_set.borrow_args(
    9,
  )
  let held0 = required_network_request_compat
    .as_network_request_compat()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = required_network_type.as_network_type().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, requires_charging)
  args.set_bool(3, requires_device_idle)
  args.set_bool(4, requires_battery_not_low)
  args.set_bool(5, requires_storage_not_low)
  args.set_i64(6, content_trigger_update_delay_millis)
  args.set_i64(7, content_trigger_max_delay_millis)
  let held8 = content_uri_triggers.as_set().as_jobject()
  args.set_obj(8, held8)
  let made = m_constraints__new_network_request_compat_network_type_bool_bool_bool_bool_long_long_set.invoke_new(
    args,
  )
  m_constraints__new_network_request_compat_network_type_bool_bool_bool_bool_long_long_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => Constraints::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints__new_network_type_bool_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"<init>", b"(Landroidx/work/NetworkType;ZZZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#Constraints(androidx.work.NetworkType,%20boolean,%20boolean,%20boolean)>
pub fn[T : IsNetworkType] Constraints::new_network_type_bool_bool_bool(
  required_network_type : T,
  requires_charging : Bool,
  requires_battery_not_low : Bool,
  requires_storage_not_low : Bool,
) -> Constraints {
  let args = m_constraints__new_network_type_bool_bool_bool.borrow_args(4)
  let held0 = required_network_type.as_network_type().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, requires_charging)
  args.set_bool(2, requires_battery_not_low)
  args.set_bool(3, requires_storage_not_low)
  let made = m_constraints__new_network_type_bool_bool_bool.invoke_new(args)
  m_constraints__new_network_type_bool_bool_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Constraints::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints__new_network_type_bool_bool_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"<init>", b"(Landroidx/work/NetworkType;ZZZZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#Constraints(androidx.work.NetworkType,%20boolean,%20boolean,%20boolean,%20boolean)>
pub fn[T : IsNetworkType] Constraints::new_network_type_bool_bool_bool_bool(
  required_network_type : T,
  requires_charging : Bool,
  requires_device_idle : Bool,
  requires_battery_not_low : Bool,
  requires_storage_not_low : Bool,
) -> Constraints {
  let args = m_constraints__new_network_type_bool_bool_bool_bool.borrow_args(5)
  let held0 = required_network_type.as_network_type().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, requires_charging)
  args.set_bool(2, requires_device_idle)
  args.set_bool(3, requires_battery_not_low)
  args.set_bool(4, requires_storage_not_low)
  let made = m_constraints__new_network_type_bool_bool_bool_bool.invoke_new(
    args,
  )
  m_constraints__new_network_type_bool_bool_bool_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Constraints::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints__new_network_type_bool_bool_bool_bool_long_long_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"<init>", b"(Landroidx/work/NetworkType;ZZZZJJLjava/util/Set;)V",
  false,
)

///|
/// signature: (Landroidx/work/NetworkType;ZZZZJJLjava/util/Set<Landroidx/work/Constraints$ContentUriTrigger;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#Constraints(androidx.work.NetworkType,%20boolean,%20boolean,%20boolean,%20boolean,%20long,%20long,%20java.util.Set)>
pub fn[T0 : IsNetworkType, T7 : @JavaUtil.IsSet] Constraints::new_network_type_bool_bool_bool_bool_long_long_set(
  required_network_type : T0,
  requires_charging : Bool,
  requires_device_idle : Bool,
  requires_battery_not_low : Bool,
  requires_storage_not_low : Bool,
  content_trigger_update_delay_millis : Int64,
  content_trigger_max_delay_millis : Int64,
  content_uri_triggers : T7,
) -> Constraints {
  let args = m_constraints__new_network_type_bool_bool_bool_bool_long_long_set.borrow_args(
    8,
  )
  let held0 = required_network_type.as_network_type().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, requires_charging)
  args.set_bool(2, requires_device_idle)
  args.set_bool(3, requires_battery_not_low)
  args.set_bool(4, requires_storage_not_low)
  args.set_i64(5, content_trigger_update_delay_millis)
  args.set_i64(6, content_trigger_max_delay_millis)
  let held7 = content_uri_triggers.as_set().as_jobject()
  args.set_obj(7, held7)
  let made = m_constraints__new_network_type_bool_bool_bool_bool_long_long_set.invoke_new(
    args,
  )
  m_constraints__new_network_type_bool_bool_bool_bool_long_long_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => Constraints::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints__required_network_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"getRequiredNetworkRequest", b"()Landroid/net/NetworkRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#getRequiredNetworkRequest()>
pub fn Constraints::required_network_request(
  self : Constraints,
) -> @AndroidNet.NetworkRequest? {
  let value = m_constraints__required_network_request.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.NetworkRequest::from_jobject(obj))
  }
}

///|
let m_constraints__required_network_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"getRequiredNetworkType", b"()Landroidx/work/NetworkType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#getRequiredNetworkType()>
pub fn Constraints::required_network_type(self : Constraints) -> NetworkType {
  let value = m_constraints__required_network_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkType::from_jobject(obj)
  }
}

///|
let m_constraints__requires_battery_not_low : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"requiresBatteryNotLow", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#requiresBatteryNotLow()>
pub fn Constraints::requires_battery_not_low(self : Constraints) -> Bool {
  let value = m_constraints__requires_battery_not_low.invoke_bool_0(self.0)
  value
}

///|
let m_constraints__requires_charging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"requiresCharging", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#requiresCharging()>
pub fn Constraints::requires_charging(self : Constraints) -> Bool {
  let value = m_constraints__requires_charging.invoke_bool_0(self.0)
  value
}

///|
let m_constraints__requires_device_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"requiresDeviceIdle", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#requiresDeviceIdle()>
pub fn Constraints::requires_device_idle(self : Constraints) -> Bool {
  let value = m_constraints__requires_device_idle.invoke_bool_0(self.0)
  value
}

///|
let m_constraints__requires_storage_not_low : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"requiresStorageNotLow", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#requiresStorageNotLow()>
pub fn Constraints::requires_storage_not_low(self : Constraints) -> Bool {
  let value = m_constraints__requires_storage_not_low.invoke_bool_0(self.0)
  value
}

///|
let m_constraints__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Constraints", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints#toString()>
pub fn Constraints::to_string_(self : Constraints) -> String {
  let value = m_constraints__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Constraints::cast(obj : T) -> Constraints? {
  @JniRuntime.cast(obj.as_jobject())
}
