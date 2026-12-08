///|
/// Represents a record in the history.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord>
/// java: androidx.appcompat.widget.ActivityChooserModel$HistoricalRecord
pub struct ActivityChooserModel_HistoricalRecord(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_HistoricalRecord with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_HistoricalRecord with fn from_jobject(
  obj,
) {
  ActivityChooserModel_HistoricalRecord(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_HistoricalRecord with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord")
}

///|
pub impl Eq for ActivityChooserModel_HistoricalRecord with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityChooserModel_HistoricalRecord with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityChooserModel_HistoricalRecord with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityChooserModel_HistoricalRecord with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityChooserModel_HistoricalRecord with Eq::{equal, not_equal}

///|
pub extend ActivityChooserModel_HistoricalRecord with Hash::{hash_combine, hash}

///|
pub extend ActivityChooserModel_HistoricalRecord with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityChooserModel_HistoricalRecord with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityChooserModel_HistoricalRecord",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityChooserModel_HistoricalRecord with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityChooserModel_HistoricalRecord {
  fn as_activity_chooser_model_historical_record(Self) -> ActivityChooserModel_HistoricalRecord
}

///|
pub impl IsActivityChooserModel_HistoricalRecord for ActivityChooserModel_HistoricalRecord with fn as_activity_chooser_model_historical_record(
  self,
) {
  self
}

///|
pub extend ActivityChooserModel_HistoricalRecord with IsActivityChooserModel_HistoricalRecord::{
  as_activity_chooser_model_historical_record,
}

///|
pub impl @JavaLang.IsObject for ActivityChooserModel_HistoricalRecord with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityChooserModel_HistoricalRecord with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_chooser_model_historical_record__activity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord", b"activity",
  b"Landroid/content/ComponentName;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord#activity>
pub fn ActivityChooserModel_HistoricalRecord::get_activity(
  self : ActivityChooserModel_HistoricalRecord,
) -> @AndroidContent.ComponentName? {
  match f_activity_chooser_model_historical_record__activity.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let f_activity_chooser_model_historical_record__time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord", b"time", b"J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord#time>
pub fn ActivityChooserModel_HistoricalRecord::get_time(
  self : ActivityChooserModel_HistoricalRecord,
) -> Int64 {
  f_activity_chooser_model_historical_record__time.get_i64(self.0)
}

///|
let f_activity_chooser_model_historical_record__weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord", b"weight",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord#weight>
pub fn ActivityChooserModel_HistoricalRecord::get_weight(
  self : ActivityChooserModel_HistoricalRecord,
) -> Float {
  f_activity_chooser_model_historical_record__weight.get_f32(self.0)
}

///|
let m_activity_chooser_model_historical_record__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ActivityChooserModel_HistoricalRecord::equals(
  self : ActivityChooserModel_HistoricalRecord,
  obj : T,
) -> Bool {
  let value = m_activity_chooser_model_historical_record__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_activity_chooser_model_historical_record__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord#hashCode()>
pub fn ActivityChooserModel_HistoricalRecord::hash_code(
  self : ActivityChooserModel_HistoricalRecord,
) -> Int32 {
  let value = m_activity_chooser_model_historical_record__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_chooser_model_historical_record__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord", b"<init>",
  b"(Landroid/content/ComponentName;JF)V", false,
)

///|
/// Creates a new instance.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord#HistoricalRecord(android.content.ComponentName,%20long,%20float)>
pub fn[T : @AndroidContent.IsComponentName] ActivityChooserModel_HistoricalRecord::new(
  activity_name : T,
  time : Int64,
  weight : Float,
) -> ActivityChooserModel_HistoricalRecord {
  let args = m_activity_chooser_model_historical_record__new.borrow_args(3)
  let held0 = activity_name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, time)
  args.set_f32(2, weight)
  let made = m_activity_chooser_model_historical_record__new.invoke_new(args)
  m_activity_chooser_model_historical_record__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ActivityChooserModel_HistoricalRecord::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityChooserModel_HistoricalRecord::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_chooser_model_historical_record__new_string_long_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord", b"<init>",
  b"(Ljava/lang/String;JF)V", false,
)

///|
/// Creates a new instance.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord#HistoricalRecord(java.lang.String,%20long,%20float)>
pub fn ActivityChooserModel_HistoricalRecord::new_string_long_float(
  activity_name : String,
  time : Int64,
  weight : Float,
) -> ActivityChooserModel_HistoricalRecord {
  let args = m_activity_chooser_model_historical_record__new_string_long_float.borrow_args(
    3,
  )
  args.set_string(0, activity_name)
  args.set_i64(1, time)
  args.set_f32(2, weight)
  let made = m_activity_chooser_model_historical_record__new_string_long_float.invoke_new(
    args,
  )
  args.drop_locals()
  m_activity_chooser_model_historical_record__new_string_long_float.release_args()
  match made {
    Some(obj) => ActivityChooserModel_HistoricalRecord::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityChooserModel_HistoricalRecord::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_chooser_model_historical_record__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$HistoricalRecord", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.HistoricalRecord#toString()>
pub fn ActivityChooserModel_HistoricalRecord::to_string_(
  self : ActivityChooserModel_HistoricalRecord,
) -> String? {
  let value = m_activity_chooser_model_historical_record__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityChooserModel_HistoricalRecord::cast(
  obj : T,
) -> ActivityChooserModel_HistoricalRecord? {
  @JniRuntime.cast(obj.as_jobject())
}
