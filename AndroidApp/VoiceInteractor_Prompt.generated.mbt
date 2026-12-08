///|
/// A set of voice prompts to use with the voice interaction system to confirm an action, select an option, or do similar operations.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt>
/// java: android.app.VoiceInteractor$Prompt
pub struct VoiceInteractor_Prompt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_Prompt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_Prompt with fn from_jobject(
  obj,
) {
  VoiceInteractor_Prompt(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_Prompt with fn static_class_name() {
  Some(b"android/app/VoiceInteractor$Prompt")
}

///|
pub impl Eq for VoiceInteractor_Prompt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor_Prompt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor_Prompt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor_Prompt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor_Prompt with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor_Prompt with Hash::{hash_combine, hash}

///|
pub extend VoiceInteractor_Prompt with Show::{output, to_string}

///|
pub impl @debug.Debug for VoiceInteractor_Prompt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VoiceInteractor_Prompt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor_Prompt with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor_Prompt {
  fn as_voice_interactor_prompt(Self) -> VoiceInteractor_Prompt
}

///|
pub impl IsVoiceInteractor_Prompt for VoiceInteractor_Prompt with fn as_voice_interactor_prompt(
  self,
) {
  self
}

///|
pub extend VoiceInteractor_Prompt with IsVoiceInteractor_Prompt::{
  as_voice_interactor_prompt,
}

///|
pub impl @AndroidOs.IsParcelable for VoiceInteractor_Prompt with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_Prompt with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for VoiceInteractor_Prompt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_Prompt with @JavaLang.IsObject::{as_object}

///|
let f_voice_interactor_prompt__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/VoiceInteractor$Prompt", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/VoiceInteractor$Prompt;>;
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#CREATOR>
pub fn VoiceInteractor_Prompt::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_voice_interactor_prompt__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_voice_interactor_prompt__count_voice_prompts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Prompt", b"countVoicePrompts", b"()I", false,
)

///|
/// Returns the number of different voice prompts.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#countVoicePrompts()>
pub fn VoiceInteractor_Prompt::count_voice_prompts(
  self : VoiceInteractor_Prompt,
) -> Int32 {
  let value = m_voice_interactor_prompt__count_voice_prompts.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_voice_interactor_prompt__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Prompt", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#describeContents()>
pub fn VoiceInteractor_Prompt::describe_contents(
  self : VoiceInteractor_Prompt,
) -> Int32 {
  let value = m_voice_interactor_prompt__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_voice_interactor_prompt__get_voice_prompt_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Prompt", b"getVoicePromptAt", b"(I)Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns a prompt to use for voice interactions.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#getVoicePromptAt(int)>
pub fn VoiceInteractor_Prompt::get_voice_prompt_at(
  self : VoiceInteractor_Prompt,
  index : Int32,
) -> @JavaLang.CharSequence {
  let value = m_voice_interactor_prompt__get_voice_prompt_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_voice_interactor_prompt__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Prompt", b"<init>", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Constructs a prompt set with single prompt used for all interactions.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#Prompt(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] VoiceInteractor_Prompt::new(
  prompt : T,
) -> VoiceInteractor_Prompt {
  let made = m_voice_interactor_prompt__new.invoke_new_obj(
    prompt.to_char_sequence(),
  )
  match made {
    Some(obj) => VoiceInteractor_Prompt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VoiceInteractor_Prompt::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_voice_interactor_prompt__new_array_char_sequence_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Prompt", b"<init>", b"([Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Constructs a prompt set.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#Prompt(java.lang.CharSequence[],%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] VoiceInteractor_Prompt::new_array_char_sequence_char_sequence(
  voice_prompts : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
  visual_prompt : T,
) -> VoiceInteractor_Prompt {
  let args = m_voice_interactor_prompt__new_array_char_sequence_char_sequence.borrow_args(
    2,
  )
  let held0 = voice_prompts.as_jobject()
  args.set_obj(0, held0)
  let held1 = visual_prompt.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_voice_interactor_prompt__new_array_char_sequence_char_sequence.invoke_new(
    args,
  )
  m_voice_interactor_prompt__new_array_char_sequence_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VoiceInteractor_Prompt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VoiceInteractor_Prompt::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_voice_interactor_prompt__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Prompt", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#toString()>
pub fn VoiceInteractor_Prompt::to_string_(
  self : VoiceInteractor_Prompt,
) -> String? {
  let value = m_voice_interactor_prompt__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_voice_interactor_prompt__visual_prompt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Prompt", b"getVisualPrompt", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the prompt to use for visual display.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#getVisualPrompt()>
pub fn VoiceInteractor_Prompt::visual_prompt(
  self : VoiceInteractor_Prompt,
) -> @JavaLang.CharSequence {
  let value = m_voice_interactor_prompt__visual_prompt.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_voice_interactor_prompt__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Prompt", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Prompt#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VoiceInteractor_Prompt::write_to_parcel(
  self : VoiceInteractor_Prompt,
  dest : T,
  flags : Int32,
) -> Unit {
  m_voice_interactor_prompt__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor_Prompt::cast(
  obj : T,
) -> VoiceInteractor_Prompt? {
  @JniRuntime.cast(obj.as_jobject())
}
