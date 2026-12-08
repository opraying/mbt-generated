///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelKt>
/// java: androidx.core.os.ParcelKt
pub struct ParcelKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelKt with fn from_jobject(obj) {
  ParcelKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelKt with fn static_class_name() {
  Some(b"androidx/core/os/ParcelKt")
}

///|
pub impl Eq for ParcelKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelKt with Eq::{equal, not_equal}

///|
pub extend ParcelKt with Hash::{hash_combine, hash}

///|
pub extend ParcelKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelKt with fn to_repr(self) {
  @debug.Repr::opaque_("ParcelKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ParcelKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelKt {
  fn as_parcel_kt(Self) -> ParcelKt
}

///|
pub impl IsParcelKt for ParcelKt with fn as_parcel_kt(self) {
  self
}

///|
pub extend ParcelKt with IsParcelKt::{as_parcel_kt}

///|
pub impl @JavaLang.IsObject for ParcelKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelKt with @JavaLang.IsObject::{as_object}

///|
let m_parcel_kt__use_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelKt", b"use", b"(Landroid/os/Parcel;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/os/Parcel;Lkotlin/jvm/functions/Function1<-Landroid/os/Parcel;+TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelKt#use(android.os.Parcel,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidOs.IsParcel, T1 : @KotlinJvmFunctions.IsFunction1] ParcelKt::use_(
  receiver : T0,
  block : T1,
) -> @JavaLang.Object? {
  let args = m_parcel_kt__use_.borrow_args(2)
  let held0 = receiver.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = block.as_function1().as_jobject()
  args.set_obj(1, held1)
  let value = m_parcel_kt__use_.invoke_static_obj(args)
  m_parcel_kt__use_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelKt::cast(obj : T) -> ParcelKt? {
  @JniRuntime.cast(obj.as_jobject())
}
