///|
/// Information you can set and retrieve about the current activity within the recent task list.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription>
/// java: android.app.ActivityManager$TaskDescription
pub struct ActivityManager_TaskDescription(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_TaskDescription with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_TaskDescription with fn from_jobject(
  obj,
) {
  ActivityManager_TaskDescription(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_TaskDescription with fn static_class_name() {
  Some(b"android/app/ActivityManager$TaskDescription")
}

///|
pub impl Eq for ActivityManager_TaskDescription with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_TaskDescription with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_TaskDescription with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_TaskDescription with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_TaskDescription with Eq::{equal, not_equal}

///|
pub extend ActivityManager_TaskDescription with Hash::{hash_combine, hash}

///|
pub extend ActivityManager_TaskDescription with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager_TaskDescription with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityManager_TaskDescription",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_TaskDescription with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_TaskDescription {
  fn as_activity_manager_task_description(Self) -> ActivityManager_TaskDescription
}

///|
pub impl IsActivityManager_TaskDescription for ActivityManager_TaskDescription with fn as_activity_manager_task_description(
  self,
) {
  self
}

///|
pub extend ActivityManager_TaskDescription with IsActivityManager_TaskDescription::{
  as_activity_manager_task_description,
}

///|
pub impl @AndroidOs.IsParcelable for ActivityManager_TaskDescription with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityManager_TaskDescription with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_TaskDescription with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_TaskDescription with @JavaLang.IsObject::{as_object}

///|
let f_activity_manager_task_description__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$TaskDescription", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ActivityManager$TaskDescription;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#CREATOR>
pub fn ActivityManager_TaskDescription::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_manager_task_description__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_activity_manager_task_description__background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"getBackgroundColor", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#getBackgroundColor()>
pub fn ActivityManager_TaskDescription::background_color(
  self : ActivityManager_TaskDescription,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description__background_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ActivityManager_TaskDescription::background_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#describeContents()>
pub fn ActivityManager_TaskDescription::describe_contents(
  self : ActivityManager_TaskDescription,
) -> Int32 {
  let value = m_activity_manager_task_description__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_task_description__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ActivityManager_TaskDescription::equals(
  self : ActivityManager_TaskDescription,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_activity_manager_task_description__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_activity_manager_task_description__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#hashCode()>
pub fn ActivityManager_TaskDescription::hash_code(
  self : ActivityManager_TaskDescription,
) -> Int32 {
  let value = m_activity_manager_task_description__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_task_description__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"getIcon", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#getIcon()>
pub fn ActivityManager_TaskDescription::icon(
  self : ActivityManager_TaskDescription,
) -> @AndroidGraphics.Bitmap? {
  let value = m_activity_manager_task_description__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_activity_manager_task_description__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"getLabel", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#getLabel()>
pub fn ActivityManager_TaskDescription::label(
  self : ActivityManager_TaskDescription,
) -> String? {
  let value = m_activity_manager_task_description__label.invoke_string_0(self.0)
  value
}

///|
let m_activity_manager_task_description__navigation_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"getNavigationBarColor", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#getNavigationBarColor()>
pub fn ActivityManager_TaskDescription::navigation_bar_color(
  self : ActivityManager_TaskDescription,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description__navigation_bar_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ActivityManager_TaskDescription::navigation_bar_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"<init>", b"()V", false,
)

///|
/// Creates an empty TaskDescription.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#TaskDescription()>
pub fn ActivityManager_TaskDescription::new() -> ActivityManager_TaskDescription {
  let made = m_activity_manager_task_description__new.invoke_new_0()
  match made {
    Some(obj) => ActivityManager_TaskDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_manager_task_description__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Creates the TaskDescription to the specified values.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#TaskDescription(java.lang.String)>
pub fn ActivityManager_TaskDescription::new_string(
  label : String,
) -> ActivityManager_TaskDescription {
  let args = m_activity_manager_task_description__new_string.borrow_args(1)
  args.set_string(0, label)
  let made = m_activity_manager_task_description__new_string.invoke_new(args)
  args.drop_locals()
  m_activity_manager_task_description__new_string.release_args()
  match made {
    Some(obj) => ActivityManager_TaskDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_manager_task_description__new_string_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"<init>", b"(Ljava/lang/String;Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Creates the TaskDescription to the specified values.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#TaskDescription(java.lang.String,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] ActivityManager_TaskDescription::new_string_bitmap(
  label : String,
  icon : T,
) -> ActivityManager_TaskDescription {
  let args = m_activity_manager_task_description__new_string_bitmap.borrow_args(
    2,
  )
  args.set_string(0, label)
  let held1 = icon.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  let made = m_activity_manager_task_description__new_string_bitmap.invoke_new(
    args,
  )
  args.drop_locals()
  m_activity_manager_task_description__new_string_bitmap.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ActivityManager_TaskDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_manager_task_description__new_string_bitmap_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"<init>", b"(Ljava/lang/String;Landroid/graphics/Bitmap;I)V",
  false,
)

///|
/// Creates the TaskDescription to the specified values.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#TaskDescription(java.lang.String,%20android.graphics.Bitmap,%20int)>
pub fn[T : @AndroidGraphics.IsBitmap] ActivityManager_TaskDescription::new_string_bitmap_int(
  label : String,
  icon : T,
  color_primary : Int32,
) -> ActivityManager_TaskDescription {
  let args = m_activity_manager_task_description__new_string_bitmap_int.borrow_args(
    3,
  )
  args.set_string(0, label)
  let held1 = icon.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, color_primary)
  let made = m_activity_manager_task_description__new_string_bitmap_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_activity_manager_task_description__new_string_bitmap_int.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ActivityManager_TaskDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_manager_task_description__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"<init>", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Creates the TaskDescription to the specified values.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#TaskDescription(java.lang.String,%20int)>
pub fn ActivityManager_TaskDescription::new_string_int(
  label : String,
  icon_res : Int32,
) -> ActivityManager_TaskDescription raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_activity_manager_task_description__new_string_int.borrow_args(2)
  args.set_string(0, label)
  args.set_i32(1, icon_res)
  let made = m_activity_manager_task_description__new_string_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_activity_manager_task_description__new_string_int.release_args()
  match made {
    Some(obj) => ActivityManager_TaskDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ActivityManager_TaskDescription::new_string_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_activity_manager_task_description__new_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"<init>", b"(Ljava/lang/String;II)V",
  false,
)

///|
/// Creates the TaskDescription to the specified values.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#TaskDescription(java.lang.String,%20int,%20int)>
pub fn ActivityManager_TaskDescription::new_string_int_int(
  label : String,
  icon_res : Int32,
  color_primary : Int32,
) -> ActivityManager_TaskDescription raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_activity_manager_task_description__new_string_int_int.borrow_args(
    3,
  )
  args.set_string(0, label)
  args.set_i32(1, icon_res)
  args.set_i32(2, color_primary)
  let made = m_activity_manager_task_description__new_string_int_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_activity_manager_task_description__new_string_int_int.release_args()
  match made {
    Some(obj) => ActivityManager_TaskDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ActivityManager_TaskDescription::new_string_int_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_activity_manager_task_description__new_task_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"<init>", b"(Landroid/app/ActivityManager$TaskDescription;)V",
  false,
)

///|
/// Creates a copy of another TaskDescription.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#TaskDescription(android.app.ActivityManager.TaskDescription)>
pub fn[T : IsActivityManager_TaskDescription] ActivityManager_TaskDescription::new_task_description(
  td : T,
) -> ActivityManager_TaskDescription {
  let made = m_activity_manager_task_description__new_task_description.invoke_new_obj(
    td.as_activity_manager_task_description().as_jobject(),
  )
  match made {
    Some(obj) => ActivityManager_TaskDescription::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_manager_task_description__primary_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"getPrimaryColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#getPrimaryColor()>
pub fn ActivityManager_TaskDescription::primary_color(
  self : ActivityManager_TaskDescription,
) -> Int32 {
  let value = m_activity_manager_task_description__primary_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_task_description__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_TaskDescription::read_from_parcel(
  self : ActivityManager_TaskDescription,
  source : T,
) -> Unit {
  m_activity_manager_task_description__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_activity_manager_task_description__status_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"getStatusBarColor", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#getStatusBarColor()>
pub fn ActivityManager_TaskDescription::status_bar_color(
  self : ActivityManager_TaskDescription,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description__status_bar_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ActivityManager_TaskDescription::status_bar_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#toString()>
pub fn ActivityManager_TaskDescription::to_string_(
  self : ActivityManager_TaskDescription,
) -> String? {
  let value = m_activity_manager_task_description__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_task_description__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_TaskDescription::write_to_parcel(
  self : ActivityManager_TaskDescription,
  dest : T,
  flags : Int32,
) -> Unit {
  m_activity_manager_task_description__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_TaskDescription::cast(
  obj : T,
) -> ActivityManager_TaskDescription? {
  @JniRuntime.cast(obj.as_jobject())
}
