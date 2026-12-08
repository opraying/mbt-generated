///|
/// signature: Ljava/lang/Enum<Landroidx/fragment/app/SpecialEffectsController$Operation$State;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State>
/// java: androidx.fragment.app.SpecialEffectsController$Operation$State
pub struct SpecialEffectsController_Operation_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_State with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_State with fn from_jobject(
  obj,
) {
  SpecialEffectsController_Operation_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_State with fn static_class_name() {
  Some(b"androidx/fragment/app/SpecialEffectsController$Operation$State")
}

///|
pub impl Eq for SpecialEffectsController_Operation_State with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SpecialEffectsController_Operation_State with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpecialEffectsController_Operation_State with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpecialEffectsController_Operation_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpecialEffectsController_Operation_State with Eq::{equal, not_equal}

///|
pub extend SpecialEffectsController_Operation_State with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SpecialEffectsController_Operation_State with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SpecialEffectsController_Operation_State with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SpecialEffectsController_Operation_State",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpecialEffectsController_Operation_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpecialEffectsController_Operation_State {
  fn as_special_effects_controller_operation_state(Self) -> SpecialEffectsController_Operation_State
}

///|
pub impl IsSpecialEffectsController_Operation_State for SpecialEffectsController_Operation_State with fn as_special_effects_controller_operation_state(
  self,
) {
  self
}

///|
pub extend SpecialEffectsController_Operation_State with IsSpecialEffectsController_Operation_State::{
  as_special_effects_controller_operation_state,
}

///|
pub impl @JavaIo.IsSerializable for SpecialEffectsController_Operation_State with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_State with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for SpecialEffectsController_Operation_State with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_State with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for SpecialEffectsController_Operation_State with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_State with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for SpecialEffectsController_Operation_State with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_State with @JavaLang.IsObject::{
  as_object,
}

///|
let f_special_effects_controller_operation_state__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"Companion",
  b"Landroidx/fragment/app/SpecialEffectsController$Operation$State$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#Companion>
pub fn SpecialEffectsController_Operation_State::get_companion() -> SpecialEffectsController_Operation_State_Companion {
  match
    f_special_effects_controller_operation_state__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_State_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      SpecialEffectsController_Operation_State_Companion::from_jobject(obj)
  }
}

///|
let f_special_effects_controller_operation_state__gone : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"GONE", b"Landroidx/fragment/app/SpecialEffectsController$Operation$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#GONE>
pub fn SpecialEffectsController_Operation_State::get_gone() -> SpecialEffectsController_Operation_State {
  match f_special_effects_controller_operation_state__gone.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_State::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpecialEffectsController_Operation_State::from_jobject(obj)
  }
}

///|
let f_special_effects_controller_operation_state__invisible : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"INVISIBLE",
  b"Landroidx/fragment/app/SpecialEffectsController$Operation$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#INVISIBLE>
pub fn SpecialEffectsController_Operation_State::get_invisible() -> SpecialEffectsController_Operation_State {
  match
    f_special_effects_controller_operation_state__invisible.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_State::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpecialEffectsController_Operation_State::from_jobject(obj)
  }
}

///|
let f_special_effects_controller_operation_state__removed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"REMOVED",
  b"Landroidx/fragment/app/SpecialEffectsController$Operation$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#REMOVED>
pub fn SpecialEffectsController_Operation_State::get_removed() -> SpecialEffectsController_Operation_State {
  match f_special_effects_controller_operation_state__removed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_State::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpecialEffectsController_Operation_State::from_jobject(obj)
  }
}

///|
let f_special_effects_controller_operation_state__visible : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"VISIBLE",
  b"Landroidx/fragment/app/SpecialEffectsController$Operation$State;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#VISIBLE>
pub fn SpecialEffectsController_Operation_State::get_visible() -> SpecialEffectsController_Operation_State {
  match f_special_effects_controller_operation_state__visible.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_State::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpecialEffectsController_Operation_State::from_jobject(obj)
  }
}

///|
let m_special_effects_controller_operation_state__apply_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"applyState",
  b"(Landroid/view/View;Landroid/view/ViewGroup;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#applyState(android.view.View,%20android.view.ViewGroup)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup] SpecialEffectsController_Operation_State::apply_state(
  self : SpecialEffectsController_Operation_State,
  view : T0,
  container : T1,
) -> Unit {
  m_special_effects_controller_operation_state__apply_state.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    container.as_view_group().as_jobject(),
  )
}

///|
let m_special_effects_controller_operation_state__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"getEntries",
  b"()Lkotlin/enums/EnumEntries;", true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/fragment/app/SpecialEffectsController$Operation$State;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#getEntries()>
pub fn SpecialEffectsController_Operation_State::entries() -> @KotlinEnums.EnumEntries[
  SpecialEffectsController_Operation_State,
] {
  let value = m_special_effects_controller_operation_state__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_special_effects_controller_operation_state__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"from", b"(I)Landroidx/fragment/app/SpecialEffectsController$Operation$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#from(int)>
pub fn SpecialEffectsController_Operation_State::from(
  visibility : Int32,
) -> SpecialEffectsController_Operation_State {
  let value = m_special_effects_controller_operation_state__from.invoke_static_obj_i32(
    visibility,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_State::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpecialEffectsController_Operation_State::from_jobject(obj)
  }
}

///|
let m_special_effects_controller_operation_state__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"valueOf",
  b"(Ljava/lang/String;)Landroidx/fragment/app/SpecialEffectsController$Operation$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#valueOf(java.lang.String)>
pub fn SpecialEffectsController_Operation_State::value_of(
  name : String,
) -> SpecialEffectsController_Operation_State? {
  let args = m_special_effects_controller_operation_state__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_special_effects_controller_operation_state__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_special_effects_controller_operation_state__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(SpecialEffectsController_Operation_State::from_jobject(obj))
  }
}

///|
let m_special_effects_controller_operation_state__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State", b"values", b"()[Landroidx/fragment/app/SpecialEffectsController$Operation$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State#values()>
pub fn SpecialEffectsController_Operation_State::values() -> @JniRuntime.JObjectArray[
  SpecialEffectsController_Operation_State,
]? {
  let value = m_special_effects_controller_operation_state__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpecialEffectsController_Operation_State::cast(
  obj : T,
) -> SpecialEffectsController_Operation_State? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn SpecialEffectsController_Operation_State::name(
  self : SpecialEffectsController_Operation_State,
) -> String {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn SpecialEffectsController_Operation_State::ordinal(
  self : SpecialEffectsController_Operation_State,
) -> Int32 {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn SpecialEffectsController_Operation_State::to_string_(
  self : SpecialEffectsController_Operation_State,
) -> String {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpecialEffectsController_Operation_State::equals(
  self : SpecialEffectsController_Operation_State,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn SpecialEffectsController_Operation_State::hash_code(
  self : SpecialEffectsController_Operation_State,
) -> Int32 {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn SpecialEffectsController_Operation_State::clone(
  self : SpecialEffectsController_Operation_State,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsSpecialEffectsController_Operation_State] SpecialEffectsController_Operation_State::compare_to(
  self : SpecialEffectsController_Operation_State,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_special_effects_controller_operation_state())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn SpecialEffectsController_Operation_State::declaring_class(
  self : SpecialEffectsController_Operation_State,
) -> @JavaLang.Class[SpecialEffectsController_Operation_State] {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn SpecialEffectsController_Operation_State::finalize(
  self : SpecialEffectsController_Operation_State,
) -> Unit {
  let super_ : @JavaLang.Enum[SpecialEffectsController_Operation_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
