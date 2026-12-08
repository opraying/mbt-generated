///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationRequest>
/// java: androidx.wear.watchface.complications.datasource.ComplicationRequest
pub struct ComplicationRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationRequest with fn from_jobject(
  obj,
) {
  ComplicationRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationRequest with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/datasource/ComplicationRequest")
}

///|
pub impl Eq for ComplicationRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationRequest with Eq::{equal, not_equal}

///|
pub extend ComplicationRequest with Hash::{hash_combine, hash}

///|
pub extend ComplicationRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationRequest {
  fn as_complication_request(Self) -> ComplicationRequest
}

///|
pub impl IsComplicationRequest for ComplicationRequest with fn as_complication_request(
  self,
) {
  self
}

///|
pub extend ComplicationRequest with IsComplicationRequest::{
  as_complication_request,
}

///|
pub impl @JavaLang.IsObject for ComplicationRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationRequest with @JavaLang.IsObject::{as_object}

///|
let m_complication_request__complication_instance_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationRequest", b"getComplicationInstanceId",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationRequest#getComplicationInstanceId()>
pub fn ComplicationRequest::complication_instance_id(
  self : ComplicationRequest,
) -> Int32 {
  let value = m_complication_request__complication_instance_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_complication_request__complication_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationRequest", b"getComplicationType",
  b"()Landroidx/wear/watchface/complications/data/ComplicationType;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationRequest#getComplicationType()>
pub fn ComplicationRequest::complication_type(
  self : ComplicationRequest,
) -> @AndroidxWearWatchfaceComplicationsData.ComplicationType {
  let value = m_complication_request__complication_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplicationsData.ComplicationType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplicationsData.ComplicationType::from_jobject(
        obj,
      )
  }
}

///|
let m_complication_request__is_for_safe_watch_face : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationRequest", b"isForSafeWatchFace",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationRequest#isForSafeWatchFace()>
pub fn ComplicationRequest::is_for_safe_watch_face(
  self : ComplicationRequest,
) -> Int32 {
  let value = m_complication_request__is_for_safe_watch_face.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_complication_request__is_immediate_response_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationRequest", b"isImmediateResponseRequired",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationRequest#isImmediateResponseRequired()>
pub fn ComplicationRequest::is_immediate_response_required(
  self : ComplicationRequest,
) -> Bool {
  let value = m_complication_request__is_immediate_response_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_complication_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationRequest", b"<init>",
  b"(ILandroidx/wear/watchface/complications/data/ComplicationType;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationRequest#ComplicationRequest(int,%20androidx.wear.watchface.complications.data.ComplicationType)>
pub fn[T : @AndroidxWearWatchfaceComplicationsData.IsComplicationType] ComplicationRequest::new(
  complication_instance_id : Int32,
  complication_type : T,
) -> ComplicationRequest {
  let args = m_complication_request__new.borrow_args(2)
  args.set_i32(0, complication_instance_id)
  let held1 = complication_type.as_complication_type().as_jobject()
  args.set_obj(1, held1)
  let made = m_complication_request__new.invoke_new(args)
  m_complication_request__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ComplicationRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_request__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationRequest", b"<init>",
  b"(ILandroidx/wear/watchface/complications/data/ComplicationType;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationRequest#ComplicationRequest(int,%20androidx.wear.watchface.complications.data.ComplicationType,%20boolean)>
pub fn[T : @AndroidxWearWatchfaceComplicationsData.IsComplicationType] ComplicationRequest::new_bool(
  complication_instance_id : Int32,
  complication_type : T,
  immediate_response_required : Bool,
) -> ComplicationRequest {
  let args = m_complication_request__new_bool.borrow_args(3)
  args.set_i32(0, complication_instance_id)
  let held1 = complication_type.as_complication_type().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, immediate_response_required)
  let made = m_complication_request__new_bool.invoke_new(args)
  m_complication_request__new_bool.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ComplicationRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_request__new_bool_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationRequest", b"<init>",
  b"(ILandroidx/wear/watchface/complications/data/ComplicationType;ZI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationRequest#ComplicationRequest(int,%20androidx.wear.watchface.complications.data.ComplicationType,%20boolean,%20int)>
pub fn[T : @AndroidxWearWatchfaceComplicationsData.IsComplicationType] ComplicationRequest::new_bool_int(
  complication_instance_id : Int32,
  complication_type : T,
  immediate_response_required : Bool,
  is_for_safe_watch_face : Int32,
) -> ComplicationRequest {
  let args = m_complication_request__new_bool_int.borrow_args(4)
  args.set_i32(0, complication_instance_id)
  let held1 = complication_type.as_complication_type().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, immediate_response_required)
  args.set_i32(3, is_for_safe_watch_face)
  let made = m_complication_request__new_bool_int.invoke_new(args)
  m_complication_request__new_bool_int.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ComplicationRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationRequest::cast(
  obj : T,
) -> ComplicationRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
