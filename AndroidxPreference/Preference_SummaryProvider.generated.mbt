///|
/// Interface definition for a callback to be invoked when the summary of this `Preference` is requested (typically when this preference is added to the hierarchy or its value is updated).
/// signature: <T:Landroidx/preference/Preference;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.SummaryProvider>
/// java: androidx.preference.Preference$SummaryProvider
pub struct Preference_SummaryProvider[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Preference_SummaryProvider[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Preference_SummaryProvider[T] with fn from_jobject(
  obj,
) {
  Preference_SummaryProvider(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Preference_SummaryProvider[T] with fn static_class_name() {
  Some(b"androidx/preference/Preference$SummaryProvider")
}

///|
pub impl[T] Eq for Preference_SummaryProvider[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Preference_SummaryProvider[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Preference_SummaryProvider[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Preference_SummaryProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Preference_SummaryProvider with Eq::{equal, not_equal}

///|
pub extend Preference_SummaryProvider with Hash::{hash_combine, hash}

///|
pub extend Preference_SummaryProvider with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Preference_SummaryProvider[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Preference_SummaryProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Preference_SummaryProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreference_SummaryProvider {
  fn as_preference_summary_provider(Self) -> Preference_SummaryProvider[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsPreference_SummaryProvider for Preference_SummaryProvider[T] with fn as_preference_summary_provider(
  self,
) {
  Preference_SummaryProvider::from_jobject(self.0)
}

///|
pub extend Preference_SummaryProvider with IsPreference_SummaryProvider::{
  as_preference_summary_provider,
}

///|
pub impl[T] @JavaLang.IsObject for Preference_SummaryProvider[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Preference_SummaryProvider with @JavaLang.IsObject::{as_object}

///|
let m_preference_summary_provider__provide_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference$SummaryProvider", b"provideSummary", b"(Landroidx/preference/Preference;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Called whenever `#getSummary()` is called on this preference.
/// signature: (TT;)Ljava/lang/CharSequence;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.SummaryProvider#provideSummary(androidx.preference.Preference)>
pub fn[T : @JniRuntime.JavaObject] Preference_SummaryProvider::provide_summary(
  self : Preference_SummaryProvider[T],
  preference : T,
) -> @JavaLang.CharSequence? {
  let value = m_preference_summary_provider__provide_summary.invoke_obj_obj(
    self.0,
    preference.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Preference_SummaryProvider::cast(
  obj : W,
) -> Preference_SummaryProvider[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.Preference$SummaryProvider.provideSummary`.
pub fn[T : @JniRuntime.JavaObject] Preference_SummaryProvider::implement(
  provide_summary : (T) -> @JavaLang.CharSequence? raise?,
) -> Preference_SummaryProvider[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/Preference$SummaryProvider"],
    (__sig, __args) => {
      if __sig ==
        "provideSummary(Landroidx/preference/Preference;)Ljava/lang/CharSequence;" &&
        __args.length() >= 1 {
        let __a0 : T = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            T::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => T::from_jobject(obj)
        }
        match provide_summary(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  Preference_SummaryProvider::from_jobject(__proxy)
}
