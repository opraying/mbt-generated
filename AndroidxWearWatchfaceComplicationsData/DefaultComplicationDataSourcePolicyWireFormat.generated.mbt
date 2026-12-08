///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat>
/// java: androidx.wear.watchface.complications.data.DefaultComplicationDataSourcePolicyWireFormat
pub struct DefaultComplicationDataSourcePolicyWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicyWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicyWireFormat with fn from_jobject(
  obj,
) {
  DefaultComplicationDataSourcePolicyWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicyWireFormat with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  )
}

///|
pub impl Eq for DefaultComplicationDataSourcePolicyWireFormat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultComplicationDataSourcePolicyWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultComplicationDataSourcePolicyWireFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with Eq::{
  equal,
  not_equal,
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DefaultComplicationDataSourcePolicyWireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DefaultComplicationDataSourcePolicyWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDefaultComplicationDataSourcePolicyWireFormat {
  fn as_default_complication_data_source_policy_wire_format(Self) -> DefaultComplicationDataSourcePolicyWireFormat
}

///|
pub impl IsDefaultComplicationDataSourcePolicyWireFormat for DefaultComplicationDataSourcePolicyWireFormat with fn as_default_complication_data_source_policy_wire_format(
  self,
) {
  self
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with IsDefaultComplicationDataSourcePolicyWireFormat::{
  as_default_complication_data_source_policy_wire_format,
}

///|
pub impl @AndroidOs.IsParcelable for DefaultComplicationDataSourcePolicyWireFormat with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @AndroidxVersionedparcelable.IsVersionedParcelable for DefaultComplicationDataSourcePolicyWireFormat with fn as_versioned_parcelable(
  self,
) {
  @AndroidxVersionedparcelable.VersionedParcelable::from_jobject(self.0)
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with @AndroidxVersionedparcelable.IsVersionedParcelable::{
  as_versioned_parcelable,
}

///|
pub impl @JavaLang.IsObject for DefaultComplicationDataSourcePolicyWireFormat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormat with @JavaLang.IsObject::{
  as_object,
}

///|
let f_default_complication_data_source_policy_wire_format__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#CREATOR>
pub fn DefaultComplicationDataSourcePolicyWireFormat::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match
    f_default_complication_data_source_policy_wire_format__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
let f_default_complication_data_source_policy_wire_format__m_default_data_sources_to_try : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"mDefaultDataSourcesToTry", b"Ljava/util/List;", false,
)

///|
/// signature: Ljava/util/List<Landroid/content/ComponentName;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#mDefaultDataSourcesToTry>
pub fn DefaultComplicationDataSourcePolicyWireFormat::get_m_default_data_sources_to_try(
  self : DefaultComplicationDataSourcePolicyWireFormat,
) -> @JavaUtil.List[@JniRuntime.JObject] {
  match
    f_default_complication_data_source_policy_wire_format__m_default_data_sources_to_try.get_obj(
      self.0,
    ) {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn DefaultComplicationDataSourcePolicyWireFormat::set_m_default_data_sources_to_try(
  self : DefaultComplicationDataSourcePolicyWireFormat,
  value : @JavaUtil.List[@JniRuntime.JObject],
) -> Unit {
  f_default_complication_data_source_policy_wire_format__m_default_data_sources_to_try.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_default_complication_data_source_policy_wire_format__m_default_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"mDefaultType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#mDefaultType>
pub fn DefaultComplicationDataSourcePolicyWireFormat::get_m_default_type(
  self : DefaultComplicationDataSourcePolicyWireFormat,
) -> Int32 {
  f_default_complication_data_source_policy_wire_format__m_default_type.get_i32(
    self.0,
  )
}

///|
pub fn DefaultComplicationDataSourcePolicyWireFormat::set_m_default_type(
  self : DefaultComplicationDataSourcePolicyWireFormat,
  value : Int32,
) -> Unit {
  f_default_complication_data_source_policy_wire_format__m_default_type.set_i32(
    self.0,
    value,
  )
}

///|
let f_default_complication_data_source_policy_wire_format__m_fallback_system_data_source : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"mFallbackSystemDataSource", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#mFallbackSystemDataSource>
pub fn DefaultComplicationDataSourcePolicyWireFormat::get_m_fallback_system_data_source(
  self : DefaultComplicationDataSourcePolicyWireFormat,
) -> Int32 {
  f_default_complication_data_source_policy_wire_format__m_fallback_system_data_source.get_i32(
    self.0,
  )
}

///|
pub fn DefaultComplicationDataSourcePolicyWireFormat::set_m_fallback_system_data_source(
  self : DefaultComplicationDataSourcePolicyWireFormat,
  value : Int32,
) -> Unit {
  f_default_complication_data_source_policy_wire_format__m_fallback_system_data_source.set_i32(
    self.0,
    value,
  )
}

///|
let f_default_complication_data_source_policy_wire_format__m_primary_data_source_default_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"mPrimaryDataSourceDefaultType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#mPrimaryDataSourceDefaultType>
pub fn DefaultComplicationDataSourcePolicyWireFormat::get_m_primary_data_source_default_type(
  self : DefaultComplicationDataSourcePolicyWireFormat,
) -> Int32 {
  f_default_complication_data_source_policy_wire_format__m_primary_data_source_default_type.get_i32(
    self.0,
  )
}

///|
pub fn DefaultComplicationDataSourcePolicyWireFormat::set_m_primary_data_source_default_type(
  self : DefaultComplicationDataSourcePolicyWireFormat,
  value : Int32,
) -> Unit {
  f_default_complication_data_source_policy_wire_format__m_primary_data_source_default_type.set_i32(
    self.0,
    value,
  )
}

///|
let f_default_complication_data_source_policy_wire_format__m_secondary_data_source_default_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"mSecondaryDataSourceDefaultType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#mSecondaryDataSourceDefaultType>
pub fn DefaultComplicationDataSourcePolicyWireFormat::get_m_secondary_data_source_default_type(
  self : DefaultComplicationDataSourcePolicyWireFormat,
) -> Int32 {
  f_default_complication_data_source_policy_wire_format__m_secondary_data_source_default_type.get_i32(
    self.0,
  )
}

///|
pub fn DefaultComplicationDataSourcePolicyWireFormat::set_m_secondary_data_source_default_type(
  self : DefaultComplicationDataSourcePolicyWireFormat,
  value : Int32,
) -> Unit {
  f_default_complication_data_source_policy_wire_format__m_secondary_data_source_default_type.set_i32(
    self.0,
    value,
  )
}

///|
let m_default_complication_data_source_policy_wire_format__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#describeContents()>
pub fn DefaultComplicationDataSourcePolicyWireFormat::describe_contents(
  self : DefaultComplicationDataSourcePolicyWireFormat,
) -> Int32 {
  let value = m_default_complication_data_source_policy_wire_format__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_default_complication_data_source_policy_wire_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"<init>", b"(Ljava/util/List;IIII)V", false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/ComponentName;>;IIII)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#DefaultComplicationDataSourcePolicyWireFormat(java.util.List,%20int,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] DefaultComplicationDataSourcePolicyWireFormat::new(
  default_data_sources_to_try : T,
  fallback_system_data_source : Int32,
  default_data_source_type : Int32,
  primary_data_source_default_type : Int32,
  secondary_data_source_default_type : Int32,
) -> DefaultComplicationDataSourcePolicyWireFormat {
  let args = m_default_complication_data_source_policy_wire_format__new.borrow_args(
    5,
  )
  let held0 = default_data_sources_to_try.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, fallback_system_data_source)
  args.set_i32(2, default_data_source_type)
  args.set_i32(3, primary_data_source_default_type)
  args.set_i32(4, secondary_data_source_default_type)
  let made = m_default_complication_data_source_policy_wire_format__new.invoke_new(
    args,
  )
  m_default_complication_data_source_policy_wire_format__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) =>
      DefaultComplicationDataSourcePolicyWireFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DefaultComplicationDataSourcePolicyWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_default_complication_data_source_policy_wire_format__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat",
  b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DefaultComplicationDataSourcePolicyWireFormat::write_to_parcel(
  self : DefaultComplicationDataSourcePolicyWireFormat,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_default_complication_data_source_policy_wire_format__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultComplicationDataSourcePolicyWireFormat::cast(
  obj : T,
) -> DefaultComplicationDataSourcePolicyWireFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
