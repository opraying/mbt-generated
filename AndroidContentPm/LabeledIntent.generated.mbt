///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent>
/// java: android.content.pm.LabeledIntent
pub struct LabeledIntent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LabeledIntent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LabeledIntent with fn from_jobject(obj) {
  LabeledIntent(obj)
}

///|
pub impl @JniRuntime.JavaObject for LabeledIntent with fn static_class_name() {
  Some(b"android/content/pm/LabeledIntent")
}

///|
pub impl Eq for LabeledIntent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LabeledIntent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LabeledIntent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LabeledIntent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LabeledIntent with Eq::{equal, not_equal}

///|
pub extend LabeledIntent with Hash::{hash_combine, hash}

///|
pub extend LabeledIntent with Show::{output, to_string}

///|
pub impl @debug.Debug for LabeledIntent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LabeledIntent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LabeledIntent with @debug.Debug::{to_repr}

///|
pub(open) trait IsLabeledIntent {
  fn as_labeled_intent(Self) -> LabeledIntent
}

///|
pub impl IsLabeledIntent for LabeledIntent with fn as_labeled_intent(self) {
  self
}

///|
pub extend LabeledIntent with IsLabeledIntent::{as_labeled_intent}

///|
pub impl @AndroidContent.IsIntent for LabeledIntent with fn as_intent(self) {
  @AndroidContent.Intent::from_jobject(self.0)
}

///|
pub extend LabeledIntent with @AndroidContent.IsIntent::{as_intent}

///|
pub impl @AndroidOs.IsParcelable for LabeledIntent with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LabeledIntent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsCloneable for LabeledIntent with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend LabeledIntent with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for LabeledIntent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LabeledIntent with @JavaLang.IsObject::{as_object}

///|
let f_labeled_intent__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/LabeledIntent", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/LabeledIntent;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#CREATOR>
pub fn LabeledIntent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_labeled_intent__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_labeled_intent__icon_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"getIconResource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#getIconResource()>
pub fn LabeledIntent::icon_resource(self : LabeledIntent) -> Int32 {
  let value = m_labeled_intent__icon_resource.invoke_i32_0(self.0)
  value
}

///|
let m_labeled_intent__label_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"getLabelResource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#getLabelResource()>
pub fn LabeledIntent::label_resource(self : LabeledIntent) -> Int32 {
  let value = m_labeled_intent__label_resource.invoke_i32_0(self.0)
  value
}

///|
let m_labeled_intent__load_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"loadIcon", b"(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] LabeledIntent::load_icon(
  self : LabeledIntent,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_labeled_intent__load_icon.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_labeled_intent__load_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"loadLabel", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] LabeledIntent::load_label(
  self : LabeledIntent,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_labeled_intent__load_label.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_labeled_intent__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"<init>", b"(Ljava/lang/String;Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#LabeledIntent(java.lang.String,%20java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] LabeledIntent::new(
  source_package : String,
  non_localized_label : T,
  icon : Int32,
) -> LabeledIntent {
  let args = m_labeled_intent__new.borrow_args(3)
  args.set_string(0, source_package)
  let held1 = non_localized_label.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, icon)
  let made = m_labeled_intent__new.invoke_new(args)
  args.drop_locals()
  m_labeled_intent__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LabeledIntent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LabeledIntent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_labeled_intent__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"<init>", b"(Ljava/lang/String;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#LabeledIntent(java.lang.String,%20int,%20int)>
pub fn LabeledIntent::new_int_int(
  source_package : String,
  label_res : Int32,
  icon : Int32,
) -> LabeledIntent {
  let args = m_labeled_intent__new_int_int.borrow_args(3)
  args.set_string(0, source_package)
  args.set_i32(1, label_res)
  args.set_i32(2, icon)
  let made = m_labeled_intent__new_int_int.invoke_new(args)
  args.drop_locals()
  m_labeled_intent__new_int_int.release_args()
  match made {
    Some(obj) => LabeledIntent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LabeledIntent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_labeled_intent__new_intent_string_char_sequence_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"<init>", b"(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#LabeledIntent(android.content.Intent,%20java.lang.String,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @JavaLang.ToCharSequence] LabeledIntent::new_intent_string_char_sequence_int(
  orig_intent : T0,
  source_package : String,
  non_localized_label : T2,
  icon : Int32,
) -> LabeledIntent {
  let args = m_labeled_intent__new_intent_string_char_sequence_int.borrow_args(
    4,
  )
  let held0 = orig_intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, source_package)
  let held2 = non_localized_label.to_char_sequence()
  args.set_obj(2, held2)
  args.set_i32(3, icon)
  let made = m_labeled_intent__new_intent_string_char_sequence_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_labeled_intent__new_intent_string_char_sequence_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => LabeledIntent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LabeledIntent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_labeled_intent__new_intent_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"<init>", b"(Landroid/content/Intent;Ljava/lang/String;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#LabeledIntent(android.content.Intent,%20java.lang.String,%20int,%20int)>
pub fn[T : @AndroidContent.IsIntent] LabeledIntent::new_intent_string_int_int(
  orig_intent : T,
  source_package : String,
  label_res : Int32,
  icon : Int32,
) -> LabeledIntent {
  let args = m_labeled_intent__new_intent_string_int_int.borrow_args(4)
  let held0 = orig_intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, source_package)
  args.set_i32(2, label_res)
  args.set_i32(3, icon)
  let made = m_labeled_intent__new_intent_string_int_int.invoke_new(args)
  args.drop_locals()
  m_labeled_intent__new_intent_string_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => LabeledIntent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LabeledIntent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_labeled_intent__non_localized_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"getNonLocalizedLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#getNonLocalizedLabel()>
pub fn LabeledIntent::non_localized_label(
  self : LabeledIntent,
) -> @JavaLang.CharSequence? {
  let value = m_labeled_intent__non_localized_label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_labeled_intent__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] LabeledIntent::read_from_parcel(
  self : LabeledIntent,
  in_ : T,
) -> Unit {
  m_labeled_intent__read_from_parcel.invoke_void_obj(
    self.0,
    in_.as_parcel().as_jobject(),
  )
}

///|
let m_labeled_intent__source_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"getSourcePackage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#getSourcePackage()>
pub fn LabeledIntent::source_package(self : LabeledIntent) -> String? {
  let value = m_labeled_intent__source_package.invoke_string_0(self.0)
  value
}

///|
let m_labeled_intent__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LabeledIntent", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LabeledIntent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LabeledIntent::write_to_parcel(
  self : LabeledIntent,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_labeled_intent__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LabeledIntent::cast(
  obj : T,
) -> LabeledIntent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#clone()>
pub fn LabeledIntent::clone(self : LabeledIntent) -> @JavaLang.Object? {
  self.as_intent().clone()
}

///|
/// Make a clone of only the parts of the Intent that are relevant for filter matching: the action, data, type, component, and categories.
/// Docs: <https://developer.android.com/reference/android/content/Intent#cloneFilter()>
pub fn LabeledIntent::clone_filter(
  self : LabeledIntent,
) -> @AndroidContent.Intent {
  self.as_intent().clone_filter()
}

///|
/// Retrieve the general action to be performed, such as `#ACTION_VIEW`.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getAction()>
pub fn LabeledIntent::action(self : LabeledIntent) -> String? {
  self.as_intent().action()
}

///|
/// Retrieve data this intent is operating on.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getData()>
pub fn LabeledIntent::data(self : LabeledIntent) -> @AndroidNet.Uri? {
  self.as_intent().data()
}

///|
/// The same as `#getData()`, but returns the URI as an encoded String.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getDataString()>
pub fn LabeledIntent::data_string(self : LabeledIntent) -> String? {
  self.as_intent().data_string()
}

///|
/// Return the scheme portion of the intent's data.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getScheme()>
pub fn LabeledIntent::scheme(self : LabeledIntent) -> String? {
  self.as_intent().scheme()
}

///|
/// Retrieve any explicit MIME type included in the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getType()>
pub fn LabeledIntent::get_type(self : LabeledIntent) -> String? {
  self.as_intent().get_type()
}

///|
/// Return the MIME data type of this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#resolveType(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LabeledIntent::resolve_type_context(
  self : LabeledIntent,
  context : T,
) -> String? {
  self.as_intent().resolve_type_context(context)
}

///|
/// Return the MIME data type of this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#resolveType(android.content.ContentResolver)>
pub fn[T : @AndroidContent.IsContentResolver] LabeledIntent::resolve_type(
  self : LabeledIntent,
  resolver : T,
) -> String? {
  self.as_intent().resolve_type(resolver)
}

///|
/// Return the MIME data type of this intent, only if it will be needed for intent resolution.
/// Docs: <https://developer.android.com/reference/android/content/Intent#resolveTypeIfNeeded(android.content.ContentResolver)>
pub fn[T : @AndroidContent.IsContentResolver] LabeledIntent::resolve_type_if_needed(
  self : LabeledIntent,
  resolver : T,
) -> String? {
  self.as_intent().resolve_type_if_needed(resolver)
}

///|
/// Retrieve the identifier for this Intent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIdentifier()>
pub fn LabeledIntent::identifier(
  self : LabeledIntent,
) -> String? raise @JniRuntime.JniError {
  self.as_intent().identifier()
}

///|
/// Check if a category exists in the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#hasCategory(java.lang.String)>
pub fn LabeledIntent::has_category(
  self : LabeledIntent,
  category : String,
) -> Bool {
  self.as_intent().has_category(category)
}

///|
/// Return the set of all categories in the intent.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCategories()>
pub fn LabeledIntent::categories(
  self : LabeledIntent,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_intent().categories()
}

///|
/// Return the specific selector associated with this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getSelector()>
pub fn LabeledIntent::selector(self : LabeledIntent) -> @AndroidContent.Intent? {
  self.as_intent().selector()
}

///|
/// Return the `ClipData` associated with this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getClipData()>
pub fn LabeledIntent::clip_data(
  self : LabeledIntent,
) -> @AndroidContent.ClipData? {
  self.as_intent().clip_data()
}

///|
/// Sets the ClassLoader that will be used when unmarshalling any Parcelable values from the extras of this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setExtrasClassLoader(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] LabeledIntent::set_extras_class_loader(
  self : LabeledIntent,
  loader : T?,
) -> Unit {
  self.as_intent().set_extras_class_loader(loader)
}

///|
/// Returns true if an extra value is associated with the given name.
/// Docs: <https://developer.android.com/reference/android/content/Intent#hasExtra(java.lang.String)>
pub fn LabeledIntent::has_extra(self : LabeledIntent, name : String) -> Bool {
  self.as_intent().has_extra(name)
}

///|
/// Returns true if the Intent's extras contain a parcelled file descriptor.
/// Docs: <https://developer.android.com/reference/android/content/Intent#hasFileDescriptors()>
pub fn LabeledIntent::has_file_descriptors(self : LabeledIntent) -> Bool {
  self.as_intent().has_file_descriptors()
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getBooleanExtra(java.lang.String,%20boolean)>
pub fn LabeledIntent::get_boolean_extra(
  self : LabeledIntent,
  name : String,
  default_value : Bool,
) -> Bool {
  self.as_intent().get_boolean_extra(name, default_value)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getByteExtra(java.lang.String,%20byte)>
pub fn LabeledIntent::get_byte_extra(
  self : LabeledIntent,
  name : String,
  default_value : Byte,
) -> Byte {
  self.as_intent().get_byte_extra(name, default_value)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getShortExtra(java.lang.String,%20short)>
pub fn LabeledIntent::get_short_extra(
  self : LabeledIntent,
  name : String,
  default_value : Int16,
) -> Int16 {
  self.as_intent().get_short_extra(name, default_value)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharExtra(java.lang.String,%20char)>
pub fn LabeledIntent::get_char_extra(
  self : LabeledIntent,
  name : String,
  default_value : UInt16,
) -> UInt16 {
  self.as_intent().get_char_extra(name, default_value)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIntExtra(java.lang.String,%20int)>
pub fn LabeledIntent::get_int_extra(
  self : LabeledIntent,
  name : String,
  default_value : Int32,
) -> Int32 {
  self.as_intent().get_int_extra(name, default_value)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getLongExtra(java.lang.String,%20long)>
pub fn LabeledIntent::get_long_extra(
  self : LabeledIntent,
  name : String,
  default_value : Int64,
) -> Int64 {
  self.as_intent().get_long_extra(name, default_value)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getFloatExtra(java.lang.String,%20float)>
pub fn LabeledIntent::get_float_extra(
  self : LabeledIntent,
  name : String,
  default_value : Float,
) -> Float {
  self.as_intent().get_float_extra(name, default_value)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getDoubleExtra(java.lang.String,%20double)>
pub fn LabeledIntent::get_double_extra(
  self : LabeledIntent,
  name : String,
  default_value : Double,
) -> Double {
  self.as_intent().get_double_extra(name, default_value)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getStringExtra(java.lang.String)>
pub fn LabeledIntent::get_string_extra(
  self : LabeledIntent,
  name : String,
) -> String? {
  self.as_intent().get_string_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharSequenceExtra(java.lang.String)>
pub fn LabeledIntent::get_char_sequence_extra(
  self : LabeledIntent,
  name : String,
) -> @JavaLang.CharSequence? {
  self.as_intent().get_char_sequence_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableExtra(java.lang.String)>
pub fn LabeledIntent::get_parcelable_extra(
  self : LabeledIntent,
  name : String,
) -> @AndroidOs.Parcelable? {
  self.as_intent().get_parcelable_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableExtra(java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] LabeledIntent::get_parcelable_extra_class(
  self : LabeledIntent,
  name : String?,
  clazz : @JavaLang.Class[T],
) -> T? raise @JniRuntime.JniError {
  self.as_intent().get_parcelable_extra_class(name, clazz)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_parcelable_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JObjectArray[@AndroidOs.Parcelable]? {
  self.as_intent().get_parcelable_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableArrayExtra(java.lang.String,%20java.lang.Class)>
pub fn[T] LabeledIntent::get_parcelable_array_extra_class(
  self : LabeledIntent,
  name : String?,
  clazz : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? raise @JniRuntime.JniError {
  self.as_intent().get_parcelable_array_extra_class(name, clazz)
}

///|
/// Retrieve extended data from the intent.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/lang/String;)Ljava/util/ArrayList<TT;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableArrayListExtra(java.lang.String)>
pub fn LabeledIntent::get_parcelable_array_list_extra(
  self : LabeledIntent,
  name : String,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  self.as_intent().get_parcelable_array_list_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<+TT;>;)Ljava/util/ArrayList<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableArrayListExtra(java.lang.String,%20java.lang.Class)>
pub fn[W : @JavaLang.IsClass] LabeledIntent::get_parcelable_array_list_extra_class(
  self : LabeledIntent,
  name : String?,
  clazz : W,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  self.as_intent().get_parcelable_array_list_extra_class(name, clazz)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getSerializableExtra(java.lang.String)>
pub fn LabeledIntent::get_serializable_extra(
  self : LabeledIntent,
  name : String,
) -> @JavaIo.Serializable? {
  self.as_intent().get_serializable_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// signature: <T::Ljava/io/Serializable;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getSerializableExtra(java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] LabeledIntent::get_serializable_extra_class(
  self : LabeledIntent,
  name : String?,
  clazz : @JavaLang.Class[T],
) -> T? raise @JniRuntime.JniError {
  self.as_intent().get_serializable_extra_class(name, clazz)
}

///|
/// Retrieve extended data from the intent.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIntegerArrayListExtra(java.lang.String)>
pub fn LabeledIntent::get_integer_array_list_extra(
  self : LabeledIntent,
  name : String,
) -> @JavaUtil.ArrayList[@JavaLang.Integer]? {
  self.as_intent().get_integer_array_list_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getStringArrayListExtra(java.lang.String)>
pub fn LabeledIntent::get_string_array_list_extra(
  self : LabeledIntent,
  name : String,
) -> @JavaUtil.ArrayList[@JavaLang.JString]? {
  self.as_intent().get_string_array_list_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/CharSequence;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharSequenceArrayListExtra(java.lang.String)>
pub fn LabeledIntent::get_char_sequence_array_list_extra(
  self : LabeledIntent,
  name : String,
) -> @JavaUtil.ArrayList[@JavaLang.CharSequence]? {
  self.as_intent().get_char_sequence_array_list_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getBooleanArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_boolean_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JBooleanArray? {
  self.as_intent().get_boolean_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getByteArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_byte_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JByteArray? {
  self.as_intent().get_byte_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getShortArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_short_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JShortArray? {
  self.as_intent().get_short_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_char_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JCharArray? {
  self.as_intent().get_char_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIntArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_int_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JIntArray? {
  self.as_intent().get_int_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getLongArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_long_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JLongArray? {
  self.as_intent().get_long_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getFloatArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_float_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JFloatArray? {
  self.as_intent().get_float_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getDoubleArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_double_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JDoubleArray? {
  self.as_intent().get_double_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getStringArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_string_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_intent().get_string_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharSequenceArrayExtra(java.lang.String)>
pub fn LabeledIntent::get_char_sequence_array_extra(
  self : LabeledIntent,
  name : String,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_intent().get_char_sequence_array_extra(name)
}

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getBundleExtra(java.lang.String)>
pub fn LabeledIntent::get_bundle_extra(
  self : LabeledIntent,
  name : String,
) -> @AndroidOs.Bundle? {
  self.as_intent().get_bundle_extra(name)
}

///|
/// Retrieves a map of extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getExtras()>
pub fn LabeledIntent::extras(self : LabeledIntent) -> @AndroidOs.Bundle? {
  self.as_intent().extras()
}

///|
/// Retrieve any special flags associated with this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getFlags()>
pub fn LabeledIntent::flags(self : LabeledIntent) -> Int32 {
  self.as_intent().flags()
}

///|
/// Retrieve the application package name this Intent is limited to.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getPackage()>
pub fn LabeledIntent::get_package(self : LabeledIntent) -> String? {
  self.as_intent().get_package()
}

///|
/// Retrieve the concrete component associated with the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getComponent()>
pub fn LabeledIntent::component(
  self : LabeledIntent,
) -> @AndroidContent.ComponentName? {
  self.as_intent().component()
}

///|
/// Get the bounds of the sender of this intent, in screen coordinates.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getSourceBounds()>
pub fn LabeledIntent::source_bounds(
  self : LabeledIntent,
) -> @AndroidGraphics.Rect? {
  self.as_intent().source_bounds()
}

///|
/// Set the general action to be performed.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setAction(java.lang.String)>
pub fn LabeledIntent::set_action(
  self : LabeledIntent,
  action : String?,
) -> @AndroidContent.Intent {
  self.as_intent().set_action(action)
}

///|
/// Set the data this intent is operating on.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setData(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] LabeledIntent::set_data(
  self : LabeledIntent,
  data : T?,
) -> @AndroidContent.Intent {
  self.as_intent().set_data(data)
}

///|
/// Normalize and set the data this intent is operating on.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setDataAndNormalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] LabeledIntent::set_data_and_normalize(
  self : LabeledIntent,
  data : T,
) -> @AndroidContent.Intent {
  self.as_intent().set_data_and_normalize(data)
}

///|
/// Set an explicit MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setType(java.lang.String)>
pub fn LabeledIntent::set_type(
  self : LabeledIntent,
  type_ : String?,
) -> @AndroidContent.Intent {
  self.as_intent().set_type(type_)
}

///|
/// Normalize and set an explicit MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setTypeAndNormalize(java.lang.String)>
pub fn LabeledIntent::set_type_and_normalize(
  self : LabeledIntent,
  type_ : String?,
) -> @AndroidContent.Intent {
  self.as_intent().set_type_and_normalize(type_)
}

///|
/// (Usually optional) Set the data for the intent along with an explicit MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setDataAndType(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] LabeledIntent::set_data_and_type(
  self : LabeledIntent,
  data : T?,
  type_ : String?,
) -> @AndroidContent.Intent {
  self.as_intent().set_data_and_type(data, type_)
}

///|
/// (Usually optional) Normalize and set both the data Uri and an explicit MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setDataAndTypeAndNormalize(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] LabeledIntent::set_data_and_type_and_normalize(
  self : LabeledIntent,
  data : T,
  type_ : String?,
) -> @AndroidContent.Intent {
  self.as_intent().set_data_and_type_and_normalize(data, type_)
}

///|
/// Set an identifier for this Intent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#setIdentifier(java.lang.String)>
pub fn LabeledIntent::set_identifier(
  self : LabeledIntent,
  identifier : String?,
) -> @AndroidContent.Intent raise @JniRuntime.JniError {
  self.as_intent().set_identifier(identifier)
}

///|
/// Add a new category to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#addCategory(java.lang.String)>
pub fn LabeledIntent::add_category(
  self : LabeledIntent,
  category : String,
) -> @AndroidContent.Intent {
  self.as_intent().add_category(category)
}

///|
/// Remove a category from an intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#removeCategory(java.lang.String)>
pub fn LabeledIntent::remove_category(
  self : LabeledIntent,
  category : String,
) -> Unit {
  self.as_intent().remove_category(category)
}

///|
/// Set a selector for this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setSelector(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LabeledIntent::set_selector(
  self : LabeledIntent,
  selector : T?,
) -> Unit {
  self.as_intent().set_selector(selector)
}

///|
/// Set a `ClipData` associated with this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setClipData(android.content.ClipData)>
pub fn[T : @AndroidContent.IsClipData] LabeledIntent::set_clip_data(
  self : LabeledIntent,
  clip : T?,
) -> Unit {
  self.as_intent().set_clip_data(clip)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20boolean)>
pub fn LabeledIntent::put_extra_bool(
  self : LabeledIntent,
  name : String,
  value : Bool,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_bool(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20byte)>
pub fn LabeledIntent::put_extra_byte(
  self : LabeledIntent,
  name : String,
  value : Byte,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_byte(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20char)>
pub fn LabeledIntent::put_extra_char(
  self : LabeledIntent,
  name : String,
  value : UInt16,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_char(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20short)>
pub fn LabeledIntent::put_extra_short(
  self : LabeledIntent,
  name : String,
  value : Int16,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_short(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20int)>
pub fn LabeledIntent::put_extra_int(
  self : LabeledIntent,
  name : String,
  value : Int32,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_int(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20long)>
pub fn LabeledIntent::put_extra_long(
  self : LabeledIntent,
  name : String,
  value : Int64,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_long(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20float)>
pub fn LabeledIntent::put_extra_float(
  self : LabeledIntent,
  name : String,
  value : Float,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_float(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20double)>
pub fn LabeledIntent::put_extra_double(
  self : LabeledIntent,
  name : String,
  value : Double,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_double(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.lang.String)>
pub fn LabeledIntent::put_extra(
  self : LabeledIntent,
  name : String,
  value : String?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] LabeledIntent::put_extra_char_sequence(
  self : LabeledIntent,
  name : String,
  value : T,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_char_sequence(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] LabeledIntent::put_extra_parcelable(
  self : LabeledIntent,
  name : String,
  value : T?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_parcelable(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20android.os.Parcelable[])>
pub fn LabeledIntent::put_extra_array_parcelable(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JObjectArray[@AndroidOs.Parcelable]?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_parcelable(name, value)
}

///|
/// Add extended data to the intent.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<+Landroid/os/Parcelable;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#putParcelableArrayListExtra(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] LabeledIntent::put_parcelable_array_list_extra(
  self : LabeledIntent,
  name : String,
  value : T?,
) -> @AndroidContent.Intent {
  self.as_intent().put_parcelable_array_list_extra(name, value)
}

///|
/// Add extended data to the intent.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/Integer;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#putIntegerArrayListExtra(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] LabeledIntent::put_integer_array_list_extra(
  self : LabeledIntent,
  name : String,
  value : T?,
) -> @AndroidContent.Intent {
  self.as_intent().put_integer_array_list_extra(name, value)
}

///|
/// Add extended data to the intent.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/String;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#putStringArrayListExtra(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] LabeledIntent::put_string_array_list_extra(
  self : LabeledIntent,
  name : String,
  value : T?,
) -> @AndroidContent.Intent {
  self.as_intent().put_string_array_list_extra(name, value)
}

///|
/// Add extended data to the intent.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/CharSequence;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#putCharSequenceArrayListExtra(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] LabeledIntent::put_char_sequence_array_list_extra(
  self : LabeledIntent,
  name : String,
  value : T?,
) -> @AndroidContent.Intent {
  self.as_intent().put_char_sequence_array_list_extra(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.io.Serializable)>
pub fn[T : @JavaIo.IsSerializable] LabeledIntent::put_extra_serializable(
  self : LabeledIntent,
  name : String,
  value : T?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_serializable(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20boolean[])>
pub fn LabeledIntent::put_extra_array_bool(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JBooleanArray?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_bool(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20byte[])>
pub fn LabeledIntent::put_extra_array_byte(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JByteArray?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_byte(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20short[])>
pub fn LabeledIntent::put_extra_array_short(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JShortArray?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_short(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20char[])>
pub fn LabeledIntent::put_extra_array_char(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JCharArray?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_char(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20int[])>
pub fn LabeledIntent::put_extra_array_int(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JIntArray?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_int(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20long[])>
pub fn LabeledIntent::put_extra_array_long(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JLongArray?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_long(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20float[])>
pub fn LabeledIntent::put_extra_array_float(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JFloatArray?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_float(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20double[])>
pub fn LabeledIntent::put_extra_array_double(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JDoubleArray?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_double(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.lang.String[])>
pub fn LabeledIntent::put_extra_array_string(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_string(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.lang.CharSequence[])>
pub fn LabeledIntent::put_extra_array_char_sequence(
  self : LabeledIntent,
  name : String,
  value : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_array_char_sequence(name, value)
}

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LabeledIntent::put_extra_bundle(
  self : LabeledIntent,
  name : String,
  value : T?,
) -> @AndroidContent.Intent {
  self.as_intent().put_extra_bundle(name, value)
}

///|
/// Copy all extras in 'src' in to this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtras(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LabeledIntent::put_extras(
  self : LabeledIntent,
  src : T,
) -> @AndroidContent.Intent {
  self.as_intent().put_extras(src)
}

///|
/// Add a set of extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LabeledIntent::put_extras_bundle(
  self : LabeledIntent,
  extras : T,
) -> @AndroidContent.Intent {
  self.as_intent().put_extras_bundle(extras)
}

///|
/// Completely replace the extras in the Intent with the extras in the given Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#replaceExtras(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LabeledIntent::replace_extras(
  self : LabeledIntent,
  src : T,
) -> @AndroidContent.Intent {
  self.as_intent().replace_extras(src)
}

///|
/// Completely replace the extras in the Intent with the given Bundle of extras.
/// Docs: <https://developer.android.com/reference/android/content/Intent#replaceExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LabeledIntent::replace_extras_bundle(
  self : LabeledIntent,
  extras : T?,
) -> @AndroidContent.Intent {
  self.as_intent().replace_extras_bundle(extras)
}

///|
/// Remove extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#removeExtra(java.lang.String)>
pub fn LabeledIntent::remove_extra(self : LabeledIntent, name : String) -> Unit {
  self.as_intent().remove_extra(name)
}

///|
/// Set special flags controlling how this intent is handled.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setFlags(int)>
pub fn LabeledIntent::set_flags(
  self : LabeledIntent,
  flags : Int32,
) -> @AndroidContent.Intent {
  self.as_intent().set_flags(flags)
}

///|
/// Add additional flags to the intent (or with existing flags value).
/// Docs: <https://developer.android.com/reference/android/content/Intent#addFlags(int)>
pub fn LabeledIntent::add_flags(
  self : LabeledIntent,
  flags : Int32,
) -> @AndroidContent.Intent {
  self.as_intent().add_flags(flags)
}

///|
/// Remove these flags from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#removeFlags(int)>
pub fn LabeledIntent::remove_flags(self : LabeledIntent, flags : Int32) -> Unit {
  self.as_intent().remove_flags(flags)
}

///|
/// (Usually optional) Set an explicit application package name that limits the components this Intent will resolve to.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setPackage(java.lang.String)>
pub fn LabeledIntent::set_package(
  self : LabeledIntent,
  package_name : String?,
) -> @AndroidContent.Intent {
  self.as_intent().set_package(package_name)
}

///|
/// (Usually optional) Explicitly set the component to handle the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setComponent(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] LabeledIntent::set_component(
  self : LabeledIntent,
  component : T?,
) -> @AndroidContent.Intent {
  self.as_intent().set_component(component)
}

///|
/// Convenience for calling `#setComponent` with an explicit class name.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setClassName(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] LabeledIntent::set_class_name(
  self : LabeledIntent,
  package_context : T,
  class_name : String,
) -> @AndroidContent.Intent {
  self.as_intent().set_class_name(package_context, class_name)
}

///|
/// Convenience for calling `#setComponent` with an explicit application package name and class name.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setClassName(java.lang.String,%20java.lang.String)>
pub fn LabeledIntent::set_class_name_string_string(
  self : LabeledIntent,
  package_name : String,
  class_name : String,
) -> @AndroidContent.Intent {
  self.as_intent().set_class_name_string_string(package_name, class_name)
}

///|
/// Convenience for calling `#setComponent(ComponentName)` with the name returned by a `Class` object.
/// signature: (Landroid/content/Context;Ljava/lang/Class<*>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#setClass(android.content.Context,%20java.lang.Class)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.IsClass] LabeledIntent::set_class(
  self : LabeledIntent,
  package_context : T0,
  cls : T1,
) -> @AndroidContent.Intent {
  self.as_intent().set_class(package_context, cls)
}

///|
/// Set the bounds of the sender of this intent, in screen coordinates.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setSourceBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LabeledIntent::set_source_bounds(
  self : LabeledIntent,
  r : T?,
) -> Unit {
  self.as_intent().set_source_bounds(r)
}

///|
/// Copy the contents of other in to this object, but only where fields are not defined by this object.
/// Docs: <https://developer.android.com/reference/android/content/Intent#fillIn(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] LabeledIntent::fill_in(
  self : LabeledIntent,
  other : T,
  flags : Int32,
) -> Int32 {
  self.as_intent().fill_in(other, flags)
}

///|
/// Determine if two intents are the same for the purposes of intent resolution (filtering).
/// Docs: <https://developer.android.com/reference/android/content/Intent#filterEquals(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LabeledIntent::filter_equals(
  self : LabeledIntent,
  other : T,
) -> Bool {
  self.as_intent().filter_equals(other)
}

///|
/// Generate hash code that matches semantics of filterEquals().
/// Docs: <https://developer.android.com/reference/android/content/Intent#filterHashCode()>
pub fn LabeledIntent::filter_hash_code(self : LabeledIntent) -> Int32 {
  self.as_intent().filter_hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#toString()>
pub fn LabeledIntent::to_string_(self : LabeledIntent) -> String? {
  self.as_intent().to_string_()
}

///|
/// Call `#toUri` with 0 flags.
/// Docs: <https://developer.android.com/reference/android/content/Intent#toURI()>
pub fn LabeledIntent::to_uri(self : LabeledIntent) -> String? {
  self.as_intent().to_uri()
}

///|
/// Convert this Intent into a String holding a URI representation of it.
/// Docs: <https://developer.android.com/reference/android/content/Intent#toUri(int)>
pub fn LabeledIntent::to_uri_string(
  self : LabeledIntent,
  flags : Int32,
) -> String? {
  self.as_intent().to_uri_string(flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#describeContents()>
pub fn LabeledIntent::describe_contents(self : LabeledIntent) -> Int32 {
  self.as_intent().describe_contents()
}

///|
/// Whether the intent mismatches all intent filters declared in the receiving component.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#isMismatchingFilter()>
pub fn LabeledIntent::is_mismatching_filter(
  self : LabeledIntent,
) -> Bool raise @JniRuntime.JniError {
  self.as_intent().is_mismatching_filter()
}
