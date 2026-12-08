///|
/// Defines a sorter that is responsible for sorting the activities based on the provided historical choices and an intent.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivitySorter>
/// java: androidx.appcompat.widget.ActivityChooserModel$ActivitySorter
pub struct ActivityChooserModel_ActivitySorter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivitySorter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivitySorter with fn from_jobject(
  obj,
) {
  ActivityChooserModel_ActivitySorter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivitySorter with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ActivityChooserModel$ActivitySorter")
}

///|
pub impl Eq for ActivityChooserModel_ActivitySorter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityChooserModel_ActivitySorter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityChooserModel_ActivitySorter with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityChooserModel_ActivitySorter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityChooserModel_ActivitySorter with Eq::{equal, not_equal}

///|
pub extend ActivityChooserModel_ActivitySorter with Hash::{hash_combine, hash}

///|
pub extend ActivityChooserModel_ActivitySorter with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityChooserModel_ActivitySorter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityChooserModel_ActivitySorter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityChooserModel_ActivitySorter with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityChooserModel_ActivitySorter {
  fn as_activity_chooser_model_activity_sorter(Self) -> ActivityChooserModel_ActivitySorter
}

///|
pub impl IsActivityChooserModel_ActivitySorter for ActivityChooserModel_ActivitySorter with fn as_activity_chooser_model_activity_sorter(
  self,
) {
  self
}

///|
pub extend ActivityChooserModel_ActivitySorter with IsActivityChooserModel_ActivitySorter::{
  as_activity_chooser_model_activity_sorter,
}

///|
pub impl @JavaLang.IsObject for ActivityChooserModel_ActivitySorter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityChooserModel_ActivitySorter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_chooser_model_activity_sorter__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$ActivitySorter", b"sort", b"(Landroid/content/Intent;Ljava/util/List;Ljava/util/List;)V",
  false,
)

///|
/// Sorts the activities in descending order of relevance based on previous history and an intent.
/// signature: (Landroid/content/Intent;Ljava/util/List<Landroidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo;>;Ljava/util/List<Landroidx/appcompat/widget/ActivityChooserModel$HistoricalRecord;>;)V
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivitySorter#sort(android.content.Intent,%20java.util.List,%20java.util.List)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @JavaUtil.IsList,
  T2 : @JavaUtil.IsList,
] ActivityChooserModel_ActivitySorter::sort(
  self : ActivityChooserModel_ActivitySorter,
  intent : T0,
  activities : T1,
  historical_records : T2,
) -> Unit {
  let args = m_activity_chooser_model_activity_sorter__sort.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = activities.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = historical_records.as_list().as_jobject()
  args.set_obj(2, held2)
  m_activity_chooser_model_activity_sorter__sort.invoke_void(self.0, args)
  m_activity_chooser_model_activity_sorter__sort.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityChooserModel_ActivitySorter::cast(
  obj : T,
) -> ActivityChooserModel_ActivitySorter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.ActivityChooserModel$ActivitySorter.sort`.
pub fn ActivityChooserModel_ActivitySorter::implement(
  sort : (
    @AndroidContent.Intent?,
    @JavaUtil.List[@JniRuntime.JObject]?,
    @JavaUtil.List[@JniRuntime.JObject]?,
  ) -> Unit raise?,
) -> ActivityChooserModel_ActivitySorter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/ActivityChooserModel$ActivitySorter"],
    (__sig, __args) => {
      if __sig ==
        "sort(Landroid/content/Intent;Ljava/util/List;Ljava/util/List;)V" &&
        __args.length() >= 3 {
        let __a0 : @AndroidContent.Intent? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
        }
        let __a1 : @JavaUtil.List[@JniRuntime.JObject]? = match __args[1] {
          None => None
          Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
        }
        let __a2 : @JavaUtil.List[@JniRuntime.JObject]? = match __args[2] {
          None => None
          Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
        }
        sort(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  ActivityChooserModel_ActivitySorter::from_jobject(__proxy)
}
