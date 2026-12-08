///|
/// Represents a single option that the user may select using their voice.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option>
/// java: android.app.VoiceInteractor$PickOptionRequest$Option
pub struct VoiceInteractor_PickOptionRequest_Option(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_PickOptionRequest_Option with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_PickOptionRequest_Option with fn from_jobject(
  obj,
) {
  VoiceInteractor_PickOptionRequest_Option(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_PickOptionRequest_Option with fn static_class_name() {
  Some(b"android/app/VoiceInteractor$PickOptionRequest$Option")
}

///|
pub impl Eq for VoiceInteractor_PickOptionRequest_Option with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor_PickOptionRequest_Option with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor_PickOptionRequest_Option with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor_PickOptionRequest_Option with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor_PickOptionRequest_Option with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor_PickOptionRequest_Option with Hash::{
  hash_combine,
  hash,
}

///|
pub extend VoiceInteractor_PickOptionRequest_Option with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for VoiceInteractor_PickOptionRequest_Option with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "VoiceInteractor_PickOptionRequest_Option",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor_PickOptionRequest_Option with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor_PickOptionRequest_Option {
  fn as_voice_interactor_pick_option_request_option(Self) -> VoiceInteractor_PickOptionRequest_Option
}

///|
pub impl IsVoiceInteractor_PickOptionRequest_Option for VoiceInteractor_PickOptionRequest_Option with fn as_voice_interactor_pick_option_request_option(
  self,
) {
  self
}

///|
pub extend VoiceInteractor_PickOptionRequest_Option with IsVoiceInteractor_PickOptionRequest_Option::{
  as_voice_interactor_pick_option_request_option,
}

///|
pub impl @AndroidOs.IsParcelable for VoiceInteractor_PickOptionRequest_Option with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_PickOptionRequest_Option with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for VoiceInteractor_PickOptionRequest_Option with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_PickOptionRequest_Option with @JavaLang.IsObject::{
  as_object,
}

///|
let f_voice_interactor_pick_option_request_option__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/VoiceInteractor$PickOptionRequest$Option;>;
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#CREATOR>
pub fn VoiceInteractor_PickOptionRequest_Option::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match
    f_voice_interactor_pick_option_request_option__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_voice_interactor_pick_option_request_option__add_synonym : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"addSynonym", b"(Ljava/lang/CharSequence;)Landroid/app/VoiceInteractor$PickOptionRequest$Option;",
  false,
)

///|
/// Add a synonym term to the option to indicate an alternative way the content may be matched.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#addSynonym(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] VoiceInteractor_PickOptionRequest_Option::add_synonym(
  self : VoiceInteractor_PickOptionRequest_Option,
  synonym : T,
) -> VoiceInteractor_PickOptionRequest_Option? {
  let value = m_voice_interactor_pick_option_request_option__add_synonym.invoke_obj_obj(
    self.0,
    synonym.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(VoiceInteractor_PickOptionRequest_Option::from_jobject(obj))
  }
}

///|
let m_voice_interactor_pick_option_request_option__count_synonyms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"countSynonyms", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#countSynonyms()>
pub fn VoiceInteractor_PickOptionRequest_Option::count_synonyms(
  self : VoiceInteractor_PickOptionRequest_Option,
) -> Int32 {
  let value = m_voice_interactor_pick_option_request_option__count_synonyms.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_voice_interactor_pick_option_request_option__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#describeContents()>
pub fn VoiceInteractor_PickOptionRequest_Option::describe_contents(
  self : VoiceInteractor_PickOptionRequest_Option,
) -> Int32 {
  let value = m_voice_interactor_pick_option_request_option__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_voice_interactor_pick_option_request_option__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Return any optional extras information associated with this option, or null if there is none.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#getExtras()>
pub fn VoiceInteractor_PickOptionRequest_Option::extras(
  self : VoiceInteractor_PickOptionRequest_Option,
) -> @AndroidOs.Bundle? {
  let value = m_voice_interactor_pick_option_request_option__extras.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_voice_interactor_pick_option_request_option__get_synonym_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"getSynonymAt", b"(I)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#getSynonymAt(int)>
pub fn VoiceInteractor_PickOptionRequest_Option::get_synonym_at(
  self : VoiceInteractor_PickOptionRequest_Option,
  index : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_voice_interactor_pick_option_request_option__get_synonym_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_voice_interactor_pick_option_request_option__index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"getIndex", b"()I", false,
)

///|
/// Return the index that was supplied in the constructor.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#getIndex()>
pub fn VoiceInteractor_PickOptionRequest_Option::index(
  self : VoiceInteractor_PickOptionRequest_Option,
) -> Int32 {
  let value = m_voice_interactor_pick_option_request_option__index.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_voice_interactor_pick_option_request_option__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#getLabel()>
pub fn VoiceInteractor_PickOptionRequest_Option::label(
  self : VoiceInteractor_PickOptionRequest_Option,
) -> @JavaLang.CharSequence? {
  let value = m_voice_interactor_pick_option_request_option__label.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_voice_interactor_pick_option_request_option__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"<init>", b"(Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Creates an option that a user can select with their voice by matching the label or one of several synonyms.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#Option(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] VoiceInteractor_PickOptionRequest_Option::new(
  label : T,
  index : Int32,
) -> VoiceInteractor_PickOptionRequest_Option {
  let args = m_voice_interactor_pick_option_request_option__new.borrow_args(2)
  let held0 = label.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let made = m_voice_interactor_pick_option_request_option__new.invoke_new(args)
  m_voice_interactor_pick_option_request_option__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => VoiceInteractor_PickOptionRequest_Option::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VoiceInteractor_PickOptionRequest_Option::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_voice_interactor_pick_option_request_option__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"setExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Set optional extra information associated with this option.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VoiceInteractor_PickOptionRequest_Option::set_extras(
  self : VoiceInteractor_PickOptionRequest_Option,
  extras : T,
) -> Unit {
  m_voice_interactor_pick_option_request_option__set_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_voice_interactor_pick_option_request_option__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest$Option", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest.Option#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VoiceInteractor_PickOptionRequest_Option::write_to_parcel(
  self : VoiceInteractor_PickOptionRequest_Option,
  dest : T,
  flags : Int32,
) -> Unit {
  m_voice_interactor_pick_option_request_option__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor_PickOptionRequest_Option::cast(
  obj : T,
) -> VoiceInteractor_PickOptionRequest_Option? {
  @JniRuntime.cast(obj.as_jobject())
}
