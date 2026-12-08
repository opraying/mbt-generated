///|
/// Enumeration of the currently known SDK version codes.
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES>
/// java: android.os.Build$VERSION_CODES
pub struct Build_VERSION_CODES(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Build_VERSION_CODES with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Build_VERSION_CODES with fn from_jobject(
  obj,
) {
  Build_VERSION_CODES(obj)
}

///|
pub impl @JniRuntime.JavaObject for Build_VERSION_CODES with fn static_class_name() {
  Some(b"android/os/Build$VERSION_CODES")
}

///|
pub impl Eq for Build_VERSION_CODES with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Build_VERSION_CODES with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Build_VERSION_CODES with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Build_VERSION_CODES with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Build_VERSION_CODES with Eq::{equal, not_equal}

///|
pub extend Build_VERSION_CODES with Hash::{hash_combine, hash}

///|
pub extend Build_VERSION_CODES with Show::{output, to_string}

///|
pub impl @debug.Debug for Build_VERSION_CODES with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Build_VERSION_CODES",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Build_VERSION_CODES with @debug.Debug::{to_repr}

///|
pub(open) trait IsBuild_VERSION_CODES {
  fn as_build_version_codes(Self) -> Build_VERSION_CODES
}

///|
pub impl IsBuild_VERSION_CODES for Build_VERSION_CODES with fn as_build_version_codes(
  self,
) {
  self
}

///|
pub extend Build_VERSION_CODES with IsBuild_VERSION_CODES::{
  as_build_version_codes,
}

///|
pub impl @JavaLang.IsObject for Build_VERSION_CODES with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Build_VERSION_CODES with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#BASE>
pub const Build_VERSION_CODES_BASE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#BASE_1_1>
pub const Build_VERSION_CODES_BASE_1_1 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#CUPCAKE>
pub const Build_VERSION_CODES_CUPCAKE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#CUR_DEVELOPMENT>
pub const Build_VERSION_CODES_CUR_DEVELOPMENT : Int32 = 10000

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#DONUT>
pub const Build_VERSION_CODES_DONUT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#ECLAIR>
pub const Build_VERSION_CODES_ECLAIR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#ECLAIR_0_1>
pub const Build_VERSION_CODES_ECLAIR_0_1 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#ECLAIR_MR1>
pub const Build_VERSION_CODES_ECLAIR_MR1 : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#FROYO>
pub const Build_VERSION_CODES_FROYO : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#GINGERBREAD>
pub const Build_VERSION_CODES_GINGERBREAD : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#GINGERBREAD_MR1>
pub const Build_VERSION_CODES_GINGERBREAD_MR1 : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#HONEYCOMB>
pub const Build_VERSION_CODES_HONEYCOMB : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#HONEYCOMB_MR1>
pub const Build_VERSION_CODES_HONEYCOMB_MR1 : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#HONEYCOMB_MR2>
pub const Build_VERSION_CODES_HONEYCOMB_MR2 : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#ICE_CREAM_SANDWICH>
pub const Build_VERSION_CODES_ICE_CREAM_SANDWICH : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#ICE_CREAM_SANDWICH_MR1>
pub const Build_VERSION_CODES_ICE_CREAM_SANDWICH_MR1 : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#JELLY_BEAN>
pub const Build_VERSION_CODES_JELLY_BEAN : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#JELLY_BEAN_MR1>
pub const Build_VERSION_CODES_JELLY_BEAN_MR1 : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#JELLY_BEAN_MR2>
pub const Build_VERSION_CODES_JELLY_BEAN_MR2 : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#KITKAT>
pub const Build_VERSION_CODES_KITKAT : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#KITKAT_WATCH>
pub const Build_VERSION_CODES_KITKAT_WATCH : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#LOLLIPOP>
pub const Build_VERSION_CODES_LOLLIPOP : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#LOLLIPOP_MR1>
pub const Build_VERSION_CODES_LOLLIPOP_MR1 : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#M>
pub const Build_VERSION_CODES_M : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#N>
pub const Build_VERSION_CODES_N : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#N_MR1>
pub const Build_VERSION_CODES_N_MR1 : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#O>
pub const Build_VERSION_CODES_O : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#O_MR1>
pub const Build_VERSION_CODES_O_MR1 : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#P>
pub const Build_VERSION_CODES_P : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#Q>
pub const Build_VERSION_CODES_Q : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#R>
pub const Build_VERSION_CODES_R : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#S>
pub const Build_VERSION_CODES_S : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#S_V2>
pub const Build_VERSION_CODES_S_V2 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#TIRAMISU>
pub const Build_VERSION_CODES_TIRAMISU : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#UPSIDE_DOWN_CAKE>
pub const Build_VERSION_CODES_UPSIDE_DOWN_CAKE : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#VANILLA_ICE_CREAM>
pub const Build_VERSION_CODES_VANILLA_ICE_CREAM : Int32 = 35

///|
let m_build_version_codes__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Build$VERSION_CODES", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Build.VERSION_CODES#VERSION_CODES()>
pub fn Build_VERSION_CODES::new() -> Build_VERSION_CODES {
  let made = m_build_version_codes__new.invoke_new_0()
  match made {
    Some(obj) => Build_VERSION_CODES::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Build_VERSION_CODES::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Build_VERSION_CODES::cast(
  obj : T,
) -> Build_VERSION_CODES? {
  @JniRuntime.cast(obj.as_jobject())
}
