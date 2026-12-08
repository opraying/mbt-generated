///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Element>
/// java: androidx.wear.watchface.complications.data.WeightedElementsComplicationData$Element
pub struct WeightedElementsComplicationData_Element(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Element with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Element with fn from_jobject(
  obj,
) {
  WeightedElementsComplicationData_Element(obj)
}

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Element with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element",
  )
}

///|
pub impl Eq for WeightedElementsComplicationData_Element with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WeightedElementsComplicationData_Element with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WeightedElementsComplicationData_Element with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WeightedElementsComplicationData_Element with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WeightedElementsComplicationData_Element with Eq::{equal, not_equal}

///|
pub extend WeightedElementsComplicationData_Element with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WeightedElementsComplicationData_Element with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WeightedElementsComplicationData_Element with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WeightedElementsComplicationData_Element",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WeightedElementsComplicationData_Element with @debug.Debug::{to_repr}

///|
pub(open) trait IsWeightedElementsComplicationData_Element {
  fn as_weighted_elements_complication_data_element(Self) -> WeightedElementsComplicationData_Element
}

///|
pub impl IsWeightedElementsComplicationData_Element for WeightedElementsComplicationData_Element with fn as_weighted_elements_complication_data_element(
  self,
) {
  self
}

///|
pub extend WeightedElementsComplicationData_Element with IsWeightedElementsComplicationData_Element::{
  as_weighted_elements_complication_data_element,
}

///|
pub impl @JavaLang.IsObject for WeightedElementsComplicationData_Element with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WeightedElementsComplicationData_Element with @JavaLang.IsObject::{
  as_object,
}

///|
let m_weighted_elements_complication_data_element__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element",
  b"getColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Element#getColor()>
pub fn WeightedElementsComplicationData_Element::color(
  self : WeightedElementsComplicationData_Element,
) -> Int32 {
  let value = m_weighted_elements_complication_data_element__color.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_weighted_elements_complication_data_element__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element",
  b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Element#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WeightedElementsComplicationData_Element::equals(
  self : WeightedElementsComplicationData_Element,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_weighted_elements_complication_data_element__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_weighted_elements_complication_data_element__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element",
  b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Element#hashCode()>
pub fn WeightedElementsComplicationData_Element::hash_code(
  self : WeightedElementsComplicationData_Element,
) -> Int32 {
  let value = m_weighted_elements_complication_data_element__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_weighted_elements_complication_data_element__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element",
  b"<init>", b"(FI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Element#Element(float,%20int)>
pub fn WeightedElementsComplicationData_Element::new(
  weight : Float,
  color : Int32,
) -> WeightedElementsComplicationData_Element {
  let args = m_weighted_elements_complication_data_element__new.borrow_args(2)
  args.set_f32(0, weight)
  args.set_i32(1, color)
  let made = m_weighted_elements_complication_data_element__new.invoke_new(args)
  m_weighted_elements_complication_data_element__new.release_args()
  match made {
    Some(obj) => WeightedElementsComplicationData_Element::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WeightedElementsComplicationData_Element::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_weighted_elements_complication_data_element__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Element#toString()>
pub fn WeightedElementsComplicationData_Element::to_string_(
  self : WeightedElementsComplicationData_Element,
) -> String {
  let value = m_weighted_elements_complication_data_element__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_weighted_elements_complication_data_element__weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Element",
  b"getWeight", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Element#getWeight()>
pub fn WeightedElementsComplicationData_Element::weight(
  self : WeightedElementsComplicationData_Element,
) -> Float {
  let value = m_weighted_elements_complication_data_element__weight.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WeightedElementsComplicationData_Element::cast(
  obj : T,
) -> WeightedElementsComplicationData_Element? {
  @JniRuntime.cast(obj.as_jobject())
}
