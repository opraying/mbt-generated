///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormatParcelizer>
/// java: androidx.wear.watchface.complications.data.DefaultComplicationDataSourcePolicyWireFormatParcelizer
pub struct DefaultComplicationDataSourcePolicyWireFormatParcelizer(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn from_jobject(
  obj,
) {
  DefaultComplicationDataSourcePolicyWireFormatParcelizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormatParcelizer",
  )
}

///|
pub impl Eq for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormatParcelizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormatParcelizer with Eq::{
  equal,
  not_equal,
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormatParcelizer with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormatParcelizer with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DefaultComplicationDataSourcePolicyWireFormatParcelizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormatParcelizer with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDefaultComplicationDataSourcePolicyWireFormatParcelizer {
  fn as_default_complication_data_source_policy_wire_format_parcelizer(Self) -> DefaultComplicationDataSourcePolicyWireFormatParcelizer
}

///|
pub impl IsDefaultComplicationDataSourcePolicyWireFormatParcelizer for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn as_default_complication_data_source_policy_wire_format_parcelizer(
  self,
) {
  self
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormatParcelizer with IsDefaultComplicationDataSourcePolicyWireFormatParcelizer::{
  as_default_complication_data_source_policy_wire_format_parcelizer,
}

///|
pub impl @JavaLang.IsObject for DefaultComplicationDataSourcePolicyWireFormatParcelizer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultComplicationDataSourcePolicyWireFormatParcelizer with @JavaLang.IsObject::{
  as_object,
}

///|
let m_default_complication_data_source_policy_wire_format_parcelizer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormatParcelizer",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormatParcelizer#DefaultComplicationDataSourcePolicyWireFormatParcelizer()>
pub fn DefaultComplicationDataSourcePolicyWireFormatParcelizer::new() -> DefaultComplicationDataSourcePolicyWireFormatParcelizer {
  let made = m_default_complication_data_source_policy_wire_format_parcelizer__new.invoke_new_0()
  match made {
    Some(obj) =>
      DefaultComplicationDataSourcePolicyWireFormatParcelizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DefaultComplicationDataSourcePolicyWireFormatParcelizer::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_default_complication_data_source_policy_wire_format_parcelizer__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormatParcelizer",
  b"read", b"(Landroidx/versionedparcelable/VersionedParcel;)Landroidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormatParcelizer#read(androidx.versionedparcelable.VersionedParcel)>
pub fn[T : @AndroidxVersionedparcelable.IsVersionedParcel] DefaultComplicationDataSourcePolicyWireFormatParcelizer::read(
  parcel : T,
) -> DefaultComplicationDataSourcePolicyWireFormat? {
  let value = m_default_complication_data_source_policy_wire_format_parcelizer__read.invoke_static_obj_obj(
    parcel.as_versioned_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(DefaultComplicationDataSourcePolicyWireFormat::from_jobject(obj))
  }
}

///|
let m_default_complication_data_source_policy_wire_format_parcelizer__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormatParcelizer",
  b"write", b"(Landroidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormat;Landroidx/versionedparcelable/VersionedParcel;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/DefaultComplicationDataSourcePolicyWireFormatParcelizer#write(androidx.wear.watchface.complications.data.DefaultComplicationDataSourcePolicyWireFormat,%20androidx.versionedparcelable.VersionedParcel)>
pub fn[
  T0 : IsDefaultComplicationDataSourcePolicyWireFormat,
  T1 : @AndroidxVersionedparcelable.IsVersionedParcel,
] DefaultComplicationDataSourcePolicyWireFormatParcelizer::write(
  obj : T0,
  parcel : T1,
) -> Unit {
  let args = m_default_complication_data_source_policy_wire_format_parcelizer__write.borrow_args(
    2,
  )
  let held0 = obj
    .as_default_complication_data_source_policy_wire_format()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = parcel.as_versioned_parcel().as_jobject()
  args.set_obj(1, held1)
  m_default_complication_data_source_policy_wire_format_parcelizer__write.invoke_static_void(
    args,
  )
  m_default_complication_data_source_policy_wire_format_parcelizer__write.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultComplicationDataSourcePolicyWireFormatParcelizer::cast(
  obj : T,
) -> DefaultComplicationDataSourcePolicyWireFormatParcelizer? {
  @JniRuntime.cast(obj.as_jobject())
}
