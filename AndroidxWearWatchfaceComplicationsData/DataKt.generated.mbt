///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt>
/// java: androidx.wear.watchface.complications.data.DataKt
pub struct DataKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DataKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DataKt with fn from_jobject(obj) {
  DataKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for DataKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/DataKt")
}

///|
pub impl Eq for DataKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DataKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DataKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DataKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DataKt with Eq::{equal, not_equal}

///|
pub extend DataKt with Hash::{hash_combine, hash}

///|
pub extend DataKt with Show::{output, to_string}

///|
pub impl @debug.Debug for DataKt with fn to_repr(self) {
  @debug.Repr::opaque_("DataKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DataKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsDataKt {
  fn as_data_kt(Self) -> DataKt
}

///|
pub impl IsDataKt for DataKt with fn as_data_kt(self) {
  self
}

///|
pub extend DataKt with IsDataKt::{as_data_kt}

///|
pub impl @JavaLang.IsObject for DataKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DataKt with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#TAG>
pub const DataKt_TAG : String = "Data.kt"

///|
let m_data_kt__add_text_and_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DataKt", b"addTextAndTitle", b"(Landroid/support/wearable/complications/ComplicationTextTemplate$Builder;Landroidx/wear/watchface/complications/data/ComplicationText;Landroidx/wear/watchface/complications/data/ComplicationText;)Landroid/support/wearable/complications/ComplicationTextTemplate$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#addTextAndTitle(android.support.wearable.complications.ComplicationTextTemplate.Builder,%20androidx.wear.watchface.complications.data.ComplicationText,%20androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[
  T0 : @AndroidSupportWearableComplications.IsComplicationTextTemplate_Builder,
  T1 : IsComplicationText,
  T2 : IsComplicationText,
] DataKt::add_text_and_title(
  receiver : T0,
  text : T1?,
  title : T2?,
) -> @AndroidSupportWearableComplications.ComplicationTextTemplate_Builder {
  let args = m_data_kt__add_text_and_title.borrow_args(3)
  let held0 = receiver.as_complication_text_template_builder().as_jobject()
  args.set_obj(0, held0)
  let held1 = match text {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match title {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_text().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_data_kt__add_text_and_title.invoke_static_obj(args)
  m_data_kt__add_text_and_title.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableComplications.ComplicationTextTemplate_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableComplications.ComplicationTextTemplate_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_data_kt__as_plain_wire_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DataKt", b"asPlainWireComplicationData",
  b"(Landroidx/wear/watchface/complications/data/ComplicationType;)Landroid/support/wearable/complications/ComplicationData;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#asPlainWireComplicationData(androidx.wear.watchface.complications.data.ComplicationType)>
pub fn[T : IsComplicationType] DataKt::as_plain_wire_complication_data(
  type_ : T,
) -> @AndroidSupportWearableComplications.ComplicationData {
  let value = m_data_kt__as_plain_wire_complication_data.invoke_static_obj_obj(
    type_.as_complication_type().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableComplications.ComplicationData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableComplications.ComplicationData::from_jobject(obj)
  }
}

///|
let m_data_kt__build_or_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DataKt", b"buildOrNull", b"(Landroid/support/wearable/complications/ComplicationTextTemplate$Builder;)Landroid/support/wearable/complications/TimeDependentText;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#buildOrNull(android.support.wearable.complications.ComplicationTextTemplate.Builder)>
pub fn[
  T : @AndroidSupportWearableComplications.IsComplicationTextTemplate_Builder,
] DataKt::build_or_null(
  receiver : T,
) -> @AndroidSupportWearableComplications.TimeDependentText? {
  let value = m_data_kt__build_or_null.invoke_static_obj_obj(
    receiver.as_complication_text_template_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidSupportWearableComplications.TimeDependentText::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_data_kt__empty_to_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DataKt", b"emptyToNull", b"(Landroidx/wear/watchface/complications/data/ComplicationText;)Landroidx/wear/watchface/complications/data/ComplicationText;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#emptyToNull(androidx.wear.watchface.complications.data.ComplicationText)>
pub fn[T : IsComplicationText] DataKt::empty_to_null(
  receiver : T,
) -> ComplicationText? {
  let value = m_data_kt__empty_to_null.invoke_static_obj_obj(
    receiver.as_complication_text().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationText::from_jobject(obj))
  }
}

///|
let m_data_kt__set_valid_time_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DataKt", b"setValidTimeRange", b"(Landroidx/wear/watchface/complications/data/TimeRange;Landroid/support/wearable/complications/ComplicationData$Builder;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#setValidTimeRange(androidx.wear.watchface.complications.data.TimeRange,%20android.support.wearable.complications.ComplicationData.Builder)>
pub fn[
  T0 : IsTimeRange,
  T1 : @AndroidSupportWearableComplications.IsComplicationData_Builder,
] DataKt::set_valid_time_range(
  valid_time_range : T0?,
  data : T1,
) -> Unit {
  let args = m_data_kt__set_valid_time_range.borrow_args(2)
  let held0 = match valid_time_range {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_range().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = data.as_complication_data_builder().as_jobject()
  args.set_obj(1, held1)
  m_data_kt__set_valid_time_range.invoke_static_void(args)
  m_data_kt__set_valid_time_range.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_data_kt__to_api_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DataKt", b"toApiComplicationData",
  b"(Landroid/support/wearable/complications/ComplicationData;)Landroidx/wear/watchface/complications/data/ComplicationData;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#toApiComplicationData(android.support.wearable.complications.ComplicationData)>
pub fn[T : @AndroidSupportWearableComplications.IsComplicationData] DataKt::to_api_complication_data(
  receiver : T,
) -> ComplicationData {
  let value = m_data_kt__to_api_complication_data.invoke_static_obj_obj(
    receiver.as_complication_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationData::from_jobject(obj)
  }
}

///|
let m_data_kt__to_placeholder_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DataKt", b"toPlaceholderComplicationData",
  b"(Landroid/support/wearable/complications/ComplicationData;)Landroidx/wear/watchface/complications/data/ComplicationData;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#toPlaceholderComplicationData(android.support.wearable.complications.ComplicationData)>
pub fn[T : @AndroidSupportWearableComplications.IsComplicationData] DataKt::to_placeholder_complication_data(
  receiver : T,
) -> ComplicationData? {
  let value = m_data_kt__to_placeholder_complication_data.invoke_static_obj_obj(
    receiver.as_complication_data().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationData::from_jobject(obj))
  }
}

///|
let m_data_kt__to_typed_api_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DataKt", b"toTypedApiComplicationData",
  b"(Landroid/support/wearable/complications/ComplicationData;)Landroidx/wear/watchface/complications/data/ComplicationData;",
  true,
)

///|
/// signature: <T:Landroidx/wear/watchface/complications/data/ComplicationData;>(Landroid/support/wearable/complications/ComplicationData;)TT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DataKt#toTypedApiComplicationData(android.support.wearable.complications.ComplicationData)>
pub fn[W : @AndroidSupportWearableComplications.IsComplicationData] DataKt::to_typed_api_complication_data(
  receiver : W,
) -> ComplicationData {
  let value = m_data_kt__to_typed_api_complication_data.invoke_static_obj_obj(
    receiver.as_complication_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationData::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DataKt::cast(obj : T) -> DataKt? {
  @JniRuntime.cast(obj.as_jobject())
}
