///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceService.ComplicationRequestListener>
/// java: androidx.wear.watchface.complications.datasource.ComplicationDataSourceService$ComplicationRequestListener
pub struct ComplicationDataSourceService_ComplicationRequestListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceService_ComplicationRequestListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceService_ComplicationRequestListener with fn from_jobject(
  obj,
) {
  ComplicationDataSourceService_ComplicationRequestListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceService_ComplicationRequestListener with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceService$ComplicationRequestListener",
  )
}

///|
pub impl Eq for ComplicationDataSourceService_ComplicationRequestListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDataSourceService_ComplicationRequestListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDataSourceService_ComplicationRequestListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDataSourceService_ComplicationRequestListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDataSourceService_ComplicationRequestListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ComplicationDataSourceService_ComplicationRequestListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ComplicationDataSourceService_ComplicationRequestListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ComplicationDataSourceService_ComplicationRequestListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationDataSourceService_ComplicationRequestListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDataSourceService_ComplicationRequestListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsComplicationDataSourceService_ComplicationRequestListener {
  fn as_complication_data_source_service_complication_request_listener(Self) -> ComplicationDataSourceService_ComplicationRequestListener
}

///|
pub impl IsComplicationDataSourceService_ComplicationRequestListener for ComplicationDataSourceService_ComplicationRequestListener with fn as_complication_data_source_service_complication_request_listener(
  self,
) {
  self
}

///|
pub extend ComplicationDataSourceService_ComplicationRequestListener with IsComplicationDataSourceService_ComplicationRequestListener::{
  as_complication_data_source_service_complication_request_listener,
}

///|
pub impl @JavaLang.IsObject for ComplicationDataSourceService_ComplicationRequestListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDataSourceService_ComplicationRequestListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_complication_data_source_service_complication_request_listener__on_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceService$ComplicationRequestListener",
  b"onComplicationData", b"(Landroidx/wear/watchface/complications/data/ComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceService.ComplicationRequestListener#onComplicationData(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : @AndroidxWearWatchfaceComplicationsData.IsComplicationData] ComplicationDataSourceService_ComplicationRequestListener::on_complication_data(
  self : ComplicationDataSourceService_ComplicationRequestListener,
  complicationData : T?,
) -> Unit raise @JniRuntime.JniError {
  let held0 = match complicationData {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data().as_jobject()
  }
  m_complication_data_source_service_complication_request_listener__on_complication_data.invoke_void_obj(
    self.0,
    held0,
  )
  @JniRuntime.check_jni()
}

///|
let m_complication_data_source_service_complication_request_listener__on_complication_data_timeline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceService$ComplicationRequestListener",
  b"onComplicationDataTimeline", b"(Landroidx/wear/watchface/complications/datasource/ComplicationDataTimeline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceService.ComplicationRequestListener#onComplicationDataTimeline(androidx.wear.watchface.complications.datasource.ComplicationDataTimeline)>
pub fn[T : IsComplicationDataTimeline] ComplicationDataSourceService_ComplicationRequestListener::on_complication_data_timeline(
  self : ComplicationDataSourceService_ComplicationRequestListener,
  complication_data_timeline : T?,
) -> Unit raise @JniRuntime.JniError {
  let held0 = match complication_data_timeline {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data_timeline().as_jobject()
  }
  m_complication_data_source_service_complication_request_listener__on_complication_data_timeline.invoke_void_obj(
    self.0,
    held0,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDataSourceService_ComplicationRequestListener::cast(
  obj : T,
) -> ComplicationDataSourceService_ComplicationRequestListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.complications.datasource.ComplicationDataSourceService$ComplicationRequestListener.onComplicationData`.
pub fn ComplicationDataSourceService_ComplicationRequestListener::implement(
  on_complication_data : (
    @AndroidxWearWatchfaceComplicationsData.ComplicationData?,
  ) -> Unit raise?,
) -> ComplicationDataSourceService_ComplicationRequestListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceService$ComplicationRequestListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onComplicationData(Landroidx/wear/watchface/complications/data/ComplicationData;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidxWearWatchfaceComplicationsData.ComplicationData? = match
          __args[0] {
          None => None
          Some(obj) =>
            Some(
              @AndroidxWearWatchfaceComplicationsData.ComplicationData::from_jobject(
                obj,
              ),
            )
        }
        on_complication_data(__a0)
        None
      } else {
        None
      }
    },
  )
  ComplicationDataSourceService_ComplicationRequestListener::from_jobject(
    __proxy,
  )
}
