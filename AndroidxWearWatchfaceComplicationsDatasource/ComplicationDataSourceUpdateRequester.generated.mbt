///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester>
/// java: androidx.wear.watchface.complications.datasource.ComplicationDataSourceUpdateRequester
pub struct ComplicationDataSourceUpdateRequester(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceUpdateRequester with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceUpdateRequester with fn from_jobject(
  obj,
) {
  ComplicationDataSourceUpdateRequester(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataSourceUpdateRequester with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester",
  )
}

///|
pub impl Eq for ComplicationDataSourceUpdateRequester with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDataSourceUpdateRequester with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDataSourceUpdateRequester with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDataSourceUpdateRequester with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDataSourceUpdateRequester with Eq::{equal, not_equal}

///|
pub extend ComplicationDataSourceUpdateRequester with Hash::{hash_combine, hash}

///|
pub extend ComplicationDataSourceUpdateRequester with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationDataSourceUpdateRequester with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationDataSourceUpdateRequester",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDataSourceUpdateRequester with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationDataSourceUpdateRequester {
  fn as_complication_data_source_update_requester(Self) -> ComplicationDataSourceUpdateRequester
}

///|
pub impl IsComplicationDataSourceUpdateRequester for ComplicationDataSourceUpdateRequester with fn as_complication_data_source_update_requester(
  self,
) {
  self
}

///|
pub extend ComplicationDataSourceUpdateRequester with IsComplicationDataSourceUpdateRequester::{
  as_complication_data_source_update_requester,
}

///|
pub impl @JavaLang.IsObject for ComplicationDataSourceUpdateRequester with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDataSourceUpdateRequester with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#ACTION_REQUEST_UPDATE>
pub const ComplicationDataSourceUpdateRequester_ACTION_REQUEST_UPDATE : String = "android.support.wearable.complications.ACTION_REQUEST_UPDATE"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#ACTION_REQUEST_UPDATE_ALL>
pub const ComplicationDataSourceUpdateRequester_ACTION_REQUEST_UPDATE_ALL : String = "android.support.wearable.complications.ACTION_REQUEST_UPDATE_ALL"

///|
let f_complication_data_source_update_requester__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester",
  b"Companion", b"Landroidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#Companion>
pub fn ComplicationDataSourceUpdateRequester::get_companion() -> ComplicationDataSourceUpdateRequester_Companion {
  match
    f_complication_data_source_update_requester__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationDataSourceUpdateRequester_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      ComplicationDataSourceUpdateRequester_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#EXTRA_COMPLICATION_IDS>
pub const ComplicationDataSourceUpdateRequester_EXTRA_COMPLICATION_IDS : String = "android.support.wearable.complications.EXTRA_COMPLICATION_IDS"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#EXTRA_PROVIDER_COMPONENT>
pub const ComplicationDataSourceUpdateRequester_EXTRA_PROVIDER_COMPONENT : String = "android.support.wearable.complications.EXTRA_PROVIDER_COMPONENT"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#UPDATE_REQUEST_RECEIVER_PACKAGE>
pub const ComplicationDataSourceUpdateRequester_UPDATE_REQUEST_RECEIVER_PACKAGE : String = "com.google.android.wearable.app"

///|
let m_complication_data_source_update_requester__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester",
  b"create", b"(Landroid/content/Context;Landroid/content/ComponentName;)Landroidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#create(android.content.Context,%20android.content.ComponentName)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsComponentName] ComplicationDataSourceUpdateRequester::create(
  context : T0,
  complication_data_source_component : T1,
) -> ComplicationDataSourceUpdateRequester {
  let args = m_complication_data_source_update_requester__create.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = complication_data_source_component
    .as_component_name()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_complication_data_source_update_requester__create.invoke_static_obj(
    args,
  )
  m_complication_data_source_update_requester__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationDataSourceUpdateRequester::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ComplicationDataSourceUpdateRequester::from_jobject(obj)
  }
}

///|
let m_complication_data_source_update_requester__request_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester",
  b"requestUpdate", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#requestUpdate(int[])>
pub fn ComplicationDataSourceUpdateRequester::request_update(
  self : ComplicationDataSourceUpdateRequester,
  complicationInstanceIds : @JniRuntime.JIntArray,
) -> Unit {
  m_complication_data_source_update_requester__request_update.invoke_void_obj(
    self.0,
    complicationInstanceIds.as_jobject(),
  )
}

///|
let m_complication_data_source_update_requester__request_update_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester",
  b"requestUpdateAll", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester#requestUpdateAll()>
pub fn ComplicationDataSourceUpdateRequester::request_update_all(
  self : ComplicationDataSourceUpdateRequester,
) -> Unit {
  m_complication_data_source_update_requester__request_update_all.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDataSourceUpdateRequester::cast(
  obj : T,
) -> ComplicationDataSourceUpdateRequester? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.complications.datasource.ComplicationDataSourceUpdateRequester`.
pub fn ComplicationDataSourceUpdateRequester::implement(
  request_update_all? : () -> Unit raise?,
  request_update? : (@JniRuntime.JIntArray) -> Unit raise?,
) -> ComplicationDataSourceUpdateRequester raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceUpdateRequester",
    ],
    (__sig, __args) => {
      if __sig == "requestUpdateAll()V" {
        match request_update_all {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "requestUpdate([I)V" && __args.length() >= 1 {
        match request_update {
          None => None
          Some(__cb) => {
            let __a0 : @JniRuntime.JIntArray = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ComplicationDataSourceUpdateRequester::from_jobject(__proxy)
}
