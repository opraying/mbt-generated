///|
/// Helper for accessing features in `PendingIntent`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat>
/// java: androidx.core.app.PendingIntentCompat
pub struct PendingIntentCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PendingIntentCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PendingIntentCompat with fn from_jobject(
  obj,
) {
  PendingIntentCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PendingIntentCompat with fn static_class_name() {
  Some(b"androidx/core/app/PendingIntentCompat")
}

///|
pub impl Eq for PendingIntentCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PendingIntentCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PendingIntentCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PendingIntentCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PendingIntentCompat with Eq::{equal, not_equal}

///|
pub extend PendingIntentCompat with Hash::{hash_combine, hash}

///|
pub extend PendingIntentCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PendingIntentCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PendingIntentCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PendingIntentCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPendingIntentCompat {
  fn as_pending_intent_compat(Self) -> PendingIntentCompat
}

///|
pub impl IsPendingIntentCompat for PendingIntentCompat with fn as_pending_intent_compat(
  self,
) {
  self
}

///|
pub extend PendingIntentCompat with IsPendingIntentCompat::{
  as_pending_intent_compat,
}

///|
pub impl @JavaLang.IsObject for PendingIntentCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PendingIntentCompat with @JavaLang.IsObject::{as_object}

///|
let m_pending_intent_compat__get_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"getActivities", b"(Landroid/content/Context;I[Landroid/content/Intent;IZ)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieves a `PendingIntent` with mandatory mutability flag set on supported platform versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#getActivities(android.content.Context,%20int,%20android.content.Intent[],%20int,%20boolean)>
pub fn[T : @AndroidContent.IsContext] PendingIntentCompat::get_activities(
  context : T,
  request_code : Int32,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  flags : Int32,
  is_mutable : Bool,
) -> @AndroidApp.PendingIntent {
  let args = m_pending_intent_compat__get_activities.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intents.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  args.set_bool(4, is_mutable)
  let value = m_pending_intent_compat__get_activities.invoke_static_obj(args)
  m_pending_intent_compat__get_activities.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.PendingIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.PendingIntent::from_jobject(obj)
  }
}

///|
let m_pending_intent_compat__get_activities_bundle_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"getActivities", b"(Landroid/content/Context;I[Landroid/content/Intent;ILandroid/os/Bundle;Z)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieves a `PendingIntent` with mandatory mutability flag set on supported platform versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#getActivities(android.content.Context,%20int,%20android.content.Intent[],%20int,%20android.os.Bundle,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T4 : @AndroidOs.IsBundle] PendingIntentCompat::get_activities_bundle_bool(
  context : T0,
  request_code : Int32,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  flags : Int32,
  options : T4?,
  is_mutable : Bool,
) -> @AndroidApp.PendingIntent {
  let args = m_pending_intent_compat__get_activities_bundle_bool.borrow_args(6)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intents.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let held4 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_bool(5, is_mutable)
  let value = m_pending_intent_compat__get_activities_bundle_bool.invoke_static_obj(
    args,
  )
  m_pending_intent_compat__get_activities_bundle_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.PendingIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.PendingIntent::from_jobject(obj)
  }
}

///|
let m_pending_intent_compat__get_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"getActivity", b"(Landroid/content/Context;ILandroid/content/Intent;IZ)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieves a `PendingIntent` with mandatory mutability flag set on supported platform versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#getActivity(android.content.Context,%20int,%20android.content.Intent,%20int,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntentCompat::get_activity(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
  is_mutable : Bool,
) -> @AndroidApp.PendingIntent? {
  let args = m_pending_intent_compat__get_activity.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  args.set_bool(4, is_mutable)
  let value = m_pending_intent_compat__get_activity.invoke_static_obj(args)
  m_pending_intent_compat__get_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent_compat__get_activity_bundle_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"getActivity", b"(Landroid/content/Context;ILandroid/content/Intent;ILandroid/os/Bundle;Z)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieves a `PendingIntent` with mandatory mutability flag set on supported platform versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#getActivity(android.content.Context,%20int,%20android.content.Intent,%20int,%20android.os.Bundle,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidContent.IsIntent,
  T4 : @AndroidOs.IsBundle,
] PendingIntentCompat::get_activity_bundle_bool(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
  options : T4?,
  is_mutable : Bool,
) -> @AndroidApp.PendingIntent? {
  let args = m_pending_intent_compat__get_activity_bundle_bool.borrow_args(6)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let held4 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_bool(5, is_mutable)
  let value = m_pending_intent_compat__get_activity_bundle_bool.invoke_static_obj(
    args,
  )
  m_pending_intent_compat__get_activity_bundle_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent_compat__get_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"getBroadcast", b"(Landroid/content/Context;ILandroid/content/Intent;IZ)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieves a `PendingIntent` with mandatory mutability flag set on supported platform versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#getBroadcast(android.content.Context,%20int,%20android.content.Intent,%20int,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntentCompat::get_broadcast(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
  is_mutable : Bool,
) -> @AndroidApp.PendingIntent? {
  let args = m_pending_intent_compat__get_broadcast.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  args.set_bool(4, is_mutable)
  let value = m_pending_intent_compat__get_broadcast.invoke_static_obj(args)
  m_pending_intent_compat__get_broadcast.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent_compat__get_foreground_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"getForegroundService", b"(Landroid/content/Context;ILandroid/content/Intent;IZ)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieves a `PendingIntent` with mandatory mutability flag set on supported platform versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#getForegroundService(android.content.Context,%20int,%20android.content.Intent,%20int,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntentCompat::get_foreground_service(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
  is_mutable : Bool,
) -> @AndroidApp.PendingIntent {
  let args = m_pending_intent_compat__get_foreground_service.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  args.set_bool(4, is_mutable)
  let value = m_pending_intent_compat__get_foreground_service.invoke_static_obj(
    args,
  )
  m_pending_intent_compat__get_foreground_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.PendingIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.PendingIntent::from_jobject(obj)
  }
}

///|
let m_pending_intent_compat__get_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"getService", b"(Landroid/content/Context;ILandroid/content/Intent;IZ)Landroid/app/PendingIntent;",
  true,
)

///|
/// Retrieves a `PendingIntent` with mandatory mutability flag set on supported platform versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#getService(android.content.Context,%20int,%20android.content.Intent,%20int,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] PendingIntentCompat::get_service(
  context : T0,
  request_code : Int32,
  intent : T2,
  flags : Int32,
  is_mutable : Bool,
) -> @AndroidApp.PendingIntent? {
  let args = m_pending_intent_compat__get_service.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  args.set_bool(4, is_mutable)
  let value = m_pending_intent_compat__get_service.invoke_static_obj(args)
  m_pending_intent_compat__get_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_pending_intent_compat__send : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"send", b"(Landroid/app/PendingIntent;ILandroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V",
  true,
)

///|
/// `PendingIntent#send()` variants that support `PendingIntent.OnFinished` callbacks have a bug on many API levels that the callback may be invoked even if the PendingIntent was never
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#send(android.app.PendingIntent,%20int,%20android.app.PendingIntent.OnFinished,%20android.os.Handler)>
pub fn[
  T0 : @AndroidApp.IsPendingIntent,
  T2 : @AndroidApp.IsPendingIntent_OnFinished,
  T3 : @AndroidOs.IsHandler,
] PendingIntentCompat::send(
  pending_intent : T0,
  code : Int32,
  on_finished : T2?,
  handler : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_pending_intent_compat__send.borrow_args(4)
  let held0 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, code)
  let held2 = match on_finished {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent_on_finished().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  m_pending_intent_compat__send.invoke_static_void(args)
  m_pending_intent_compat__send.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent_compat__send_context_int_intent_on_finished_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"send", b"(Landroid/app/PendingIntent;Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#send(android.app.PendingIntent,%20android.content.Context,%20int,%20android.content.Intent,%20android.app.PendingIntent.OnFinished,%20android.os.Handler)>
pub fn[
  T0 : @AndroidApp.IsPendingIntent,
  T1 : @AndroidContent.IsContext,
  T3 : @AndroidContent.IsIntent,
  T4 : @AndroidApp.IsPendingIntent_OnFinished,
  T5 : @AndroidOs.IsHandler,
] PendingIntentCompat::send_context_int_intent_on_finished_handler(
  pending_intent : T0,
  context : T1,
  code : Int32,
  intent : T3,
  on_finished : T4,
  handler : T5,
) -> Unit raise @JniRuntime.JniError {
  let args = m_pending_intent_compat__send_context_int_intent_on_finished_handler.borrow_args(
    6,
  )
  let held0 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, code)
  let held3 = intent.as_intent().as_jobject()
  args.set_obj(3, held3)
  let held4 = on_finished.as_pending_intent_on_finished().as_jobject()
  args.set_obj(4, held4)
  let held5 = handler.as_handler().as_jobject()
  args.set_obj(5, held5)
  m_pending_intent_compat__send_context_int_intent_on_finished_handler.invoke_static_void(
    args,
  )
  m_pending_intent_compat__send_context_int_intent_on_finished_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.check_jni()
}

///|
let m_pending_intent_compat__send_context_int_intent_on_finished_handler_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PendingIntentCompat", b"send", b"(Landroid/app/PendingIntent;Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PendingIntentCompat#send(android.app.PendingIntent,%20android.content.Context,%20int,%20android.content.Intent,%20android.app.PendingIntent.OnFinished,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidApp.IsPendingIntent,
  T1 : @AndroidContent.IsContext,
  T3 : @AndroidContent.IsIntent,
  T4 : @AndroidApp.IsPendingIntent_OnFinished,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] PendingIntentCompat::send_context_int_intent_on_finished_handler_string_bundle(
  pending_intent : T0,
  context : T1,
  code : Int32,
  intent : T3,
  on_finished : T4,
  handler : T5,
  required_permissions : String,
  options : T7,
) -> Unit raise @JniRuntime.JniError {
  let args = m_pending_intent_compat__send_context_int_intent_on_finished_handler_string_bundle.borrow_args(
    8,
  )
  let held0 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, code)
  let held3 = intent.as_intent().as_jobject()
  args.set_obj(3, held3)
  let held4 = on_finished.as_pending_intent_on_finished().as_jobject()
  args.set_obj(4, held4)
  let held5 = handler.as_handler().as_jobject()
  args.set_obj(5, held5)
  args.set_string(6, required_permissions)
  let held7 = options.as_bundle().as_jobject()
  args.set_obj(7, held7)
  m_pending_intent_compat__send_context_int_intent_on_finished_handler_string_bundle.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_pending_intent_compat__send_context_int_intent_on_finished_handler_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] PendingIntentCompat::cast(
  obj : T,
) -> PendingIntentCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
