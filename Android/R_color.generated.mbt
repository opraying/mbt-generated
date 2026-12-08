///|
/// Docs: <https://developer.android.com/reference/android/R.color>
/// java: android.R$color
pub struct R_color(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_color with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_color with fn from_jobject(obj) {
  R_color(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_color with fn static_class_name() {
  Some(b"android/R$color")
}

///|
pub impl Eq for R_color with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_color with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_color with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_color with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_color with Eq::{equal, not_equal}

///|
pub extend R_color with Hash::{hash_combine, hash}

///|
pub extend R_color with Show::{output, to_string}

///|
pub impl @debug.Debug for R_color with fn to_repr(self) {
  @debug.Repr::opaque_("R_color", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_color with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_color {
  fn as_r_color(Self) -> R_color
}

///|
pub impl IsR_color for R_color with fn as_r_color(self) {
  self
}

///|
pub extend R_color with IsR_color::{as_r_color}

///|
pub impl @JavaLang.IsObject for R_color with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_color with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.color#background_dark>
pub const R_color_background_dark : Int32 = 17170446

///|
/// Docs: <https://developer.android.com/reference/android/R.color#background_light>
pub const R_color_background_light : Int32 = 17170447

///|
/// Docs: <https://developer.android.com/reference/android/R.color#black>
pub const R_color_black : Int32 = 17170444

///|
/// Docs: <https://developer.android.com/reference/android/R.color#darker_gray>
pub const R_color_darker_gray : Int32 = 17170432

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_blue_bright>
pub const R_color_holo_blue_bright : Int32 = 17170459

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_blue_dark>
pub const R_color_holo_blue_dark : Int32 = 17170451

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_blue_light>
pub const R_color_holo_blue_light : Int32 = 17170450

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_green_dark>
pub const R_color_holo_green_dark : Int32 = 17170453

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_green_light>
pub const R_color_holo_green_light : Int32 = 17170452

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_orange_dark>
pub const R_color_holo_orange_dark : Int32 = 17170457

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_orange_light>
pub const R_color_holo_orange_light : Int32 = 17170456

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_purple>
pub const R_color_holo_purple : Int32 = 17170458

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_red_dark>
pub const R_color_holo_red_dark : Int32 = 17170455

///|
/// Docs: <https://developer.android.com/reference/android/R.color#holo_red_light>
pub const R_color_holo_red_light : Int32 = 17170454

///|
/// Docs: <https://developer.android.com/reference/android/R.color#primary_text_dark>
pub const R_color_primary_text_dark : Int32 = 17170433

///|
/// Docs: <https://developer.android.com/reference/android/R.color#primary_text_dark_nodisable>
pub const R_color_primary_text_dark_nodisable : Int32 = 17170434

///|
/// Docs: <https://developer.android.com/reference/android/R.color#primary_text_light>
pub const R_color_primary_text_light : Int32 = 17170435

///|
/// Docs: <https://developer.android.com/reference/android/R.color#primary_text_light_nodisable>
pub const R_color_primary_text_light_nodisable : Int32 = 17170436

///|
/// Docs: <https://developer.android.com/reference/android/R.color#secondary_text_dark>
pub const R_color_secondary_text_dark : Int32 = 17170437

///|
/// Docs: <https://developer.android.com/reference/android/R.color#secondary_text_dark_nodisable>
pub const R_color_secondary_text_dark_nodisable : Int32 = 17170438

///|
/// Docs: <https://developer.android.com/reference/android/R.color#secondary_text_light>
pub const R_color_secondary_text_light : Int32 = 17170439

///|
/// Docs: <https://developer.android.com/reference/android/R.color#secondary_text_light_nodisable>
pub const R_color_secondary_text_light_nodisable : Int32 = 17170440

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_0>
pub const R_color_system_accent1_0 : Int32 = 17170487

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_10>
pub const R_color_system_accent1_10 : Int32 = 17170488

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_100>
pub const R_color_system_accent1_100 : Int32 = 17170490

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_1000>
pub const R_color_system_accent1_1000 : Int32 = 17170499

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_200>
pub const R_color_system_accent1_200 : Int32 = 17170491

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_300>
pub const R_color_system_accent1_300 : Int32 = 17170492

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_400>
pub const R_color_system_accent1_400 : Int32 = 17170493

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_50>
pub const R_color_system_accent1_50 : Int32 = 17170489

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_500>
pub const R_color_system_accent1_500 : Int32 = 17170494

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_600>
pub const R_color_system_accent1_600 : Int32 = 17170495

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_700>
pub const R_color_system_accent1_700 : Int32 = 17170496

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_800>
pub const R_color_system_accent1_800 : Int32 = 17170497

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent1_900>
pub const R_color_system_accent1_900 : Int32 = 17170498

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_0>
pub const R_color_system_accent2_0 : Int32 = 17170500

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_10>
pub const R_color_system_accent2_10 : Int32 = 17170501

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_100>
pub const R_color_system_accent2_100 : Int32 = 17170503

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_1000>
pub const R_color_system_accent2_1000 : Int32 = 17170512

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_200>
pub const R_color_system_accent2_200 : Int32 = 17170504

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_300>
pub const R_color_system_accent2_300 : Int32 = 17170505

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_400>
pub const R_color_system_accent2_400 : Int32 = 17170506

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_50>
pub const R_color_system_accent2_50 : Int32 = 17170502

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_500>
pub const R_color_system_accent2_500 : Int32 = 17170507

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_600>
pub const R_color_system_accent2_600 : Int32 = 17170508

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_700>
pub const R_color_system_accent2_700 : Int32 = 17170509

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_800>
pub const R_color_system_accent2_800 : Int32 = 17170510

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent2_900>
pub const R_color_system_accent2_900 : Int32 = 17170511

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_0>
pub const R_color_system_accent3_0 : Int32 = 17170513

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_10>
pub const R_color_system_accent3_10 : Int32 = 17170514

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_100>
pub const R_color_system_accent3_100 : Int32 = 17170516

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_1000>
pub const R_color_system_accent3_1000 : Int32 = 17170525

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_200>
pub const R_color_system_accent3_200 : Int32 = 17170517

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_300>
pub const R_color_system_accent3_300 : Int32 = 17170518

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_400>
pub const R_color_system_accent3_400 : Int32 = 17170519

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_50>
pub const R_color_system_accent3_50 : Int32 = 17170515

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_500>
pub const R_color_system_accent3_500 : Int32 = 17170520

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_600>
pub const R_color_system_accent3_600 : Int32 = 17170521

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_700>
pub const R_color_system_accent3_700 : Int32 = 17170522

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_800>
pub const R_color_system_accent3_800 : Int32 = 17170523

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_accent3_900>
pub const R_color_system_accent3_900 : Int32 = 17170524

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_background_dark>
pub const R_color_system_background_dark : Int32 = 17170581

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_background_light>
pub const R_color_system_background_light : Int32 = 17170538

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_control_activated_dark>
pub const R_color_system_control_activated_dark : Int32 = 17170599

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_control_activated_light>
pub const R_color_system_control_activated_light : Int32 = 17170556

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_control_highlight_dark>
pub const R_color_system_control_highlight_dark : Int32 = 17170601

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_control_highlight_light>
pub const R_color_system_control_highlight_light : Int32 = 17170558

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_control_normal_dark>
pub const R_color_system_control_normal_dark : Int32 = 17170600

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_control_normal_light>
pub const R_color_system_control_normal_light : Int32 = 17170557

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_0>
pub const R_color_system_error_0 : Int32 = 17170629

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_10>
pub const R_color_system_error_10 : Int32 = 17170630

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_100>
pub const R_color_system_error_100 : Int32 = 17170632

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_1000>
pub const R_color_system_error_1000 : Int32 = 17170641

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_200>
pub const R_color_system_error_200 : Int32 = 17170633

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_300>
pub const R_color_system_error_300 : Int32 = 17170634

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_400>
pub const R_color_system_error_400 : Int32 = 17170635

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_50>
pub const R_color_system_error_50 : Int32 = 17170631

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_500>
pub const R_color_system_error_500 : Int32 = 17170636

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_600>
pub const R_color_system_error_600 : Int32 = 17170637

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_700>
pub const R_color_system_error_700 : Int32 = 17170638

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_800>
pub const R_color_system_error_800 : Int32 = 17170639

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_900>
pub const R_color_system_error_900 : Int32 = 17170640

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_container_dark>
pub const R_color_system_error_container_dark : Int32 = 17170597

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_container_light>
pub const R_color_system_error_container_light : Int32 = 17170554

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_dark>
pub const R_color_system_error_dark : Int32 = 17170595

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_error_light>
pub const R_color_system_error_light : Int32 = 17170552

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_0>
pub const R_color_system_neutral1_0 : Int32 = 17170461

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_10>
pub const R_color_system_neutral1_10 : Int32 = 17170462

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_100>
pub const R_color_system_neutral1_100 : Int32 = 17170464

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_1000>
pub const R_color_system_neutral1_1000 : Int32 = 17170473

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_200>
pub const R_color_system_neutral1_200 : Int32 = 17170465

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_300>
pub const R_color_system_neutral1_300 : Int32 = 17170466

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_400>
pub const R_color_system_neutral1_400 : Int32 = 17170467

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_50>
pub const R_color_system_neutral1_50 : Int32 = 17170463

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_500>
pub const R_color_system_neutral1_500 : Int32 = 17170468

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_600>
pub const R_color_system_neutral1_600 : Int32 = 17170469

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_700>
pub const R_color_system_neutral1_700 : Int32 = 17170470

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_800>
pub const R_color_system_neutral1_800 : Int32 = 17170471

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral1_900>
pub const R_color_system_neutral1_900 : Int32 = 17170472

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_0>
pub const R_color_system_neutral2_0 : Int32 = 17170474

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_10>
pub const R_color_system_neutral2_10 : Int32 = 17170475

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_100>
pub const R_color_system_neutral2_100 : Int32 = 17170477

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_1000>
pub const R_color_system_neutral2_1000 : Int32 = 17170486

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_200>
pub const R_color_system_neutral2_200 : Int32 = 17170478

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_300>
pub const R_color_system_neutral2_300 : Int32 = 17170479

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_400>
pub const R_color_system_neutral2_400 : Int32 = 17170480

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_50>
pub const R_color_system_neutral2_50 : Int32 = 17170476

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_500>
pub const R_color_system_neutral2_500 : Int32 = 17170481

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_600>
pub const R_color_system_neutral2_600 : Int32 = 17170482

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_700>
pub const R_color_system_neutral2_700 : Int32 = 17170483

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_800>
pub const R_color_system_neutral2_800 : Int32 = 17170484

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_neutral2_900>
pub const R_color_system_neutral2_900 : Int32 = 17170485

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_background_dark>
pub const R_color_system_on_background_dark : Int32 = 17170582

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_background_light>
pub const R_color_system_on_background_light : Int32 = 17170539

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_error_container_dark>
pub const R_color_system_on_error_container_dark : Int32 = 17170598

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_error_container_light>
pub const R_color_system_on_error_container_light : Int32 = 17170555

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_error_dark>
pub const R_color_system_on_error_dark : Int32 = 17170596

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_error_light>
pub const R_color_system_on_error_light : Int32 = 17170553

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_primary_container_dark>
pub const R_color_system_on_primary_container_dark : Int32 = 17170570

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_primary_container_light>
pub const R_color_system_on_primary_container_light : Int32 = 17170527

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_primary_dark>
pub const R_color_system_on_primary_dark : Int32 = 17170572

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_primary_fixed>
pub const R_color_system_on_primary_fixed : Int32 = 17170614

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_primary_fixed_variant>
pub const R_color_system_on_primary_fixed_variant : Int32 = 17170615

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_primary_light>
pub const R_color_system_on_primary_light : Int32 = 17170529

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_secondary_container_dark>
pub const R_color_system_on_secondary_container_dark : Int32 = 17170574

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_secondary_container_light>
pub const R_color_system_on_secondary_container_light : Int32 = 17170531

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_secondary_dark>
pub const R_color_system_on_secondary_dark : Int32 = 17170576

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_secondary_fixed>
pub const R_color_system_on_secondary_fixed : Int32 = 17170618

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_secondary_fixed_variant>
pub const R_color_system_on_secondary_fixed_variant : Int32 = 17170619

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_secondary_light>
pub const R_color_system_on_secondary_light : Int32 = 17170533

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_surface_dark>
pub const R_color_system_on_surface_dark : Int32 = 17170584

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_surface_disabled>
pub const R_color_system_on_surface_disabled : Int32 = 17170627

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_surface_light>
pub const R_color_system_on_surface_light : Int32 = 17170541

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_surface_variant_dark>
pub const R_color_system_on_surface_variant_dark : Int32 = 17170593

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_surface_variant_light>
pub const R_color_system_on_surface_variant_light : Int32 = 17170550

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_tertiary_container_dark>
pub const R_color_system_on_tertiary_container_dark : Int32 = 17170578

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_tertiary_container_light>
pub const R_color_system_on_tertiary_container_light : Int32 = 17170535

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_tertiary_dark>
pub const R_color_system_on_tertiary_dark : Int32 = 17170580

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_tertiary_fixed>
pub const R_color_system_on_tertiary_fixed : Int32 = 17170622

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_tertiary_fixed_variant>
pub const R_color_system_on_tertiary_fixed_variant : Int32 = 17170623

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_on_tertiary_light>
pub const R_color_system_on_tertiary_light : Int32 = 17170537

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_outline_dark>
pub const R_color_system_outline_dark : Int32 = 17170594

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_outline_disabled>
pub const R_color_system_outline_disabled : Int32 = 17170628

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_outline_light>
pub const R_color_system_outline_light : Int32 = 17170551

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_outline_variant_dark>
pub const R_color_system_outline_variant_dark : Int32 = 17170625

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_outline_variant_light>
pub const R_color_system_outline_variant_light : Int32 = 17170624

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_neutral_dark>
pub const R_color_system_palette_key_color_neutral_dark : Int32 = 17170610

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_neutral_light>
pub const R_color_system_palette_key_color_neutral_light : Int32 = 17170567

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_neutral_variant_dark>
pub const R_color_system_palette_key_color_neutral_variant_dark : Int32 = 17170611

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_neutral_variant_light>
pub const R_color_system_palette_key_color_neutral_variant_light : Int32 = 17170568

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_primary_dark>
pub const R_color_system_palette_key_color_primary_dark : Int32 = 17170607

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_primary_light>
pub const R_color_system_palette_key_color_primary_light : Int32 = 17170564

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_secondary_dark>
pub const R_color_system_palette_key_color_secondary_dark : Int32 = 17170608

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_secondary_light>
pub const R_color_system_palette_key_color_secondary_light : Int32 = 17170565

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_tertiary_dark>
pub const R_color_system_palette_key_color_tertiary_dark : Int32 = 17170609

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_palette_key_color_tertiary_light>
pub const R_color_system_palette_key_color_tertiary_light : Int32 = 17170566

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_primary_container_dark>
pub const R_color_system_primary_container_dark : Int32 = 17170569

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_primary_container_light>
pub const R_color_system_primary_container_light : Int32 = 17170526

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_primary_dark>
pub const R_color_system_primary_dark : Int32 = 17170571

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_primary_fixed>
pub const R_color_system_primary_fixed : Int32 = 17170612

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_primary_fixed_dim>
pub const R_color_system_primary_fixed_dim : Int32 = 17170613

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_primary_light>
pub const R_color_system_primary_light : Int32 = 17170528

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_secondary_container_dark>
pub const R_color_system_secondary_container_dark : Int32 = 17170573

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_secondary_container_light>
pub const R_color_system_secondary_container_light : Int32 = 17170530

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_secondary_dark>
pub const R_color_system_secondary_dark : Int32 = 17170575

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_secondary_fixed>
pub const R_color_system_secondary_fixed : Int32 = 17170616

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_secondary_fixed_dim>
pub const R_color_system_secondary_fixed_dim : Int32 = 17170617

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_secondary_light>
pub const R_color_system_secondary_light : Int32 = 17170532

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_bright_dark>
pub const R_color_system_surface_bright_dark : Int32 = 17170590

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_bright_light>
pub const R_color_system_surface_bright_light : Int32 = 17170547

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_dark>
pub const R_color_system_surface_container_dark : Int32 = 17170587

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_high_dark>
pub const R_color_system_surface_container_high_dark : Int32 = 17170588

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_high_light>
pub const R_color_system_surface_container_high_light : Int32 = 17170545

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_highest_dark>
pub const R_color_system_surface_container_highest_dark : Int32 = 17170589

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_highest_light>
pub const R_color_system_surface_container_highest_light : Int32 = 17170546

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_light>
pub const R_color_system_surface_container_light : Int32 = 17170544

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_low_dark>
pub const R_color_system_surface_container_low_dark : Int32 = 17170585

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_low_light>
pub const R_color_system_surface_container_low_light : Int32 = 17170542

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_lowest_dark>
pub const R_color_system_surface_container_lowest_dark : Int32 = 17170586

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_container_lowest_light>
pub const R_color_system_surface_container_lowest_light : Int32 = 17170543

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_dark>
pub const R_color_system_surface_dark : Int32 = 17170583

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_dim_dark>
pub const R_color_system_surface_dim_dark : Int32 = 17170591

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_dim_light>
pub const R_color_system_surface_dim_light : Int32 = 17170548

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_disabled>
pub const R_color_system_surface_disabled : Int32 = 17170626

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_light>
pub const R_color_system_surface_light : Int32 = 17170540

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_variant_dark>
pub const R_color_system_surface_variant_dark : Int32 = 17170592

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_surface_variant_light>
pub const R_color_system_surface_variant_light : Int32 = 17170549

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_tertiary_container_dark>
pub const R_color_system_tertiary_container_dark : Int32 = 17170577

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_tertiary_container_light>
pub const R_color_system_tertiary_container_light : Int32 = 17170534

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_tertiary_dark>
pub const R_color_system_tertiary_dark : Int32 = 17170579

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_tertiary_fixed>
pub const R_color_system_tertiary_fixed : Int32 = 17170620

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_tertiary_fixed_dim>
pub const R_color_system_tertiary_fixed_dim : Int32 = 17170621

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_tertiary_light>
pub const R_color_system_tertiary_light : Int32 = 17170536

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_hint_inverse_dark>
pub const R_color_system_text_hint_inverse_dark : Int32 = 17170606

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_hint_inverse_light>
pub const R_color_system_text_hint_inverse_light : Int32 = 17170563

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_primary_inverse_dark>
pub const R_color_system_text_primary_inverse_dark : Int32 = 17170602

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_primary_inverse_disable_only_dark>
pub const R_color_system_text_primary_inverse_disable_only_dark : Int32 = 17170604

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_primary_inverse_disable_only_light>
pub const R_color_system_text_primary_inverse_disable_only_light : Int32 = 17170561

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_primary_inverse_light>
pub const R_color_system_text_primary_inverse_light : Int32 = 17170559

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_secondary_and_tertiary_inverse_dark>
pub const R_color_system_text_secondary_and_tertiary_inverse_dark : Int32 = 17170603

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_secondary_and_tertiary_inverse_disabled_dark>
pub const R_color_system_text_secondary_and_tertiary_inverse_disabled_dark : Int32 = 17170605

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_secondary_and_tertiary_inverse_disabled_light>
pub const R_color_system_text_secondary_and_tertiary_inverse_disabled_light : Int32 = 17170562

///|
/// Docs: <https://developer.android.com/reference/android/R.color#system_text_secondary_and_tertiary_inverse_light>
pub const R_color_system_text_secondary_and_tertiary_inverse_light : Int32 = 17170560

///|
/// Docs: <https://developer.android.com/reference/android/R.color#tab_indicator_text>
pub const R_color_tab_indicator_text : Int32 = 17170441

///|
/// Docs: <https://developer.android.com/reference/android/R.color#tertiary_text_dark>
pub const R_color_tertiary_text_dark : Int32 = 17170448

///|
/// Docs: <https://developer.android.com/reference/android/R.color#tertiary_text_light>
pub const R_color_tertiary_text_light : Int32 = 17170449

///|
/// Docs: <https://developer.android.com/reference/android/R.color#transparent>
pub const R_color_transparent : Int32 = 17170445

///|
/// Docs: <https://developer.android.com/reference/android/R.color#white>
pub const R_color_white : Int32 = 17170443

///|
/// Docs: <https://developer.android.com/reference/android/R.color#widget_edittext_dark>
pub const R_color_widget_edittext_dark : Int32 = 17170442

///|
let m_r_color__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$color", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.color#color()>
pub fn R_color::new() -> R_color {
  let made = m_r_color__new.invoke_new_0()
  match made {
    Some(obj) => R_color::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_color::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_color::cast(obj : T) -> R_color? {
  @JniRuntime.cast(obj.as_jobject())
}
