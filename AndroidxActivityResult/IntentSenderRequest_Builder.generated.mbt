///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest.Builder>
/// java: androidx.activity.result.IntentSenderRequest$Builder
pub struct IntentSenderRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest_Builder with fn from_jobject(
  obj,
) {
  IntentSenderRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentSenderRequest_Builder with fn static_class_name() {
  Some(b"androidx/activity/result/IntentSenderRequest$Builder")
}

///|
pub impl Eq for IntentSenderRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentSenderRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentSenderRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentSenderRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentSenderRequest_Builder with Eq::{equal, not_equal}

///|
pub extend IntentSenderRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend IntentSenderRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentSenderRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntentSenderRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentSenderRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentSenderRequest_Builder {
  fn as_intent_sender_request_builder(Self) -> IntentSenderRequest_Builder
}

///|
pub impl IsIntentSenderRequest_Builder for IntentSenderRequest_Builder with fn as_intent_sender_request_builder(
  self,
) {
  self
}

///|
pub extend IntentSenderRequest_Builder with IsIntentSenderRequest_Builder::{
  as_intent_sender_request_builder,
}

///|
pub impl @JavaLang.IsObject for IntentSenderRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentSenderRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_intent_sender_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest$Builder", b"build", b"()Landroidx/activity/result/IntentSenderRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest.Builder#build()>
pub fn IntentSenderRequest_Builder::build(
  self : IntentSenderRequest_Builder,
) -> IntentSenderRequest {
  let value = m_intent_sender_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSenderRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSenderRequest::from_jobject(obj)
  }
}

///|
let m_intent_sender_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest$Builder", b"<init>", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest.Builder#Builder(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] IntentSenderRequest_Builder::new(
  pending_intent : T,
) -> IntentSenderRequest_Builder {
  let made = m_intent_sender_request_builder__new.invoke_new_obj(
    pending_intent.as_pending_intent().as_jobject(),
  )
  match made {
    Some(obj) => IntentSenderRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentSenderRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_sender_request_builder__new_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest$Builder", b"<init>", b"(Landroid/content/IntentSender;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest.Builder#Builder(android.content.IntentSender)>
pub fn[T : @AndroidContent.IsIntentSender] IntentSenderRequest_Builder::new_intent_sender(
  intent_sender : T,
) -> IntentSenderRequest_Builder {
  let made = m_intent_sender_request_builder__new_intent_sender.invoke_new_obj(
    intent_sender.as_intent_sender().as_jobject(),
  )
  match made {
    Some(obj) => IntentSenderRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentSenderRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_sender_request_builder__set_fill_in_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest$Builder", b"setFillInIntent", b"(Landroid/content/Intent;)Landroidx/activity/result/IntentSenderRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest.Builder#setFillInIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] IntentSenderRequest_Builder::set_fill_in_intent(
  self : IntentSenderRequest_Builder,
  fill_in_intent : T?,
) -> IntentSenderRequest_Builder {
  let held0 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_intent_sender_request_builder__set_fill_in_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSenderRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSenderRequest_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sender_request_builder__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/IntentSenderRequest$Builder", b"setFlags", b"(II)Landroidx/activity/result/IntentSenderRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/IntentSenderRequest.Builder#setFlags(int,%20int)>
pub fn IntentSenderRequest_Builder::set_flags(
  self : IntentSenderRequest_Builder,
  values : Int32,
  mask : Int32,
) -> IntentSenderRequest_Builder {
  let value = m_intent_sender_request_builder__set_flags.invoke_obj_i32_i32(
    self.0,
    values,
    mask,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSenderRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSenderRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentSenderRequest_Builder::cast(
  obj : T,
) -> IntentSenderRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
