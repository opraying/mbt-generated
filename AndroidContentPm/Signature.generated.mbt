/// Docs: <https://developer.android.com/reference/android/content/pm/Signature>
/// java: android.content.pm.Signature
pub struct Signature(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Signature with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Signature with from_jobject(obj) {
  Signature(obj)
}

pub impl @JniRuntime.JavaObject for Signature with static_class_name() {
  Some(b"android/content/pm/Signature")
}

pub impl Eq for Signature with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Signature with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Signature with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Signature with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Signature with Eq::{equal, not_equal}

pub extend Signature with Hash::{hash_combine, hash}

pub extend Signature with Show::{output, to_string}

pub impl @debug.Debug for Signature with to_repr(self) {
  @debug.Repr::opaque_("Signature", @debug.Repr::literal(self.0.to_string()))
}

pub extend Signature with @debug.Debug::{to_repr}

pub(open) trait IsSignature {
  as_signature(Self) -> Signature
}

pub impl IsSignature for Signature with as_signature(self) {
  self
}

pub extend Signature with IsSignature::{as_signature}

pub impl @AndroidOs.IsParcelable for Signature with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend Signature with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for Signature with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Signature with @JavaLang.IsObject::{as_object}

let f_signature__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/content/pm/Signature", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/Signature;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#CREATOR>
pub fn Signature::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] {
  match f_signature__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

let m_signature__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#describeContents()>
pub fn Signature::describe_contents(self : Signature) -> Int {
  let value = m_signature__describe_contents.invoke_i32_0(self.0)
  value
}

let m_signature__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Signature::equals(self : Signature, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_signature__equals.invoke_bool_obj(self.0, held0)
  value
}

let m_signature__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"hashCode", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#hashCode()>
pub fn Signature::hash_code(self : Signature) -> Int {
  let value = m_signature__hash_code.invoke_i32_0(self.0)
  value
}

let m_signature__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"<init>", b"(Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#Signature(java.lang.String)>
pub fn Signature::new(text : String) -> Signature {
  let args = m_signature__new.borrow_args(1)
  args.set_string(0, text)
  let made = m_signature__new.invoke_new(args)
  args.drop_locals()
  m_signature__new.release_args()
  match made {
    Some(obj) => Signature::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Signature::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_signature__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"<init>", b"([B)V", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#Signature(byte[])>
pub fn Signature::new_array_byte(signature : @JniRuntime.JByteArray) -> Signature {
  let made = m_signature__new_array_byte.invoke_new_obj(signature.as_jobject())
  match made {
    Some(obj) => Signature::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Signature::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_signature__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"toByteArray", b"()[B", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#toByteArray()>
pub fn Signature::to_byte_array(self : Signature) -> @JniRuntime.JByteArray? {
  let value = m_signature__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_signature__to_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"toChars", b"()[C", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#toChars()>
pub fn Signature::to_chars(self : Signature) -> @JniRuntime.JCharArray? {
  let value = m_signature__to_chars.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

let m_signature__to_chars_array_char_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"toChars", b"([C[I)[C", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#toChars(char[],%20int[])>
pub fn Signature::to_chars_array_char_array_int(self : Signature, existing_array : @JniRuntime.JCharArray, out_len : @JniRuntime.JIntArray) -> @JniRuntime.JCharArray? {
  let args = m_signature__to_chars_array_char_array_int.borrow_args(2)
  let held0 = existing_array.as_jobject()
  args.set_obj(0, held0)
  let held1 = out_len.as_jobject()
  args.set_obj(1, held1)
  let value = m_signature__to_chars_array_char_array_int.invoke_obj(self.0, args)
  m_signature__to_chars_array_char_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

let m_signature__to_chars_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"toCharsString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#toCharsString()>
pub fn Signature::to_chars_string(self : Signature) -> String? {
  let value = m_signature__to_chars_string.invoke_string_0(self.0)
  value
}

let m_signature__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/content/pm/Signature", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/content/pm/Signature#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Signature::write_to_parcel(self : Signature, dest : T, parcelable_flags : Int) -> Unit {
  let args = m_signature__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, parcelable_flags)
  m_signature__write_to_parcel.invoke_void(self.0, args)
  m_signature__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] Signature::cast(obj : T) -> Signature? {
  @JniRuntime.cast(obj.as_jobject())
}

