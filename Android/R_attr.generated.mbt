/// Docs: <https://developer.android.com/reference/android/R.attr>
/// java: android.R$attr
pub struct R_attr(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for R_attr with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for R_attr with from_jobject(obj) {
  R_attr(obj)
}

pub impl @JniRuntime.JavaObject for R_attr with static_class_name() {
  Some(b"android/R$attr")
}

pub impl Eq for R_attr with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for R_attr with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for R_attr with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend R_attr with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend R_attr with Eq::{equal, not_equal}

pub extend R_attr with Hash::{hash_combine, hash}

pub extend R_attr with Show::{output, to_string}

pub impl @debug.Debug for R_attr with to_repr(self) {
  @debug.Repr::opaque_("R_attr", @debug.Repr::literal(self.0.to_string()))
}

pub extend R_attr with @debug.Debug::{to_repr}

pub(open) trait IsR_attr {
  as_r_attr(Self) -> R_attr
}

pub impl IsR_attr for R_attr with as_r_attr(self) {
  self
}

pub extend R_attr with IsR_attr::{as_r_attr}

pub impl @JavaLang.IsObject for R_attr with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend R_attr with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/R.attr#absListViewStyle>
pub const R_attr_absListViewStyle : Int = 16842858

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityDataSensitive>
pub const R_attr_accessibilityDataSensitive : Int = 16844407

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityEventTypes>
pub const R_attr_accessibilityEventTypes : Int = 16843648

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityFeedbackType>
pub const R_attr_accessibilityFeedbackType : Int = 16843650

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityFlags>
pub const R_attr_accessibilityFlags : Int = 16843652

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityHeading>
pub const R_attr_accessibilityHeading : Int = 16844160

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityLiveRegion>
pub const R_attr_accessibilityLiveRegion : Int = 16843758

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityPaneTitle>
pub const R_attr_accessibilityPaneTitle : Int = 16844156

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityTraversalAfter>
pub const R_attr_accessibilityTraversalAfter : Int = 16843986

/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityTraversalBefore>
pub const R_attr_accessibilityTraversalBefore : Int = 16843985

/// Docs: <https://developer.android.com/reference/android/R.attr#accountPreferences>
pub const R_attr_accountPreferences : Int = 16843423

/// Docs: <https://developer.android.com/reference/android/R.attr#accountType>
pub const R_attr_accountType : Int = 16843407

/// Docs: <https://developer.android.com/reference/android/R.attr#action>
pub const R_attr_action : Int = 16842797

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarDivider>
pub const R_attr_actionBarDivider : Int = 16843675

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarItemBackground>
pub const R_attr_actionBarItemBackground : Int = 16843676

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarPopupTheme>
pub const R_attr_actionBarPopupTheme : Int = 16843917

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarSize>
pub const R_attr_actionBarSize : Int = 16843499

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarSplitStyle>
pub const R_attr_actionBarSplitStyle : Int = 16843656

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarStyle>
pub const R_attr_actionBarStyle : Int = 16843470

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarTabBarStyle>
pub const R_attr_actionBarTabBarStyle : Int = 16843508

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarTabStyle>
pub const R_attr_actionBarTabStyle : Int = 16843507

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarTabTextStyle>
pub const R_attr_actionBarTabTextStyle : Int = 16843509

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarTheme>
pub const R_attr_actionBarTheme : Int = 16843825

/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarWidgetTheme>
pub const R_attr_actionBarWidgetTheme : Int = 16843671

/// Docs: <https://developer.android.com/reference/android/R.attr#actionButtonStyle>
pub const R_attr_actionButtonStyle : Int = 16843480

/// Docs: <https://developer.android.com/reference/android/R.attr#actionDropDownStyle>
pub const R_attr_actionDropDownStyle : Int = 16843479

/// Docs: <https://developer.android.com/reference/android/R.attr#actionLayout>
pub const R_attr_actionLayout : Int = 16843515

/// Docs: <https://developer.android.com/reference/android/R.attr#actionMenuTextAppearance>
pub const R_attr_actionMenuTextAppearance : Int = 16843616

/// Docs: <https://developer.android.com/reference/android/R.attr#actionMenuTextColor>
pub const R_attr_actionMenuTextColor : Int = 16843617

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeBackground>
pub const R_attr_actionModeBackground : Int = 16843483

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeCloseButtonStyle>
pub const R_attr_actionModeCloseButtonStyle : Int = 16843511

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeCloseDrawable>
pub const R_attr_actionModeCloseDrawable : Int = 16843484

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeCopyDrawable>
pub const R_attr_actionModeCopyDrawable : Int = 16843538

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeCutDrawable>
pub const R_attr_actionModeCutDrawable : Int = 16843537

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeFindDrawable>
pub const R_attr_actionModeFindDrawable : Int = 16843898

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModePasteDrawable>
pub const R_attr_actionModePasteDrawable : Int = 16843539

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeSelectAllDrawable>
pub const R_attr_actionModeSelectAllDrawable : Int = 16843646

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeShareDrawable>
pub const R_attr_actionModeShareDrawable : Int = 16843897

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeSplitBackground>
pub const R_attr_actionModeSplitBackground : Int = 16843677

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeStyle>
pub const R_attr_actionModeStyle : Int = 16843668

/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeWebSearchDrawable>
pub const R_attr_actionModeWebSearchDrawable : Int = 16843899

/// Docs: <https://developer.android.com/reference/android/R.attr#actionOverflowButtonStyle>
pub const R_attr_actionOverflowButtonStyle : Int = 16843510

/// Docs: <https://developer.android.com/reference/android/R.attr#actionOverflowMenuStyle>
pub const R_attr_actionOverflowMenuStyle : Int = 16843844

/// Docs: <https://developer.android.com/reference/android/R.attr#actionProviderClass>
pub const R_attr_actionProviderClass : Int = 16843657

/// Docs: <https://developer.android.com/reference/android/R.attr#actionViewClass>
pub const R_attr_actionViewClass : Int = 16843516

/// Docs: <https://developer.android.com/reference/android/R.attr#activatedBackgroundIndicator>
pub const R_attr_activatedBackgroundIndicator : Int = 16843517

/// Docs: <https://developer.android.com/reference/android/R.attr#activityCloseEnterAnimation>
pub const R_attr_activityCloseEnterAnimation : Int = 16842938

/// Docs: <https://developer.android.com/reference/android/R.attr#activityCloseExitAnimation>
pub const R_attr_activityCloseExitAnimation : Int = 16842939

/// Docs: <https://developer.android.com/reference/android/R.attr#activityOpenEnterAnimation>
pub const R_attr_activityOpenEnterAnimation : Int = 16842936

/// Docs: <https://developer.android.com/reference/android/R.attr#activityOpenExitAnimation>
pub const R_attr_activityOpenExitAnimation : Int = 16842937

/// Docs: <https://developer.android.com/reference/android/R.attr#addPrintersActivity>
pub const R_attr_addPrintersActivity : Int = 16843750

/// Docs: <https://developer.android.com/reference/android/R.attr#addStatesFromChildren>
pub const R_attr_addStatesFromChildren : Int = 16842992

/// Docs: <https://developer.android.com/reference/android/R.attr#adjustViewBounds>
pub const R_attr_adjustViewBounds : Int = 16843038

/// Docs: <https://developer.android.com/reference/android/R.attr#advancedPrintOptionsActivity>
pub const R_attr_advancedPrintOptionsActivity : Int = 16843761

/// Docs: <https://developer.android.com/reference/android/R.attr#alertDialogIcon>
pub const R_attr_alertDialogIcon : Int = 16843605

/// Docs: <https://developer.android.com/reference/android/R.attr#alertDialogStyle>
pub const R_attr_alertDialogStyle : Int = 16842845

/// Docs: <https://developer.android.com/reference/android/R.attr#alertDialogTheme>
pub const R_attr_alertDialogTheme : Int = 16843529

/// Docs: <https://developer.android.com/reference/android/R.attr#alignmentMode>
pub const R_attr_alignmentMode : Int = 16843642

/// Docs: <https://developer.android.com/reference/android/R.attr#allContactsName>
pub const R_attr_allContactsName : Int = 16843468

/// Docs: <https://developer.android.com/reference/android/R.attr#allow>
pub const R_attr_allow : Int = 16844430

/// Docs: <https://developer.android.com/reference/android/R.attr#allowAudioPlaybackCapture>
pub const R_attr_allowAudioPlaybackCapture : Int = 16844289

/// Docs: <https://developer.android.com/reference/android/R.attr#allowBackup>
pub const R_attr_allowBackup : Int = 16843392

/// Docs: <https://developer.android.com/reference/android/R.attr#allowClearUserData>
pub const R_attr_allowClearUserData : Int = 16842757

/// Docs: <https://developer.android.com/reference/android/R.attr#allowClickWhenDisabled>
pub const R_attr_allowClickWhenDisabled : Int = 16844312

/// Docs: <https://developer.android.com/reference/android/R.attr#allowCrossUidActivitySwitchFromBelow>
pub const R_attr_allowCrossUidActivitySwitchFromBelow : Int = 16844449

/// Docs: <https://developer.android.com/reference/android/R.attr#allowEmbedded>
pub const R_attr_allowEmbedded : Int = 16843765

/// Docs: <https://developer.android.com/reference/android/R.attr#allowGameAngleDriver>
pub const R_attr_allowGameAngleDriver : Int = 16844376

/// Docs: <https://developer.android.com/reference/android/R.attr#allowGameDownscaling>
pub const R_attr_allowGameDownscaling : Int = 16844377

/// Docs: <https://developer.android.com/reference/android/R.attr#allowGameFpsOverride>
pub const R_attr_allowGameFpsOverride : Int = 16844378

/// Docs: <https://developer.android.com/reference/android/R.attr#allowNativeHeapPointerTagging>
pub const R_attr_allowNativeHeapPointerTagging : Int = 16844306

/// Docs: <https://developer.android.com/reference/android/R.attr#allowParallelSyncs>
pub const R_attr_allowParallelSyncs : Int = 16843570

/// Docs: <https://developer.android.com/reference/android/R.attr#allowSharedIsolatedProcess>
pub const R_attr_allowSharedIsolatedProcess : Int = 16844413

/// Docs: <https://developer.android.com/reference/android/R.attr#allowSingleTap>
pub const R_attr_allowSingleTap : Int = 16843353

/// Docs: <https://developer.android.com/reference/android/R.attr#allowTaskReparenting>
pub const R_attr_allowTaskReparenting : Int = 16843268

/// Docs: <https://developer.android.com/reference/android/R.attr#allowUndo>
pub const R_attr_allowUndo : Int = 16843999

/// Docs: <https://developer.android.com/reference/android/R.attr#allowUntrustedActivityEmbedding>
pub const R_attr_allowUntrustedActivityEmbedding : Int = 16844393

/// Docs: <https://developer.android.com/reference/android/R.attr#allowUpdateOwnership>
pub const R_attr_allowUpdateOwnership : Int = 16844416

/// Docs: <https://developer.android.com/reference/android/R.attr#alpha>
pub const R_attr_alpha : Int = 16843551

/// Docs: <https://developer.android.com/reference/android/R.attr#alphabeticModifiers>
pub const R_attr_alphabeticModifiers : Int = 16844110

/// Docs: <https://developer.android.com/reference/android/R.attr#alphabeticShortcut>
pub const R_attr_alphabeticShortcut : Int = 16843235

/// Docs: <https://developer.android.com/reference/android/R.attr#alwaysDrawnWithCache>
pub const R_attr_alwaysDrawnWithCache : Int = 16842991

/// Docs: <https://developer.android.com/reference/android/R.attr#alwaysRetainTaskState>
pub const R_attr_alwaysRetainTaskState : Int = 16843267

/// Docs: <https://developer.android.com/reference/android/R.attr#amPmBackgroundColor>
pub const R_attr_amPmBackgroundColor : Int = 16843941

/// Docs: <https://developer.android.com/reference/android/R.attr#amPmTextColor>
pub const R_attr_amPmTextColor : Int = 16843940

/// Docs: <https://developer.android.com/reference/android/R.attr#ambientShadowAlpha>
pub const R_attr_ambientShadowAlpha : Int = 16843966

/// Docs: <https://developer.android.com/reference/android/R.attr#angle>
pub const R_attr_angle : Int = 16843168

/// Docs: <https://developer.android.com/reference/android/R.attr#animateFirstView>
pub const R_attr_animateFirstView : Int = 16843477

/// Docs: <https://developer.android.com/reference/android/R.attr#animateLayoutChanges>
pub const R_attr_animateLayoutChanges : Int = 16843506

/// Docs: <https://developer.android.com/reference/android/R.attr#animateOnClick>
pub const R_attr_animateOnClick : Int = 16843356

/// Docs: <https://developer.android.com/reference/android/R.attr#animatedImageDrawable>
pub const R_attr_animatedImageDrawable : Int = 16844298

/// Docs: <https://developer.android.com/reference/android/R.attr#animation>
pub const R_attr_animation : Int = 16843213

/// Docs: <https://developer.android.com/reference/android/R.attr#animationCache>
pub const R_attr_animationCache : Int = 16842989

/// Docs: <https://developer.android.com/reference/android/R.attr#animationDuration>
pub const R_attr_animationDuration : Int = 16843026

/// Docs: <https://developer.android.com/reference/android/R.attr#animationOrder>
pub const R_attr_animationOrder : Int = 16843214

/// Docs: <https://developer.android.com/reference/android/R.attr#animationResolution>
pub const R_attr_animationResolution : Int = 16843546

/// Docs: <https://developer.android.com/reference/android/R.attr#antialias>
pub const R_attr_antialias : Int = 16843034

/// Docs: <https://developer.android.com/reference/android/R.attr#anyDensity>
pub const R_attr_anyDensity : Int = 16843372

/// Docs: <https://developer.android.com/reference/android/R.attr#apduServiceBanner>
pub const R_attr_apduServiceBanner : Int = 16843757

/// Docs: <https://developer.android.com/reference/android/R.attr#apiKey>
pub const R_attr_apiKey : Int = 16843281

/// Docs: <https://developer.android.com/reference/android/R.attr#appCategory>
pub const R_attr_appCategory : Int = 16844101

/// Docs: <https://developer.android.com/reference/android/R.attr#appComponentFactory>
pub const R_attr_appComponentFactory : Int = 16844154

/// Docs: <https://developer.android.com/reference/android/R.attr#attributionTags>
pub const R_attr_attributionTags : Int = 16844354

/// Docs: <https://developer.android.com/reference/android/R.attr#attributionsAreUserVisible>
pub const R_attr_attributionsAreUserVisible : Int = 16844363

/// Docs: <https://developer.android.com/reference/android/R.attr#author>
pub const R_attr_author : Int = 16843444

/// Docs: <https://developer.android.com/reference/android/R.attr#authorities>
pub const R_attr_authorities : Int = 16842776

/// Docs: <https://developer.android.com/reference/android/R.attr#autoAdvanceViewId>
pub const R_attr_autoAdvanceViewId : Int = 16843535

/// Docs: <https://developer.android.com/reference/android/R.attr#autoCompleteTextViewStyle>
pub const R_attr_autoCompleteTextViewStyle : Int = 16842859

/// Docs: <https://developer.android.com/reference/android/R.attr#autoHandwritingEnabled>
pub const R_attr_autoHandwritingEnabled : Int = 16844382

/// Docs: <https://developer.android.com/reference/android/R.attr#autoLink>
pub const R_attr_autoLink : Int = 16842928

/// Docs: <https://developer.android.com/reference/android/R.attr#autoMirrored>
pub const R_attr_autoMirrored : Int = 16843754

/// Docs: <https://developer.android.com/reference/android/R.attr#autoRemoveFromRecents>
pub const R_attr_autoRemoveFromRecents : Int = 16843847

/// Docs: <https://developer.android.com/reference/android/R.attr#autoRevokePermissions>
pub const R_attr_autoRevokePermissions : Int = 16844307

/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizeMaxTextSize>
pub const R_attr_autoSizeMaxTextSize : Int = 16844102

/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizeMinTextSize>
pub const R_attr_autoSizeMinTextSize : Int = 16844088

/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizePresetSizes>
pub const R_attr_autoSizePresetSizes : Int = 16844087

/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizeStepGranularity>
pub const R_attr_autoSizeStepGranularity : Int = 16844086

/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizeTextType>
pub const R_attr_autoSizeTextType : Int = 16844085

/// Docs: <https://developer.android.com/reference/android/R.attr#autoStart>
pub const R_attr_autoStart : Int = 16843445

/// Docs: <https://developer.android.com/reference/android/R.attr#autoText>
pub const R_attr_autoText : Int = 16843114

/// Docs: <https://developer.android.com/reference/android/R.attr#autoTransact>
pub const R_attr_autoTransact : Int = 16844441

/// Docs: <https://developer.android.com/reference/android/R.attr#autoUrlDetect>
pub const R_attr_autoUrlDetect : Int = 16843404

/// Docs: <https://developer.android.com/reference/android/R.attr#autoVerify>
pub const R_attr_autoVerify : Int = 16844014

/// Docs: <https://developer.android.com/reference/android/R.attr#autofillHints>
pub const R_attr_autofillHints : Int = 16844118

/// Docs: <https://developer.android.com/reference/android/R.attr#autofilledHighlight>
pub const R_attr_autofilledHighlight : Int = 16844136

/// Docs: <https://developer.android.com/reference/android/R.attr#backdropColor>
pub const R_attr_backdropColor : Int = 16844402

/// Docs: <https://developer.android.com/reference/android/R.attr#background>
pub const R_attr_background : Int = 16842964

/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundDimAmount>
pub const R_attr_backgroundDimAmount : Int = 16842802

/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundDimEnabled>
pub const R_attr_backgroundDimEnabled : Int = 16843295

/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundSplit>
pub const R_attr_backgroundSplit : Int = 16843659

/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundStacked>
pub const R_attr_backgroundStacked : Int = 16843658

/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundTint>
pub const R_attr_backgroundTint : Int = 16843883

/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundTintMode>
pub const R_attr_backgroundTintMode : Int = 16843884

/// Docs: <https://developer.android.com/reference/android/R.attr#backupAgent>
pub const R_attr_backupAgent : Int = 16843391

/// Docs: <https://developer.android.com/reference/android/R.attr#backupInForeground>
pub const R_attr_backupInForeground : Int = 16844058

/// Docs: <https://developer.android.com/reference/android/R.attr#banner>
pub const R_attr_banner : Int = 16843762

/// Docs: <https://developer.android.com/reference/android/R.attr#baseline>
pub const R_attr_baseline : Int = 16843548

/// Docs: <https://developer.android.com/reference/android/R.attr#baselineAlignBottom>
pub const R_attr_baselineAlignBottom : Int = 16843042

/// Docs: <https://developer.android.com/reference/android/R.attr#baselineAligned>
pub const R_attr_baselineAligned : Int = 16843046

/// Docs: <https://developer.android.com/reference/android/R.attr#baselineAlignedChildIndex>
pub const R_attr_baselineAlignedChildIndex : Int = 16843047

/// Docs: <https://developer.android.com/reference/android/R.attr#bitmap>
pub const R_attr_bitmap : Int = 16844054

/// Docs: <https://developer.android.com/reference/android/R.attr#borderlessButtonStyle>
pub const R_attr_borderlessButtonStyle : Int = 16843563

/// Docs: <https://developer.android.com/reference/android/R.attr#bottom>
pub const R_attr_bottom : Int = 16843184

/// Docs: <https://developer.android.com/reference/android/R.attr#bottomBright>
pub const R_attr_bottomBright : Int = 16842957

/// Docs: <https://developer.android.com/reference/android/R.attr#bottomDark>
pub const R_attr_bottomDark : Int = 16842953

/// Docs: <https://developer.android.com/reference/android/R.attr#bottomLeftRadius>
pub const R_attr_bottomLeftRadius : Int = 16843179

/// Docs: <https://developer.android.com/reference/android/R.attr#bottomMedium>
pub const R_attr_bottomMedium : Int = 16842958

/// Docs: <https://developer.android.com/reference/android/R.attr#bottomOffset>
pub const R_attr_bottomOffset : Int = 16843351

/// Docs: <https://developer.android.com/reference/android/R.attr#bottomRightRadius>
pub const R_attr_bottomRightRadius : Int = 16843180

/// Docs: <https://developer.android.com/reference/android/R.attr#breadCrumbShortTitle>
pub const R_attr_breadCrumbShortTitle : Int = 16843524

/// Docs: <https://developer.android.com/reference/android/R.attr#breadCrumbTitle>
pub const R_attr_breadCrumbTitle : Int = 16843523

/// Docs: <https://developer.android.com/reference/android/R.attr#breakStrategy>
pub const R_attr_breakStrategy : Int = 16843997

/// Docs: <https://developer.android.com/reference/android/R.attr#bufferType>
pub const R_attr_bufferType : Int = 16843086

/// Docs: <https://developer.android.com/reference/android/R.attr#button>
pub const R_attr_button : Int = 16843015

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarButtonStyle>
pub const R_attr_buttonBarButtonStyle : Int = 16843567

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarNegativeButtonStyle>
pub const R_attr_buttonBarNegativeButtonStyle : Int = 16843915

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarNeutralButtonStyle>
pub const R_attr_buttonBarNeutralButtonStyle : Int = 16843914

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarPositiveButtonStyle>
pub const R_attr_buttonBarPositiveButtonStyle : Int = 16843913

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarStyle>
pub const R_attr_buttonBarStyle : Int = 16843566

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonCornerRadius>
pub const R_attr_buttonCornerRadius : Int = 16844149

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonGravity>
pub const R_attr_buttonGravity : Int = 16844030

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonStyle>
pub const R_attr_buttonStyle : Int = 16842824

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonStyleInset>
pub const R_attr_buttonStyleInset : Int = 16842826

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonStyleSmall>
pub const R_attr_buttonStyleSmall : Int = 16842825

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonStyleToggle>
pub const R_attr_buttonStyleToggle : Int = 16842827

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonTint>
pub const R_attr_buttonTint : Int = 16843887

/// Docs: <https://developer.android.com/reference/android/R.attr#buttonTintMode>
pub const R_attr_buttonTintMode : Int = 16843888

/// Docs: <https://developer.android.com/reference/android/R.attr#cacheColorHint>
pub const R_attr_cacheColorHint : Int = 16843009

/// Docs: <https://developer.android.com/reference/android/R.attr#calendarTextColor>
pub const R_attr_calendarTextColor : Int = 16843931

/// Docs: <https://developer.android.com/reference/android/R.attr#calendarViewShown>
pub const R_attr_calendarViewShown : Int = 16843596

/// Docs: <https://developer.android.com/reference/android/R.attr#calendarViewStyle>
pub const R_attr_calendarViewStyle : Int = 16843613

/// Docs: <https://developer.android.com/reference/android/R.attr#canControlMagnification>
pub const R_attr_canControlMagnification : Int = 16844039

/// Docs: <https://developer.android.com/reference/android/R.attr#canDisplayOnRemoteDevices>
pub const R_attr_canDisplayOnRemoteDevices : Int = 16844368

/// Docs: <https://developer.android.com/reference/android/R.attr#canPauseRecording>
pub const R_attr_canPauseRecording : Int = 16844314

/// Docs: <https://developer.android.com/reference/android/R.attr#canPerformGestures>
pub const R_attr_canPerformGestures : Int = 16844045

/// Docs: <https://developer.android.com/reference/android/R.attr#canRecord>
pub const R_attr_canRecord : Int = 16844060

/// Docs: <https://developer.android.com/reference/android/R.attr#canRequestEnhancedWebAccessibility>
pub const R_attr_canRequestEnhancedWebAccessibility : Int = 16843736

/// Docs: <https://developer.android.com/reference/android/R.attr#canRequestFilterKeyEvents>
pub const R_attr_canRequestFilterKeyEvents : Int = 16843737

/// Docs: <https://developer.android.com/reference/android/R.attr#canRequestFingerprintGestures>
pub const R_attr_canRequestFingerprintGestures : Int = 16844109

/// Docs: <https://developer.android.com/reference/android/R.attr#canRequestTouchExplorationMode>
pub const R_attr_canRequestTouchExplorationMode : Int = 16843735

/// Docs: <https://developer.android.com/reference/android/R.attr#canRetrieveWindowContent>
pub const R_attr_canRetrieveWindowContent : Int = 16843653

/// Docs: <https://developer.android.com/reference/android/R.attr#canTakeScreenshot>
pub const R_attr_canTakeScreenshot : Int = 16844303

/// Docs: <https://developer.android.com/reference/android/R.attr#candidatesTextStyleSpans>
pub const R_attr_candidatesTextStyleSpans : Int = 16843312

/// Docs: <https://developer.android.com/reference/android/R.attr#cantSaveState>
pub const R_attr_cantSaveState : Int = 16844142

/// Docs: <https://developer.android.com/reference/android/R.attr#capability>
pub const R_attr_capability : Int = 16844423

/// Docs: <https://developer.android.com/reference/android/R.attr#capitalize>
pub const R_attr_capitalize : Int = 16843113

/// Docs: <https://developer.android.com/reference/android/R.attr#category>
pub const R_attr_category : Int = 16843752

/// Docs: <https://developer.android.com/reference/android/R.attr#centerBright>
pub const R_attr_centerBright : Int = 16842956

/// Docs: <https://developer.android.com/reference/android/R.attr#centerColor>
pub const R_attr_centerColor : Int = 16843275

/// Docs: <https://developer.android.com/reference/android/R.attr#centerDark>
pub const R_attr_centerDark : Int = 16842952

/// Docs: <https://developer.android.com/reference/android/R.attr#centerMedium>
pub const R_attr_centerMedium : Int = 16842959

/// Docs: <https://developer.android.com/reference/android/R.attr#centerX>
pub const R_attr_centerX : Int = 16843170

/// Docs: <https://developer.android.com/reference/android/R.attr#centerY>
pub const R_attr_centerY : Int = 16843171

/// Docs: <https://developer.android.com/reference/android/R.attr#certDigest>
pub const R_attr_certDigest : Int = 16844104

/// Docs: <https://developer.android.com/reference/android/R.attr#checkBoxPreferenceStyle>
pub const R_attr_checkBoxPreferenceStyle : Int = 16842895

/// Docs: <https://developer.android.com/reference/android/R.attr#checkMark>
pub const R_attr_checkMark : Int = 16843016

/// Docs: <https://developer.android.com/reference/android/R.attr#checkMarkTint>
pub const R_attr_checkMarkTint : Int = 16843943

/// Docs: <https://developer.android.com/reference/android/R.attr#checkMarkTintMode>
pub const R_attr_checkMarkTintMode : Int = 16843944

/// Docs: <https://developer.android.com/reference/android/R.attr#checkable>
pub const R_attr_checkable : Int = 16843237

/// Docs: <https://developer.android.com/reference/android/R.attr#checkableBehavior>
pub const R_attr_checkableBehavior : Int = 16843232

/// Docs: <https://developer.android.com/reference/android/R.attr#checkboxStyle>
pub const R_attr_checkboxStyle : Int = 16842860

/// Docs: <https://developer.android.com/reference/android/R.attr#checked>
pub const R_attr_checked : Int = 16843014

/// Docs: <https://developer.android.com/reference/android/R.attr#checkedButton>
pub const R_attr_checkedButton : Int = 16843080

/// Docs: <https://developer.android.com/reference/android/R.attr#checkedTextViewStyle>
pub const R_attr_checkedTextViewStyle : Int = 16843720

/// Docs: <https://developer.android.com/reference/android/R.attr#childDivider>
pub const R_attr_childDivider : Int = 16843025

/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicator>
pub const R_attr_childIndicator : Int = 16843020

/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicatorEnd>
pub const R_attr_childIndicatorEnd : Int = 16843732

/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicatorLeft>
pub const R_attr_childIndicatorLeft : Int = 16843023

/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicatorRight>
pub const R_attr_childIndicatorRight : Int = 16843024

/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicatorStart>
pub const R_attr_childIndicatorStart : Int = 16843731

/// Docs: <https://developer.android.com/reference/android/R.attr#choiceMode>
pub const R_attr_choiceMode : Int = 16843051

/// Docs: <https://developer.android.com/reference/android/R.attr#classLoader>
pub const R_attr_classLoader : Int = 16844139

/// Docs: <https://developer.android.com/reference/android/R.attr#clearTaskOnLaunch>
pub const R_attr_clearTaskOnLaunch : Int = 16842773

/// Docs: <https://developer.android.com/reference/android/R.attr#clickable>
pub const R_attr_clickable : Int = 16842981

/// Docs: <https://developer.android.com/reference/android/R.attr#clipChildren>
pub const R_attr_clipChildren : Int = 16842986

/// Docs: <https://developer.android.com/reference/android/R.attr#clipOrientation>
pub const R_attr_clipOrientation : Int = 16843274

/// Docs: <https://developer.android.com/reference/android/R.attr#clipToOutline>
pub const R_attr_clipToOutline : Int = 16844328

/// Docs: <https://developer.android.com/reference/android/R.attr#clipToPadding>
pub const R_attr_clipToPadding : Int = 16842987

/// Docs: <https://developer.android.com/reference/android/R.attr#closeIcon>
pub const R_attr_closeIcon : Int = 16843905

/// Docs: <https://developer.android.com/reference/android/R.attr#codes>
pub const R_attr_codes : Int = 16843330

/// Docs: <https://developer.android.com/reference/android/R.attr#collapseColumns>
pub const R_attr_collapseColumns : Int = 16843083

/// Docs: <https://developer.android.com/reference/android/R.attr#collapseContentDescription>
pub const R_attr_collapseContentDescription : Int = 16843984

/// Docs: <https://developer.android.com/reference/android/R.attr#collapseIcon>
pub const R_attr_collapseIcon : Int = 16844031

/// Docs: <https://developer.android.com/reference/android/R.attr#color>
pub const R_attr_color : Int = 16843173

/// Docs: <https://developer.android.com/reference/android/R.attr#colorAccent>
pub const R_attr_colorAccent : Int = 16843829

/// Docs: <https://developer.android.com/reference/android/R.attr#colorActivatedHighlight>
pub const R_attr_colorActivatedHighlight : Int = 16843664

/// Docs: <https://developer.android.com/reference/android/R.attr#colorBackground>
pub const R_attr_colorBackground : Int = 16842801

/// Docs: <https://developer.android.com/reference/android/R.attr#colorBackgroundCacheHint>
pub const R_attr_colorBackgroundCacheHint : Int = 16843435

/// Docs: <https://developer.android.com/reference/android/R.attr#colorBackgroundFloating>
pub const R_attr_colorBackgroundFloating : Int = 16844002

/// Docs: <https://developer.android.com/reference/android/R.attr#colorButtonNormal>
pub const R_attr_colorButtonNormal : Int = 16843819

/// Docs: <https://developer.android.com/reference/android/R.attr#colorControlActivated>
pub const R_attr_colorControlActivated : Int = 16843818

/// Docs: <https://developer.android.com/reference/android/R.attr#colorControlHighlight>
pub const R_attr_colorControlHighlight : Int = 16843820

/// Docs: <https://developer.android.com/reference/android/R.attr#colorControlNormal>
pub const R_attr_colorControlNormal : Int = 16843817

/// Docs: <https://developer.android.com/reference/android/R.attr#colorEdgeEffect>
pub const R_attr_colorEdgeEffect : Int = 16843982

/// Docs: <https://developer.android.com/reference/android/R.attr#colorError>
pub const R_attr_colorError : Int = 16844099

/// Docs: <https://developer.android.com/reference/android/R.attr#colorFocusedHighlight>
pub const R_attr_colorFocusedHighlight : Int = 16843663

/// Docs: <https://developer.android.com/reference/android/R.attr#colorForeground>
pub const R_attr_colorForeground : Int = 16842800

/// Docs: <https://developer.android.com/reference/android/R.attr#colorForegroundInverse>
pub const R_attr_colorForegroundInverse : Int = 16843270

/// Docs: <https://developer.android.com/reference/android/R.attr#colorLongPressedHighlight>
pub const R_attr_colorLongPressedHighlight : Int = 16843662

/// Docs: <https://developer.android.com/reference/android/R.attr#colorMode>
pub const R_attr_colorMode : Int = 16844106

/// Docs: <https://developer.android.com/reference/android/R.attr#colorMultiSelectHighlight>
pub const R_attr_colorMultiSelectHighlight : Int = 16843665

/// Docs: <https://developer.android.com/reference/android/R.attr#colorPressedHighlight>
pub const R_attr_colorPressedHighlight : Int = 16843661

/// Docs: <https://developer.android.com/reference/android/R.attr#colorPrimary>
pub const R_attr_colorPrimary : Int = 16843827

/// Docs: <https://developer.android.com/reference/android/R.attr#colorPrimaryDark>
pub const R_attr_colorPrimaryDark : Int = 16843828

/// Docs: <https://developer.android.com/reference/android/R.attr#colorSecondary>
pub const R_attr_colorSecondary : Int = 16844080

/// Docs: <https://developer.android.com/reference/android/R.attr#columnCount>
pub const R_attr_columnCount : Int = 16843639

/// Docs: <https://developer.android.com/reference/android/R.attr#columnDelay>
pub const R_attr_columnDelay : Int = 16843215

/// Docs: <https://developer.android.com/reference/android/R.attr#columnOrderPreserved>
pub const R_attr_columnOrderPreserved : Int = 16843640

/// Docs: <https://developer.android.com/reference/android/R.attr#columnWidth>
pub const R_attr_columnWidth : Int = 16843031

/// Docs: <https://developer.android.com/reference/android/R.attr#commitIcon>
pub const R_attr_commitIcon : Int = 16843909

/// Docs: <https://developer.android.com/reference/android/R.attr#compatibleWidthLimitDp>
pub const R_attr_compatibleWidthLimitDp : Int = 16843621

/// Docs: <https://developer.android.com/reference/android/R.attr#completionHint>
pub const R_attr_completionHint : Int = 16843122

/// Docs: <https://developer.android.com/reference/android/R.attr#completionHintView>
pub const R_attr_completionHintView : Int = 16843123

/// Docs: <https://developer.android.com/reference/android/R.attr#completionThreshold>
pub const R_attr_completionThreshold : Int = 16843124

/// Docs: <https://developer.android.com/reference/android/R.attr#configChanges>
pub const R_attr_configChanges : Int = 16842783

/// Docs: <https://developer.android.com/reference/android/R.attr#configure>
pub const R_attr_configure : Int = 16843357

/// Docs: <https://developer.android.com/reference/android/R.attr#constantSize>
pub const R_attr_constantSize : Int = 16843158

/// Docs: <https://developer.android.com/reference/android/R.attr#content>
pub const R_attr_content : Int = 16843355

/// Docs: <https://developer.android.com/reference/android/R.attr#contentAgeHint>
pub const R_attr_contentAgeHint : Int = 16843961

/// Docs: <https://developer.android.com/reference/android/R.attr#contentAuthority>
pub const R_attr_contentAuthority : Int = 16843408

/// Docs: <https://developer.android.com/reference/android/R.attr#contentDescription>
pub const R_attr_contentDescription : Int = 16843379

/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetEnd>
pub const R_attr_contentInsetEnd : Int = 16843860

/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetEndWithActions>
pub const R_attr_contentInsetEndWithActions : Int = 16844067

/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetLeft>
pub const R_attr_contentInsetLeft : Int = 16843861

/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetRight>
pub const R_attr_contentInsetRight : Int = 16843862

/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetStart>
pub const R_attr_contentInsetStart : Int = 16843859

/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetStartWithNavigation>
pub const R_attr_contentInsetStartWithNavigation : Int = 16844066

/// Docs: <https://developer.android.com/reference/android/R.attr#contentSensitivity>
pub const R_attr_contentSensitivity : Int = 16844446

/// Docs: <https://developer.android.com/reference/android/R.attr#contextClickable>
pub const R_attr_contextClickable : Int = 16844007

/// Docs: <https://developer.android.com/reference/android/R.attr#contextDescription>
pub const R_attr_contextDescription : Int = 16844078

/// Docs: <https://developer.android.com/reference/android/R.attr#contextPopupMenuStyle>
pub const R_attr_contextPopupMenuStyle : Int = 16844033

/// Docs: <https://developer.android.com/reference/android/R.attr#contextUri>
pub const R_attr_contextUri : Int = 16844077

/// Docs: <https://developer.android.com/reference/android/R.attr#controlX1>
pub const R_attr_controlX1 : Int = 16843772

/// Docs: <https://developer.android.com/reference/android/R.attr#controlX2>
pub const R_attr_controlX2 : Int = 16843774

/// Docs: <https://developer.android.com/reference/android/R.attr#controlY1>
pub const R_attr_controlY1 : Int = 16843773

/// Docs: <https://developer.android.com/reference/android/R.attr#controlY2>
pub const R_attr_controlY2 : Int = 16843775

/// Docs: <https://developer.android.com/reference/android/R.attr#countDown>
pub const R_attr_countDown : Int = 16844059

/// Docs: <https://developer.android.com/reference/android/R.attr#country>
pub const R_attr_country : Int = 16843962

/// Docs: <https://developer.android.com/reference/android/R.attr#cropToPadding>
pub const R_attr_cropToPadding : Int = 16843043

/// Docs: <https://developer.android.com/reference/android/R.attr#crossProfile>
pub const R_attr_crossProfile : Int = 16844302

/// Docs: <https://developer.android.com/reference/android/R.attr#cursorVisible>
pub const R_attr_cursorVisible : Int = 16843090

/// Docs: <https://developer.android.com/reference/android/R.attr#customNavigationLayout>
pub const R_attr_customNavigationLayout : Int = 16843474

/// Docs: <https://developer.android.com/reference/android/R.attr#customTokens>
pub const R_attr_customTokens : Int = 16843579

/// Docs: <https://developer.android.com/reference/android/R.attr#cycles>
pub const R_attr_cycles : Int = 16843220

/// Docs: <https://developer.android.com/reference/android/R.attr#dashGap>
pub const R_attr_dashGap : Int = 16843175

/// Docs: <https://developer.android.com/reference/android/R.attr#dashWidth>
pub const R_attr_dashWidth : Int = 16843174

/// Docs: <https://developer.android.com/reference/android/R.attr#data>
pub const R_attr_data : Int = 16842798

/// Docs: <https://developer.android.com/reference/android/R.attr#dataExtractionRules>
pub const R_attr_dataExtractionRules : Int = 16844350

/// Docs: <https://developer.android.com/reference/android/R.attr#datePickerDialogTheme>
pub const R_attr_datePickerDialogTheme : Int = 16843948

/// Docs: <https://developer.android.com/reference/android/R.attr#datePickerMode>
pub const R_attr_datePickerMode : Int = 16843955

/// Docs: <https://developer.android.com/reference/android/R.attr#datePickerStyle>
pub const R_attr_datePickerStyle : Int = 16843612

/// Docs: <https://developer.android.com/reference/android/R.attr#dateTextAppearance>
pub const R_attr_dateTextAppearance : Int = 16843593

/// Docs: <https://developer.android.com/reference/android/R.attr#dayOfWeekBackground>
pub const R_attr_dayOfWeekBackground : Int = 16843924

/// Docs: <https://developer.android.com/reference/android/R.attr#dayOfWeekTextAppearance>
pub const R_attr_dayOfWeekTextAppearance : Int = 16843925

/// Docs: <https://developer.android.com/reference/android/R.attr#debuggable>
pub const R_attr_debuggable : Int = 16842767

/// Docs: <https://developer.android.com/reference/android/R.attr#defaultFocusHighlightEnabled>
pub const R_attr_defaultFocusHighlightEnabled : Int = 16844130

/// Docs: <https://developer.android.com/reference/android/R.attr#defaultHeight>
pub const R_attr_defaultHeight : Int = 16844021

/// Docs: <https://developer.android.com/reference/android/R.attr#defaultLocale>
pub const R_attr_defaultLocale : Int = 16844424

/// Docs: <https://developer.android.com/reference/android/R.attr#defaultToDeviceProtectedStorage>
pub const R_attr_defaultToDeviceProtectedStorage : Int = 16844036

/// Docs: <https://developer.android.com/reference/android/R.attr#defaultValue>
pub const R_attr_defaultValue : Int = 16843245

/// Docs: <https://developer.android.com/reference/android/R.attr#defaultWidth>
pub const R_attr_defaultWidth : Int = 16844020

/// Docs: <https://developer.android.com/reference/android/R.attr#delay>
pub const R_attr_delay : Int = 16843212

/// Docs: <https://developer.android.com/reference/android/R.attr#dependency>
pub const R_attr_dependency : Int = 16843244

/// Docs: <https://developer.android.com/reference/android/R.attr#descendantFocusability>
pub const R_attr_descendantFocusability : Int = 16842993

/// Docs: <https://developer.android.com/reference/android/R.attr#description>
pub const R_attr_description : Int = 16842784

/// Docs: <https://developer.android.com/reference/android/R.attr#detachWallpaper>
pub const R_attr_detachWallpaper : Int = 16843430

/// Docs: <https://developer.android.com/reference/android/R.attr#detailColumn>
pub const R_attr_detailColumn : Int = 16843427

/// Docs: <https://developer.android.com/reference/android/R.attr#detailSocialSummary>
pub const R_attr_detailSocialSummary : Int = 16843428

/// Docs: <https://developer.android.com/reference/android/R.attr#detailsElementBackground>
pub const R_attr_detailsElementBackground : Int = 16843598

/// Docs: <https://developer.android.com/reference/android/R.attr#dial>
pub const R_attr_dial : Int = 16843010

/// Docs: <https://developer.android.com/reference/android/R.attr#dialTint>
pub const R_attr_dialTint : Int = 16844342

/// Docs: <https://developer.android.com/reference/android/R.attr#dialTintMode>
pub const R_attr_dialTintMode : Int = 16844343

/// Docs: <https://developer.android.com/reference/android/R.attr#dialogCornerRadius>
pub const R_attr_dialogCornerRadius : Int = 16844145

/// Docs: <https://developer.android.com/reference/android/R.attr#dialogIcon>
pub const R_attr_dialogIcon : Int = 16843252

/// Docs: <https://developer.android.com/reference/android/R.attr#dialogLayout>
pub const R_attr_dialogLayout : Int = 16843255

/// Docs: <https://developer.android.com/reference/android/R.attr#dialogMessage>
pub const R_attr_dialogMessage : Int = 16843251

/// Docs: <https://developer.android.com/reference/android/R.attr#dialogPreferenceStyle>
pub const R_attr_dialogPreferenceStyle : Int = 16842897

/// Docs: <https://developer.android.com/reference/android/R.attr#dialogPreferredPadding>
pub const R_attr_dialogPreferredPadding : Int = 16843987

/// Docs: <https://developer.android.com/reference/android/R.attr#dialogTheme>
pub const R_attr_dialogTheme : Int = 16843528

/// Docs: <https://developer.android.com/reference/android/R.attr#dialogTitle>
pub const R_attr_dialogTitle : Int = 16843250

/// Docs: <https://developer.android.com/reference/android/R.attr#digits>
pub const R_attr_digits : Int = 16843110

/// Docs: <https://developer.android.com/reference/android/R.attr#directBootAware>
pub const R_attr_directBootAware : Int = 16844037

/// Docs: <https://developer.android.com/reference/android/R.attr#direction>
pub const R_attr_direction : Int = 16843217

/// Docs: <https://developer.android.com/reference/android/R.attr#directionDescriptions>
pub const R_attr_directionDescriptions : Int = 16843681

/// Docs: <https://developer.android.com/reference/android/R.attr#directionPriority>
pub const R_attr_directionPriority : Int = 16843218

/// Docs: <https://developer.android.com/reference/android/R.attr#disableDependentsState>
pub const R_attr_disableDependentsState : Int = 16843249

/// Docs: <https://developer.android.com/reference/android/R.attr#disabledAlpha>
pub const R_attr_disabledAlpha : Int = 16842803

/// Docs: <https://developer.android.com/reference/android/R.attr#displayOptions>
pub const R_attr_displayOptions : Int = 16843472

/// Docs: <https://developer.android.com/reference/android/R.attr#dither>
pub const R_attr_dither : Int = 16843036

/// Docs: <https://developer.android.com/reference/android/R.attr#divider>
pub const R_attr_divider : Int = 16843049

/// Docs: <https://developer.android.com/reference/android/R.attr#dividerHeight>
pub const R_attr_dividerHeight : Int = 16843050

/// Docs: <https://developer.android.com/reference/android/R.attr#dividerHorizontal>
pub const R_attr_dividerHorizontal : Int = 16843564

/// Docs: <https://developer.android.com/reference/android/R.attr#dividerPadding>
pub const R_attr_dividerPadding : Int = 16843562

/// Docs: <https://developer.android.com/reference/android/R.attr#dividerVertical>
pub const R_attr_dividerVertical : Int = 16843530

/// Docs: <https://developer.android.com/reference/android/R.attr#documentLaunchMode>
pub const R_attr_documentLaunchMode : Int = 16843845

/// Docs: <https://developer.android.com/reference/android/R.attr#drawSelectorOnTop>
pub const R_attr_drawSelectorOnTop : Int = 16843004

/// Docs: <https://developer.android.com/reference/android/R.attr#drawable>
pub const R_attr_drawable : Int = 16843161

/// Docs: <https://developer.android.com/reference/android/R.attr#drawableBottom>
pub const R_attr_drawableBottom : Int = 16843118

/// Docs: <https://developer.android.com/reference/android/R.attr#drawableEnd>
pub const R_attr_drawableEnd : Int = 16843667

/// Docs: <https://developer.android.com/reference/android/R.attr#drawableLeft>
pub const R_attr_drawableLeft : Int = 16843119

/// Docs: <https://developer.android.com/reference/android/R.attr#drawablePadding>
pub const R_attr_drawablePadding : Int = 16843121

/// Docs: <https://developer.android.com/reference/android/R.attr#drawableRight>
pub const R_attr_drawableRight : Int = 16843120

/// Docs: <https://developer.android.com/reference/android/R.attr#drawableStart>
pub const R_attr_drawableStart : Int = 16843666

/// Docs: <https://developer.android.com/reference/android/R.attr#drawableTint>
pub const R_attr_drawableTint : Int = 16843990

/// Docs: <https://developer.android.com/reference/android/R.attr#drawableTintMode>
pub const R_attr_drawableTintMode : Int = 16843991

/// Docs: <https://developer.android.com/reference/android/R.attr#drawableTop>
pub const R_attr_drawableTop : Int = 16843117

/// Docs: <https://developer.android.com/reference/android/R.attr#drawingCacheQuality>
pub const R_attr_drawingCacheQuality : Int = 16842984

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownAnchor>
pub const R_attr_dropDownAnchor : Int = 16843363

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownHeight>
pub const R_attr_dropDownHeight : Int = 16843395

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownHintAppearance>
pub const R_attr_dropDownHintAppearance : Int = 16842888

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownHorizontalOffset>
pub const R_attr_dropDownHorizontalOffset : Int = 16843436

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownItemStyle>
pub const R_attr_dropDownItemStyle : Int = 16842886

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownListViewStyle>
pub const R_attr_dropDownListViewStyle : Int = 16842861

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownSelector>
pub const R_attr_dropDownSelector : Int = 16843125

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownSpinnerStyle>
pub const R_attr_dropDownSpinnerStyle : Int = 16843478

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownVerticalOffset>
pub const R_attr_dropDownVerticalOffset : Int = 16843437

/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownWidth>
pub const R_attr_dropDownWidth : Int = 16843362

/// Docs: <https://developer.android.com/reference/android/R.attr#duplicateParentState>
pub const R_attr_duplicateParentState : Int = 16842985

/// Docs: <https://developer.android.com/reference/android/R.attr#duration>
pub const R_attr_duration : Int = 16843160

/// Docs: <https://developer.android.com/reference/android/R.attr#editTextBackground>
pub const R_attr_editTextBackground : Int = 16843602

/// Docs: <https://developer.android.com/reference/android/R.attr#editTextColor>
pub const R_attr_editTextColor : Int = 16843601

/// Docs: <https://developer.android.com/reference/android/R.attr#editTextPreferenceStyle>
pub const R_attr_editTextPreferenceStyle : Int = 16842898

/// Docs: <https://developer.android.com/reference/android/R.attr#editTextStyle>
pub const R_attr_editTextStyle : Int = 16842862

/// Docs: <https://developer.android.com/reference/android/R.attr#editable>
pub const R_attr_editable : Int = 16843115

/// Docs: <https://developer.android.com/reference/android/R.attr#editorExtras>
pub const R_attr_editorExtras : Int = 16843300

/// Docs: <https://developer.android.com/reference/android/R.attr#effectColor>
pub const R_attr_effectColor : Int = 16844361

/// Docs: <https://developer.android.com/reference/android/R.attr#elegantTextHeight>
pub const R_attr_elegantTextHeight : Int = 16843869

/// Docs: <https://developer.android.com/reference/android/R.attr#elevation>
pub const R_attr_elevation : Int = 16843840

/// Docs: <https://developer.android.com/reference/android/R.attr#ellipsize>
pub const R_attr_ellipsize : Int = 16842923

/// Docs: <https://developer.android.com/reference/android/R.attr#ems>
pub const R_attr_ems : Int = 16843096

/// Docs: <https://developer.android.com/reference/android/R.attr#enableOnBackInvokedCallback>
pub const R_attr_enableOnBackInvokedCallback : Int = 16844396

/// Docs: <https://developer.android.com/reference/android/R.attr#enableTextStylingShortcuts>
pub const R_attr_enableTextStylingShortcuts : Int = 16844408

/// Docs: <https://developer.android.com/reference/android/R.attr#enableVrMode>
pub const R_attr_enableVrMode : Int = 16844069

/// Docs: <https://developer.android.com/reference/android/R.attr#enabled>
pub const R_attr_enabled : Int = 16842766

/// Docs: <https://developer.android.com/reference/android/R.attr#end>
pub const R_attr_end : Int = 16843996

/// Docs: <https://developer.android.com/reference/android/R.attr#endColor>
pub const R_attr_endColor : Int = 16843166

/// Docs: <https://developer.android.com/reference/android/R.attr#endX>
pub const R_attr_endX : Int = 16844050

/// Docs: <https://developer.android.com/reference/android/R.attr#endY>
pub const R_attr_endY : Int = 16844051

/// Docs: <https://developer.android.com/reference/android/R.attr#endYear>
pub const R_attr_endYear : Int = 16843133

/// Docs: <https://developer.android.com/reference/android/R.attr#enforceNavigationBarContrast>
pub const R_attr_enforceNavigationBarContrast : Int = 16844293

/// Docs: <https://developer.android.com/reference/android/R.attr#enforceStatusBarContrast>
pub const R_attr_enforceStatusBarContrast : Int = 16844292

/// Docs: <https://developer.android.com/reference/android/R.attr#enterFadeDuration>
pub const R_attr_enterFadeDuration : Int = 16843532

/// Docs: <https://developer.android.com/reference/android/R.attr#entries>
pub const R_attr_entries : Int = 16842930

/// Docs: <https://developer.android.com/reference/android/R.attr#entryValues>
pub const R_attr_entryValues : Int = 16843256

/// Docs: <https://developer.android.com/reference/android/R.attr#eventsInterceptionEnabled>
pub const R_attr_eventsInterceptionEnabled : Int = 16843389

/// Docs: <https://developer.android.com/reference/android/R.attr#excludeClass>
pub const R_attr_excludeClass : Int = 16843842

/// Docs: <https://developer.android.com/reference/android/R.attr#excludeFromRecents>
pub const R_attr_excludeFromRecents : Int = 16842775

/// Docs: <https://developer.android.com/reference/android/R.attr#excludeId>
pub const R_attr_excludeId : Int = 16843841

/// Docs: <https://developer.android.com/reference/android/R.attr#excludeName>
pub const R_attr_excludeName : Int = 16843854

/// Docs: <https://developer.android.com/reference/android/R.attr#exitFadeDuration>
pub const R_attr_exitFadeDuration : Int = 16843533

/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredChildIndicatorLeft>
pub const R_attr_expandableListPreferredChildIndicatorLeft : Int = 16842834

/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredChildIndicatorRight>
pub const R_attr_expandableListPreferredChildIndicatorRight : Int = 16842835

/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredChildPaddingLeft>
pub const R_attr_expandableListPreferredChildPaddingLeft : Int = 16842831

/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredItemIndicatorLeft>
pub const R_attr_expandableListPreferredItemIndicatorLeft : Int = 16842832

/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredItemIndicatorRight>
pub const R_attr_expandableListPreferredItemIndicatorRight : Int = 16842833

/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredItemPaddingLeft>
pub const R_attr_expandableListPreferredItemPaddingLeft : Int = 16842830

/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListViewStyle>
pub const R_attr_expandableListViewStyle : Int = 16842863

/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListViewWhiteStyle>
pub const R_attr_expandableListViewWhiteStyle : Int = 16843446

/// Docs: <https://developer.android.com/reference/android/R.attr#exported>
pub const R_attr_exported : Int = 16842768

/// Docs: <https://developer.android.com/reference/android/R.attr#externalService>
pub const R_attr_externalService : Int = 16844046

/// Docs: <https://developer.android.com/reference/android/R.attr#extraTension>
pub const R_attr_extraTension : Int = 16843371

/// Docs: <https://developer.android.com/reference/android/R.attr#extractNativeLibs>
pub const R_attr_extractNativeLibs : Int = 16844010

/// Docs: <https://developer.android.com/reference/android/R.attr#factor>
pub const R_attr_factor : Int = 16843219

/// Docs: <https://developer.android.com/reference/android/R.attr#fadeDuration>
pub const R_attr_fadeDuration : Int = 16843384

/// Docs: <https://developer.android.com/reference/android/R.attr#fadeEnabled>
pub const R_attr_fadeEnabled : Int = 16843390

/// Docs: <https://developer.android.com/reference/android/R.attr#fadeOffset>
pub const R_attr_fadeOffset : Int = 16843383

/// Docs: <https://developer.android.com/reference/android/R.attr#fadeScrollbars>
pub const R_attr_fadeScrollbars : Int = 16843434

/// Docs: <https://developer.android.com/reference/android/R.attr#fadingEdge>
pub const R_attr_fadingEdge : Int = 16842975

/// Docs: <https://developer.android.com/reference/android/R.attr#fadingEdgeLength>
pub const R_attr_fadingEdgeLength : Int = 16842976

/// Docs: <https://developer.android.com/reference/android/R.attr#fadingMode>
pub const R_attr_fadingMode : Int = 16843745

/// Docs: <https://developer.android.com/reference/android/R.attr#fallbackLineSpacing>
pub const R_attr_fallbackLineSpacing : Int = 16844155

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollAlwaysVisible>
pub const R_attr_fastScrollAlwaysVisible : Int = 16843573

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollEnabled>
pub const R_attr_fastScrollEnabled : Int = 16843302

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollOverlayPosition>
pub const R_attr_fastScrollOverlayPosition : Int = 16843578

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollPreviewBackgroundLeft>
pub const R_attr_fastScrollPreviewBackgroundLeft : Int = 16843575

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollPreviewBackgroundRight>
pub const R_attr_fastScrollPreviewBackgroundRight : Int = 16843576

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollStyle>
pub const R_attr_fastScrollStyle : Int = 16843767

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollTextColor>
pub const R_attr_fastScrollTextColor : Int = 16843609

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollThumbDrawable>
pub const R_attr_fastScrollThumbDrawable : Int = 16843574

/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollTrackDrawable>
pub const R_attr_fastScrollTrackDrawable : Int = 16843577

/// Docs: <https://developer.android.com/reference/android/R.attr#fillAfter>
pub const R_attr_fillAfter : Int = 16843197

/// Docs: <https://developer.android.com/reference/android/R.attr#fillAlpha>
pub const R_attr_fillAlpha : Int = 16843980

/// Docs: <https://developer.android.com/reference/android/R.attr#fillBefore>
pub const R_attr_fillBefore : Int = 16843196

/// Docs: <https://developer.android.com/reference/android/R.attr#fillColor>
pub const R_attr_fillColor : Int = 16843780

/// Docs: <https://developer.android.com/reference/android/R.attr#fillEnabled>
pub const R_attr_fillEnabled : Int = 16843343

/// Docs: <https://developer.android.com/reference/android/R.attr#fillType>
pub const R_attr_fillType : Int = 16844062

/// Docs: <https://developer.android.com/reference/android/R.attr#fillViewport>
pub const R_attr_fillViewport : Int = 16843130

/// Docs: <https://developer.android.com/reference/android/R.attr#filter>
pub const R_attr_filter : Int = 16843035

/// Docs: <https://developer.android.com/reference/android/R.attr#filterTouchesWhenObscured>
pub const R_attr_filterTouchesWhenObscured : Int = 16843460

/// Docs: <https://developer.android.com/reference/android/R.attr#fingerprintAuthDrawable>
pub const R_attr_fingerprintAuthDrawable : Int = 16844008

/// Docs: <https://developer.android.com/reference/android/R.attr#finishOnCloseSystemDialogs>
pub const R_attr_finishOnCloseSystemDialogs : Int = 16843431

/// Docs: <https://developer.android.com/reference/android/R.attr#finishOnTaskLaunch>
pub const R_attr_finishOnTaskLaunch : Int = 16842772

/// Docs: <https://developer.android.com/reference/android/R.attr#firstBaselineToTopHeight>
pub const R_attr_firstBaselineToTopHeight : Int = 16844157

/// Docs: <https://developer.android.com/reference/android/R.attr#firstDayOfWeek>
pub const R_attr_firstDayOfWeek : Int = 16843581

/// Docs: <https://developer.android.com/reference/android/R.attr#fitsSystemWindows>
pub const R_attr_fitsSystemWindows : Int = 16842973

/// Docs: <https://developer.android.com/reference/android/R.attr#flipInterval>
pub const R_attr_flipInterval : Int = 16843129

/// Docs: <https://developer.android.com/reference/android/R.attr#focusable>
pub const R_attr_focusable : Int = 16842970

/// Docs: <https://developer.android.com/reference/android/R.attr#focusableInTouchMode>
pub const R_attr_focusableInTouchMode : Int = 16842971

/// Docs: <https://developer.android.com/reference/android/R.attr#focusedByDefault>
pub const R_attr_focusedByDefault : Int = 16844100

/// Docs: <https://developer.android.com/reference/android/R.attr#focusedMonthDateColor>
pub const R_attr_focusedMonthDateColor : Int = 16843587

/// Docs: <https://developer.android.com/reference/android/R.attr#focusedSearchResultHighlightColor>
pub const R_attr_focusedSearchResultHighlightColor : Int = 16844419

/// Docs: <https://developer.android.com/reference/android/R.attr#font>
pub const R_attr_font : Int = 16844082

/// Docs: <https://developer.android.com/reference/android/R.attr#fontFamily>
pub const R_attr_fontFamily : Int = 16843692

/// Docs: <https://developer.android.com/reference/android/R.attr#fontFeatureSettings>
pub const R_attr_fontFeatureSettings : Int = 16843959

/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderAuthority>
pub const R_attr_fontProviderAuthority : Int = 16844112

/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderCerts>
pub const R_attr_fontProviderCerts : Int = 16844125

/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderPackage>
pub const R_attr_fontProviderPackage : Int = 16844119

/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderQuery>
pub const R_attr_fontProviderQuery : Int = 16844113

/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderSystemFontFamily>
pub const R_attr_fontProviderSystemFontFamily : Int = 16844322

/// Docs: <https://developer.android.com/reference/android/R.attr#fontStyle>
pub const R_attr_fontStyle : Int = 16844095

/// Docs: <https://developer.android.com/reference/android/R.attr#fontVariationSettings>
pub const R_attr_fontVariationSettings : Int = 16844144

/// Docs: <https://developer.android.com/reference/android/R.attr#fontWeight>
pub const R_attr_fontWeight : Int = 16844083

/// Docs: <https://developer.android.com/reference/android/R.attr#footerDividersEnabled>
pub const R_attr_footerDividersEnabled : Int = 16843311

/// Docs: <https://developer.android.com/reference/android/R.attr#forceDarkAllowed>
pub const R_attr_forceDarkAllowed : Int = 16844172

/// Docs: <https://developer.android.com/reference/android/R.attr#forceHasOverlappingRendering>
pub const R_attr_forceHasOverlappingRendering : Int = 16844065

/// Docs: <https://developer.android.com/reference/android/R.attr#forceQueryable>
pub const R_attr_forceQueryable : Int = 16844296

/// Docs: <https://developer.android.com/reference/android/R.attr#forceUriPermissions>
pub const R_attr_forceUriPermissions : Int = 16844191

/// Docs: <https://developer.android.com/reference/android/R.attr#foreground>
pub const R_attr_foreground : Int = 16843017

/// Docs: <https://developer.android.com/reference/android/R.attr#foregroundGravity>
pub const R_attr_foregroundGravity : Int = 16843264

/// Docs: <https://developer.android.com/reference/android/R.attr#foregroundServiceType>
pub const R_attr_foregroundServiceType : Int = 16844185

/// Docs: <https://developer.android.com/reference/android/R.attr#foregroundTint>
pub const R_attr_foregroundTint : Int = 16843885

/// Docs: <https://developer.android.com/reference/android/R.attr#foregroundTintMode>
pub const R_attr_foregroundTintMode : Int = 16843886

/// Docs: <https://developer.android.com/reference/android/R.attr#format>
pub const R_attr_format : Int = 16843013

/// Docs: <https://developer.android.com/reference/android/R.attr#format12Hour>
pub const R_attr_format12Hour : Int = 16843722

/// Docs: <https://developer.android.com/reference/android/R.attr#format24Hour>
pub const R_attr_format24Hour : Int = 16843723

/// Docs: <https://developer.android.com/reference/android/R.attr#fraction>
pub const R_attr_fraction : Int = 16843992

/// Docs: <https://developer.android.com/reference/android/R.attr#fragment>
pub const R_attr_fragment : Int = 16843491

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentAdvancedPattern>
pub const R_attr_fragmentAdvancedPattern : Int = 16844438

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentAllowEnterTransitionOverlap>
pub const R_attr_fragmentAllowEnterTransitionOverlap : Int = 16843976

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentAllowReturnTransitionOverlap>
pub const R_attr_fragmentAllowReturnTransitionOverlap : Int = 16843977

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentCloseEnterAnimation>
pub const R_attr_fragmentCloseEnterAnimation : Int = 16843495

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentCloseExitAnimation>
pub const R_attr_fragmentCloseExitAnimation : Int = 16843496

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentEnterTransition>
pub const R_attr_fragmentEnterTransition : Int = 16843971

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentExitTransition>
pub const R_attr_fragmentExitTransition : Int = 16843970

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentFadeEnterAnimation>
pub const R_attr_fragmentFadeEnterAnimation : Int = 16843497

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentFadeExitAnimation>
pub const R_attr_fragmentFadeExitAnimation : Int = 16843498

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentOpenEnterAnimation>
pub const R_attr_fragmentOpenEnterAnimation : Int = 16843493

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentOpenExitAnimation>
pub const R_attr_fragmentOpenExitAnimation : Int = 16843494

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentPattern>
pub const R_attr_fragmentPattern : Int = 16844437

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentPrefix>
pub const R_attr_fragmentPrefix : Int = 16844436

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentReenterTransition>
pub const R_attr_fragmentReenterTransition : Int = 16843975

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentReturnTransition>
pub const R_attr_fragmentReturnTransition : Int = 16843973

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentSharedElementEnterTransition>
pub const R_attr_fragmentSharedElementEnterTransition : Int = 16843972

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentSharedElementReturnTransition>
pub const R_attr_fragmentSharedElementReturnTransition : Int = 16843974

/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentSuffix>
pub const R_attr_fragmentSuffix : Int = 16844439

/// Docs: <https://developer.android.com/reference/android/R.attr#freezesText>
pub const R_attr_freezesText : Int = 16843116

/// Docs: <https://developer.android.com/reference/android/R.attr#fromAlpha>
pub const R_attr_fromAlpha : Int = 16843210

/// Docs: <https://developer.android.com/reference/android/R.attr#fromDegrees>
pub const R_attr_fromDegrees : Int = 16843187

/// Docs: <https://developer.android.com/reference/android/R.attr#fromExtendBottom>
pub const R_attr_fromExtendBottom : Int = 16844386

/// Docs: <https://developer.android.com/reference/android/R.attr#fromExtendLeft>
pub const R_attr_fromExtendLeft : Int = 16844383

/// Docs: <https://developer.android.com/reference/android/R.attr#fromExtendRight>
pub const R_attr_fromExtendRight : Int = 16844385

/// Docs: <https://developer.android.com/reference/android/R.attr#fromExtendTop>
pub const R_attr_fromExtendTop : Int = 16844384

/// Docs: <https://developer.android.com/reference/android/R.attr#fromId>
pub const R_attr_fromId : Int = 16843850

/// Docs: <https://developer.android.com/reference/android/R.attr#fromScene>
pub const R_attr_fromScene : Int = 16843741

/// Docs: <https://developer.android.com/reference/android/R.attr#fromXDelta>
pub const R_attr_fromXDelta : Int = 16843206

/// Docs: <https://developer.android.com/reference/android/R.attr#fromXScale>
pub const R_attr_fromXScale : Int = 16843202

/// Docs: <https://developer.android.com/reference/android/R.attr#fromYDelta>
pub const R_attr_fromYDelta : Int = 16843208

/// Docs: <https://developer.android.com/reference/android/R.attr#fromYScale>
pub const R_attr_fromYScale : Int = 16843204

/// Docs: <https://developer.android.com/reference/android/R.attr#fullBackupContent>
pub const R_attr_fullBackupContent : Int = 16844011

/// Docs: <https://developer.android.com/reference/android/R.attr#fullBackupOnly>
pub const R_attr_fullBackupOnly : Int = 16843891

/// Docs: <https://developer.android.com/reference/android/R.attr#fullBright>
pub const R_attr_fullBright : Int = 16842954

/// Docs: <https://developer.android.com/reference/android/R.attr#fullDark>
pub const R_attr_fullDark : Int = 16842950

/// Docs: <https://developer.android.com/reference/android/R.attr#functionalTest>
pub const R_attr_functionalTest : Int = 16842787

/// Docs: <https://developer.android.com/reference/android/R.attr#galleryItemBackground>
pub const R_attr_galleryItemBackground : Int = 16842828

/// Docs: <https://developer.android.com/reference/android/R.attr#galleryStyle>
pub const R_attr_galleryStyle : Int = 16842864

/// Docs: <https://developer.android.com/reference/android/R.attr#gestureColor>
pub const R_attr_gestureColor : Int = 16843381

/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeAngleThreshold>
pub const R_attr_gestureStrokeAngleThreshold : Int = 16843388

/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeLengthThreshold>
pub const R_attr_gestureStrokeLengthThreshold : Int = 16843386

/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeSquarenessThreshold>
pub const R_attr_gestureStrokeSquarenessThreshold : Int = 16843387

/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeType>
pub const R_attr_gestureStrokeType : Int = 16843385

/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeWidth>
pub const R_attr_gestureStrokeWidth : Int = 16843380

/// Docs: <https://developer.android.com/reference/android/R.attr#glEsVersion>
pub const R_attr_glEsVersion : Int = 16843393

/// Docs: <https://developer.android.com/reference/android/R.attr#goIcon>
pub const R_attr_goIcon : Int = 16843906

/// Docs: <https://developer.android.com/reference/android/R.attr#gradientRadius>
pub const R_attr_gradientRadius : Int = 16843172

/// Docs: <https://developer.android.com/reference/android/R.attr#grantUriPermissions>
pub const R_attr_grantUriPermissions : Int = 16842779

/// Docs: <https://developer.android.com/reference/android/R.attr#gravity>
pub const R_attr_gravity : Int = 16842927

/// Docs: <https://developer.android.com/reference/android/R.attr#gridViewStyle>
pub const R_attr_gridViewStyle : Int = 16842865

/// Docs: <https://developer.android.com/reference/android/R.attr#groupIndicator>
pub const R_attr_groupIndicator : Int = 16843019

/// Docs: <https://developer.android.com/reference/android/R.attr#gwpAsanMode>
pub const R_attr_gwpAsanMode : Int = 16844310

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_hour>
pub const R_attr_hand_hour : Int = 16843011

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_hourTint>
pub const R_attr_hand_hourTint : Int = 16844344

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_hourTintMode>
pub const R_attr_hand_hourTintMode : Int = 16844345

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_minute>
pub const R_attr_hand_minute : Int = 16843012

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_minuteTint>
pub const R_attr_hand_minuteTint : Int = 16844346

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_minuteTintMode>
pub const R_attr_hand_minuteTintMode : Int = 16844347

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_second>
pub const R_attr_hand_second : Int = 16844323

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_secondTint>
pub const R_attr_hand_secondTint : Int = 16844348

/// Docs: <https://developer.android.com/reference/android/R.attr#hand_secondTintMode>
pub const R_attr_hand_secondTintMode : Int = 16844349

/// Docs: <https://developer.android.com/reference/android/R.attr#handle>
pub const R_attr_handle : Int = 16843354

/// Docs: <https://developer.android.com/reference/android/R.attr#handleProfiling>
pub const R_attr_handleProfiling : Int = 16842786

/// Docs: <https://developer.android.com/reference/android/R.attr#handwritingBoundsOffsetBottom>
pub const R_attr_handwritingBoundsOffsetBottom : Int = 16844406

/// Docs: <https://developer.android.com/reference/android/R.attr#handwritingBoundsOffsetLeft>
pub const R_attr_handwritingBoundsOffsetLeft : Int = 16844403

/// Docs: <https://developer.android.com/reference/android/R.attr#handwritingBoundsOffsetRight>
pub const R_attr_handwritingBoundsOffsetRight : Int = 16844405

/// Docs: <https://developer.android.com/reference/android/R.attr#handwritingBoundsOffsetTop>
pub const R_attr_handwritingBoundsOffsetTop : Int = 16844404

/// Docs: <https://developer.android.com/reference/android/R.attr#hapticFeedbackEnabled>
pub const R_attr_hapticFeedbackEnabled : Int = 16843358

/// Docs: <https://developer.android.com/reference/android/R.attr#hardwareAccelerated>
pub const R_attr_hardwareAccelerated : Int = 16843475

/// Docs: <https://developer.android.com/reference/android/R.attr#hasCode>
pub const R_attr_hasCode : Int = 16842764

/// Docs: <https://developer.android.com/reference/android/R.attr#hasFragileUserData>
pub const R_attr_hasFragileUserData : Int = 16844186

/// Docs: <https://developer.android.com/reference/android/R.attr#headerAmPmTextAppearance>
pub const R_attr_headerAmPmTextAppearance : Int = 16843936

/// Docs: <https://developer.android.com/reference/android/R.attr#headerBackground>
pub const R_attr_headerBackground : Int = 16843055

/// Docs: <https://developer.android.com/reference/android/R.attr#headerDayOfMonthTextAppearance>
pub const R_attr_headerDayOfMonthTextAppearance : Int = 16843927

/// Docs: <https://developer.android.com/reference/android/R.attr#headerDividersEnabled>
pub const R_attr_headerDividersEnabled : Int = 16843310

/// Docs: <https://developer.android.com/reference/android/R.attr#headerMonthTextAppearance>
pub const R_attr_headerMonthTextAppearance : Int = 16843926

/// Docs: <https://developer.android.com/reference/android/R.attr#headerTimeTextAppearance>
pub const R_attr_headerTimeTextAppearance : Int = 16843935

/// Docs: <https://developer.android.com/reference/android/R.attr#headerYearTextAppearance>
pub const R_attr_headerYearTextAppearance : Int = 16843928

/// Docs: <https://developer.android.com/reference/android/R.attr#height>
pub const R_attr_height : Int = 16843093

/// Docs: <https://developer.android.com/reference/android/R.attr#hideOnContentScroll>
pub const R_attr_hideOnContentScroll : Int = 16843843

/// Docs: <https://developer.android.com/reference/android/R.attr#hint>
pub const R_attr_hint : Int = 16843088

/// Docs: <https://developer.android.com/reference/android/R.attr#homeAsUpIndicator>
pub const R_attr_homeAsUpIndicator : Int = 16843531

/// Docs: <https://developer.android.com/reference/android/R.attr#homeLayout>
pub const R_attr_homeLayout : Int = 16843549

/// Docs: <https://developer.android.com/reference/android/R.attr#horizontalDivider>
pub const R_attr_horizontalDivider : Int = 16843053

/// Docs: <https://developer.android.com/reference/android/R.attr#horizontalGap>
pub const R_attr_horizontalGap : Int = 16843327

/// Docs: <https://developer.android.com/reference/android/R.attr#horizontalScrollViewStyle>
pub const R_attr_horizontalScrollViewStyle : Int = 16843603

/// Docs: <https://developer.android.com/reference/android/R.attr#horizontalSpacing>
pub const R_attr_horizontalSpacing : Int = 16843028

/// Docs: <https://developer.android.com/reference/android/R.attr#host>
pub const R_attr_host : Int = 16842792

/// Docs: <https://developer.android.com/reference/android/R.attr#hotSpotX>
pub const R_attr_hotSpotX : Int = 16844055

/// Docs: <https://developer.android.com/reference/android/R.attr#hotSpotY>
pub const R_attr_hotSpotY : Int = 16844056

/// Docs: <https://developer.android.com/reference/android/R.attr#htmlDescription>
pub const R_attr_htmlDescription : Int = 16844299

/// Docs: <https://developer.android.com/reference/android/R.attr#hyphenationFrequency>
pub const R_attr_hyphenationFrequency : Int = 16843998

/// Docs: <https://developer.android.com/reference/android/R.attr#icon>
pub const R_attr_icon : Int = 16842754

/// Docs: <https://developer.android.com/reference/android/R.attr#iconPreview>
pub const R_attr_iconPreview : Int = 16843337

/// Docs: <https://developer.android.com/reference/android/R.attr#iconSpaceReserved>
pub const R_attr_iconSpaceReserved : Int = 16844129

/// Docs: <https://developer.android.com/reference/android/R.attr#iconTint>
pub const R_attr_iconTint : Int = 16844126

/// Docs: <https://developer.android.com/reference/android/R.attr#iconTintMode>
pub const R_attr_iconTintMode : Int = 16844127

/// Docs: <https://developer.android.com/reference/android/R.attr#iconifiedByDefault>
pub const R_attr_iconifiedByDefault : Int = 16843514

/// Docs: <https://developer.android.com/reference/android/R.attr#id>
pub const R_attr_id : Int = 16842960

/// Docs: <https://developer.android.com/reference/android/R.attr#identifier>
pub const R_attr_identifier : Int = 16844294

/// Docs: <https://developer.android.com/reference/android/R.attr#ignoreGravity>
pub const R_attr_ignoreGravity : Int = 16843263

/// Docs: <https://developer.android.com/reference/android/R.attr#imageButtonStyle>
pub const R_attr_imageButtonStyle : Int = 16842866

/// Docs: <https://developer.android.com/reference/android/R.attr#imageWellStyle>
pub const R_attr_imageWellStyle : Int = 16842867

/// Docs: <https://developer.android.com/reference/android/R.attr#imeActionId>
pub const R_attr_imeActionId : Int = 16843366

/// Docs: <https://developer.android.com/reference/android/R.attr#imeActionLabel>
pub const R_attr_imeActionLabel : Int = 16843365

/// Docs: <https://developer.android.com/reference/android/R.attr#imeExtractEnterAnimation>
pub const R_attr_imeExtractEnterAnimation : Int = 16843368

/// Docs: <https://developer.android.com/reference/android/R.attr#imeExtractExitAnimation>
pub const R_attr_imeExtractExitAnimation : Int = 16843369

/// Docs: <https://developer.android.com/reference/android/R.attr#imeFullscreenBackground>
pub const R_attr_imeFullscreenBackground : Int = 16843308

/// Docs: <https://developer.android.com/reference/android/R.attr#imeOptions>
pub const R_attr_imeOptions : Int = 16843364

/// Docs: <https://developer.android.com/reference/android/R.attr#imeSubtypeExtraValue>
pub const R_attr_imeSubtypeExtraValue : Int = 16843502

/// Docs: <https://developer.android.com/reference/android/R.attr#imeSubtypeLocale>
pub const R_attr_imeSubtypeLocale : Int = 16843500

/// Docs: <https://developer.android.com/reference/android/R.attr#imeSubtypeMode>
pub const R_attr_imeSubtypeMode : Int = 16843501

/// Docs: <https://developer.android.com/reference/android/R.attr#immersive>
pub const R_attr_immersive : Int = 16843456

/// Docs: <https://developer.android.com/reference/android/R.attr#importantForAccessibility>
pub const R_attr_importantForAccessibility : Int = 16843690

/// Docs: <https://developer.android.com/reference/android/R.attr#importantForAutofill>
pub const R_attr_importantForAutofill : Int = 16844120

/// Docs: <https://developer.android.com/reference/android/R.attr#importantForContentCapture>
pub const R_attr_importantForContentCapture : Int = 16844295

/// Docs: <https://developer.android.com/reference/android/R.attr#inAnimation>
pub const R_attr_inAnimation : Int = 16843127

/// Docs: <https://developer.android.com/reference/android/R.attr#includeFontPadding>
pub const R_attr_includeFontPadding : Int = 16843103

/// Docs: <https://developer.android.com/reference/android/R.attr#includeInGlobalSearch>
pub const R_attr_includeInGlobalSearch : Int = 16843374

/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminate>
pub const R_attr_indeterminate : Int = 16843065

/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateBehavior>
pub const R_attr_indeterminateBehavior : Int = 16843070

/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateDrawable>
pub const R_attr_indeterminateDrawable : Int = 16843067

/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateDuration>
pub const R_attr_indeterminateDuration : Int = 16843069

/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateOnly>
pub const R_attr_indeterminateOnly : Int = 16843066

/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateProgressStyle>
pub const R_attr_indeterminateProgressStyle : Int = 16843544

/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateTint>
pub const R_attr_indeterminateTint : Int = 16843881

/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateTintMode>
pub const R_attr_indeterminateTintMode : Int = 16843882

/// Docs: <https://developer.android.com/reference/android/R.attr#indicatorEnd>
pub const R_attr_indicatorEnd : Int = 16843730

/// Docs: <https://developer.android.com/reference/android/R.attr#indicatorLeft>
pub const R_attr_indicatorLeft : Int = 16843021

/// Docs: <https://developer.android.com/reference/android/R.attr#indicatorRight>
pub const R_attr_indicatorRight : Int = 16843022

/// Docs: <https://developer.android.com/reference/android/R.attr#indicatorStart>
pub const R_attr_indicatorStart : Int = 16843729

/// Docs: <https://developer.android.com/reference/android/R.attr#inflatedId>
pub const R_attr_inflatedId : Int = 16842995

/// Docs: <https://developer.android.com/reference/android/R.attr#inheritShowWhenLocked>
pub const R_attr_inheritShowWhenLocked : Int = 16844188

/// Docs: <https://developer.android.com/reference/android/R.attr#initOrder>
pub const R_attr_initOrder : Int = 16842778

/// Docs: <https://developer.android.com/reference/android/R.attr#initialKeyguardLayout>
pub const R_attr_initialKeyguardLayout : Int = 16843714

/// Docs: <https://developer.android.com/reference/android/R.attr#initialLayout>
pub const R_attr_initialLayout : Int = 16843345

/// Docs: <https://developer.android.com/reference/android/R.attr#innerRadius>
pub const R_attr_innerRadius : Int = 16843359

/// Docs: <https://developer.android.com/reference/android/R.attr#innerRadiusRatio>
pub const R_attr_innerRadiusRatio : Int = 16843163

/// Docs: <https://developer.android.com/reference/android/R.attr#inputMethod>
pub const R_attr_inputMethod : Int = 16843112

/// Docs: <https://developer.android.com/reference/android/R.attr#inputType>
pub const R_attr_inputType : Int = 16843296

/// Docs: <https://developer.android.com/reference/android/R.attr#inset>
pub const R_attr_inset : Int = 16843957

/// Docs: <https://developer.android.com/reference/android/R.attr#insetBottom>
pub const R_attr_insetBottom : Int = 16843194

/// Docs: <https://developer.android.com/reference/android/R.attr#insetLeft>
pub const R_attr_insetLeft : Int = 16843191

/// Docs: <https://developer.android.com/reference/android/R.attr#insetRight>
pub const R_attr_insetRight : Int = 16843192

/// Docs: <https://developer.android.com/reference/android/R.attr#insetTop>
pub const R_attr_insetTop : Int = 16843193

/// Docs: <https://developer.android.com/reference/android/R.attr#installLocation>
pub const R_attr_installLocation : Int = 16843447

/// Docs: <https://developer.android.com/reference/android/R.attr#interactiveUiTimeout>
pub const R_attr_interactiveUiTimeout : Int = 16844181

/// Docs: <https://developer.android.com/reference/android/R.attr#interpolator>
pub const R_attr_interpolator : Int = 16843073

/// Docs: <https://developer.android.com/reference/android/R.attr#intro>
pub const R_attr_intro : Int = 16844395

/// Docs: <https://developer.android.com/reference/android/R.attr#isAccessibilityTool>
pub const R_attr_isAccessibilityTool : Int = 16844353

/// Docs: <https://developer.android.com/reference/android/R.attr#isAlwaysSyncable>
pub const R_attr_isAlwaysSyncable : Int = 16843571

/// Docs: <https://developer.android.com/reference/android/R.attr#isAsciiCapable>
pub const R_attr_isAsciiCapable : Int = 16843753

/// Docs: <https://developer.android.com/reference/android/R.attr#isAuxiliary>
pub const R_attr_isAuxiliary : Int = 16843647

/// Docs: <https://developer.android.com/reference/android/R.attr#isCredential>
pub const R_attr_isCredential : Int = 16844417

/// Docs: <https://developer.android.com/reference/android/R.attr#isDefault>
pub const R_attr_isDefault : Int = 16843297

/// Docs: <https://developer.android.com/reference/android/R.attr#isFeatureSplit>
pub const R_attr_isFeatureSplit : Int = 16844123

/// Docs: <https://developer.android.com/reference/android/R.attr#isGame>
pub const R_attr_isGame : Int = 16843764

/// Docs: <https://developer.android.com/reference/android/R.attr#isIndicator>
pub const R_attr_isIndicator : Int = 16843079

/// Docs: <https://developer.android.com/reference/android/R.attr#isLightTheme>
pub const R_attr_isLightTheme : Int = 16844176

/// Docs: <https://developer.android.com/reference/android/R.attr#isModifier>
pub const R_attr_isModifier : Int = 16843334

/// Docs: <https://developer.android.com/reference/android/R.attr#isRepeatable>
pub const R_attr_isRepeatable : Int = 16843336

/// Docs: <https://developer.android.com/reference/android/R.attr#isScrollContainer>
pub const R_attr_isScrollContainer : Int = 16843342

/// Docs: <https://developer.android.com/reference/android/R.attr#isSplitRequired>
pub const R_attr_isSplitRequired : Int = 16844177

/// Docs: <https://developer.android.com/reference/android/R.attr#isStatic>
pub const R_attr_isStatic : Int = 16844122

/// Docs: <https://developer.android.com/reference/android/R.attr#isSticky>
pub const R_attr_isSticky : Int = 16843335

/// Docs: <https://developer.android.com/reference/android/R.attr#isolatedProcess>
pub const R_attr_isolatedProcess : Int = 16843689

/// Docs: <https://developer.android.com/reference/android/R.attr#isolatedSplits>
pub const R_attr_isolatedSplits : Int = 16844107

/// Docs: <https://developer.android.com/reference/android/R.attr#itemBackground>
pub const R_attr_itemBackground : Int = 16843056

/// Docs: <https://developer.android.com/reference/android/R.attr#itemIconDisabledAlpha>
pub const R_attr_itemIconDisabledAlpha : Int = 16843057

/// Docs: <https://developer.android.com/reference/android/R.attr#itemPadding>
pub const R_attr_itemPadding : Int = 16843565

/// Docs: <https://developer.android.com/reference/android/R.attr#itemTextAppearance>
pub const R_attr_itemTextAppearance : Int = 16843052

/// Docs: <https://developer.android.com/reference/android/R.attr#justificationMode>
pub const R_attr_justificationMode : Int = 16844135

/// Docs: <https://developer.android.com/reference/android/R.attr#keepScreenOn>
pub const R_attr_keepScreenOn : Int = 16843286

/// Docs: <https://developer.android.com/reference/android/R.attr#key>
pub const R_attr_key : Int = 16843240

/// Docs: <https://developer.android.com/reference/android/R.attr#keyBackground>
pub const R_attr_keyBackground : Int = 16843315

/// Docs: <https://developer.android.com/reference/android/R.attr#keyEdgeFlags>
pub const R_attr_keyEdgeFlags : Int = 16843333

/// Docs: <https://developer.android.com/reference/android/R.attr#keyHeight>
pub const R_attr_keyHeight : Int = 16843326

/// Docs: <https://developer.android.com/reference/android/R.attr#keyIcon>
pub const R_attr_keyIcon : Int = 16843340

/// Docs: <https://developer.android.com/reference/android/R.attr#keyLabel>
pub const R_attr_keyLabel : Int = 16843339

/// Docs: <https://developer.android.com/reference/android/R.attr#keyOutputText>
pub const R_attr_keyOutputText : Int = 16843338

/// Docs: <https://developer.android.com/reference/android/R.attr#keyPreviewHeight>
pub const R_attr_keyPreviewHeight : Int = 16843321

/// Docs: <https://developer.android.com/reference/android/R.attr#keyPreviewLayout>
pub const R_attr_keyPreviewLayout : Int = 16843319

/// Docs: <https://developer.android.com/reference/android/R.attr#keyPreviewOffset>
pub const R_attr_keyPreviewOffset : Int = 16843320

/// Docs: <https://developer.android.com/reference/android/R.attr#keySet>
pub const R_attr_keySet : Int = 16843739

/// Docs: <https://developer.android.com/reference/android/R.attr#keyTextColor>
pub const R_attr_keyTextColor : Int = 16843318

/// Docs: <https://developer.android.com/reference/android/R.attr#keyTextSize>
pub const R_attr_keyTextSize : Int = 16843316

/// Docs: <https://developer.android.com/reference/android/R.attr#keyWidth>
pub const R_attr_keyWidth : Int = 16843325

/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardLayout>
pub const R_attr_keyboardLayout : Int = 16843691

/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardLayoutType>
pub const R_attr_keyboardLayoutType : Int = 16844415

/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardLocale>
pub const R_attr_keyboardLocale : Int = 16844414

/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardMode>
pub const R_attr_keyboardMode : Int = 16843341

/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardNavigationCluster>
pub const R_attr_keyboardNavigationCluster : Int = 16844096

/// Docs: <https://developer.android.com/reference/android/R.attr#keycode>
pub const R_attr_keycode : Int = 16842949

/// Docs: <https://developer.android.com/reference/android/R.attr#killAfterRestore>
pub const R_attr_killAfterRestore : Int = 16843420

/// Docs: <https://developer.android.com/reference/android/R.attr#knownActivityEmbeddingCerts>
pub const R_attr_knownActivityEmbeddingCerts : Int = 16844394

/// Docs: <https://developer.android.com/reference/android/R.attr#knownCerts>
pub const R_attr_knownCerts : Int = 16844330

/// Docs: <https://developer.android.com/reference/android/R.attr#lStar>
pub const R_attr_lStar : Int = 16844359

/// Docs: <https://developer.android.com/reference/android/R.attr#label>
pub const R_attr_label : Int = 16842753

/// Docs: <https://developer.android.com/reference/android/R.attr#labelFor>
pub const R_attr_labelFor : Int = 16843718

/// Docs: <https://developer.android.com/reference/android/R.attr#labelTextSize>
pub const R_attr_labelTextSize : Int = 16843317

/// Docs: <https://developer.android.com/reference/android/R.attr#languageTag>
pub const R_attr_languageTag : Int = 16844040

/// Docs: <https://developer.android.com/reference/android/R.attr#largeHeap>
pub const R_attr_largeHeap : Int = 16843610

/// Docs: <https://developer.android.com/reference/android/R.attr#largeScreens>
pub const R_attr_largeScreens : Int = 16843398

/// Docs: <https://developer.android.com/reference/android/R.attr#largestWidthLimitDp>
pub const R_attr_largestWidthLimitDp : Int = 16843622

/// Docs: <https://developer.android.com/reference/android/R.attr#lastBaselineToBottomHeight>
pub const R_attr_lastBaselineToBottomHeight : Int = 16844158

/// Docs: <https://developer.android.com/reference/android/R.attr#launchMode>
pub const R_attr_launchMode : Int = 16842781

/// Docs: <https://developer.android.com/reference/android/R.attr#launchTaskBehindSourceAnimation>
pub const R_attr_launchTaskBehindSourceAnimation : Int = 16843922

/// Docs: <https://developer.android.com/reference/android/R.attr#launchTaskBehindTargetAnimation>
pub const R_attr_launchTaskBehindTargetAnimation : Int = 16843921

/// Docs: <https://developer.android.com/reference/android/R.attr#layerType>
pub const R_attr_layerType : Int = 16843604

/// Docs: <https://developer.android.com/reference/android/R.attr#layout>
pub const R_attr_layout : Int = 16842994

/// Docs: <https://developer.android.com/reference/android/R.attr#layoutAnimation>
pub const R_attr_layoutAnimation : Int = 16842988

/// Docs: <https://developer.android.com/reference/android/R.attr#layoutDirection>
pub const R_attr_layoutDirection : Int = 16843698

/// Docs: <https://developer.android.com/reference/android/R.attr#layoutMode>
pub const R_attr_layoutMode : Int = 16843738

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_above>
pub const R_attr_layout_above : Int = 16843140

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignBaseline>
pub const R_attr_layout_alignBaseline : Int = 16843142

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignBottom>
pub const R_attr_layout_alignBottom : Int = 16843146

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignEnd>
pub const R_attr_layout_alignEnd : Int = 16843706

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignLeft>
pub const R_attr_layout_alignLeft : Int = 16843143

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentBottom>
pub const R_attr_layout_alignParentBottom : Int = 16843150

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentEnd>
pub const R_attr_layout_alignParentEnd : Int = 16843708

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentLeft>
pub const R_attr_layout_alignParentLeft : Int = 16843147

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentRight>
pub const R_attr_layout_alignParentRight : Int = 16843149

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentStart>
pub const R_attr_layout_alignParentStart : Int = 16843707

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentTop>
pub const R_attr_layout_alignParentTop : Int = 16843148

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignRight>
pub const R_attr_layout_alignRight : Int = 16843145

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignStart>
pub const R_attr_layout_alignStart : Int = 16843705

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignTop>
pub const R_attr_layout_alignTop : Int = 16843144

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignWithParentIfMissing>
pub const R_attr_layout_alignWithParentIfMissing : Int = 16843154

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_below>
pub const R_attr_layout_below : Int = 16843141

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_centerHorizontal>
pub const R_attr_layout_centerHorizontal : Int = 16843152

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_centerInParent>
pub const R_attr_layout_centerInParent : Int = 16843151

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_centerVertical>
pub const R_attr_layout_centerVertical : Int = 16843153

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_column>
pub const R_attr_layout_column : Int = 16843084

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_columnSpan>
pub const R_attr_layout_columnSpan : Int = 16843645

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_columnWeight>
pub const R_attr_layout_columnWeight : Int = 16843865

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_gravity>
pub const R_attr_layout_gravity : Int = 16842931

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_height>
pub const R_attr_layout_height : Int = 16842997

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_margin>
pub const R_attr_layout_margin : Int = 16842998

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginBottom>
pub const R_attr_layout_marginBottom : Int = 16843002

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginEnd>
pub const R_attr_layout_marginEnd : Int = 16843702

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginHorizontal>
pub const R_attr_layout_marginHorizontal : Int = 16844091

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginLeft>
pub const R_attr_layout_marginLeft : Int = 16842999

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginRight>
pub const R_attr_layout_marginRight : Int = 16843001

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginStart>
pub const R_attr_layout_marginStart : Int = 16843701

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginTop>
pub const R_attr_layout_marginTop : Int = 16843000

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginVertical>
pub const R_attr_layout_marginVertical : Int = 16844092

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_row>
pub const R_attr_layout_row : Int = 16843643

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_rowSpan>
pub const R_attr_layout_rowSpan : Int = 16843644

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_rowWeight>
pub const R_attr_layout_rowWeight : Int = 16843864

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_scale>
pub const R_attr_layout_scale : Int = 16843155

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_span>
pub const R_attr_layout_span : Int = 16843085

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_toEndOf>
pub const R_attr_layout_toEndOf : Int = 16843704

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_toLeftOf>
pub const R_attr_layout_toLeftOf : Int = 16843138

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_toRightOf>
pub const R_attr_layout_toRightOf : Int = 16843139

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_toStartOf>
pub const R_attr_layout_toStartOf : Int = 16843703

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_weight>
pub const R_attr_layout_weight : Int = 16843137

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_width>
pub const R_attr_layout_width : Int = 16842996

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_x>
pub const R_attr_layout_x : Int = 16843135

/// Docs: <https://developer.android.com/reference/android/R.attr#layout_y>
pub const R_attr_layout_y : Int = 16843136

/// Docs: <https://developer.android.com/reference/android/R.attr#left>
pub const R_attr_left : Int = 16843181

/// Docs: <https://developer.android.com/reference/android/R.attr#letterSpacing>
pub const R_attr_letterSpacing : Int = 16843958

/// Docs: <https://developer.android.com/reference/android/R.attr#level>
pub const R_attr_level : Int = 16844032

/// Docs: <https://developer.android.com/reference/android/R.attr#lineBreakStyle>
pub const R_attr_lineBreakStyle : Int = 16844398

/// Docs: <https://developer.android.com/reference/android/R.attr#lineBreakWordStyle>
pub const R_attr_lineBreakWordStyle : Int = 16844399

/// Docs: <https://developer.android.com/reference/android/R.attr#lineHeight>
pub const R_attr_lineHeight : Int = 16844159

/// Docs: <https://developer.android.com/reference/android/R.attr#lineSpacingExtra>
pub const R_attr_lineSpacingExtra : Int = 16843287

/// Docs: <https://developer.android.com/reference/android/R.attr#lineSpacingMultiplier>
pub const R_attr_lineSpacingMultiplier : Int = 16843288

/// Docs: <https://developer.android.com/reference/android/R.attr#lines>
pub const R_attr_lines : Int = 16843092

/// Docs: <https://developer.android.com/reference/android/R.attr#linksClickable>
pub const R_attr_linksClickable : Int = 16842929

/// Docs: <https://developer.android.com/reference/android/R.attr#listChoiceBackgroundIndicator>
pub const R_attr_listChoiceBackgroundIndicator : Int = 16843504

/// Docs: <https://developer.android.com/reference/android/R.attr#listChoiceIndicatorMultiple>
pub const R_attr_listChoiceIndicatorMultiple : Int = 16843290

/// Docs: <https://developer.android.com/reference/android/R.attr#listChoiceIndicatorSingle>
pub const R_attr_listChoiceIndicatorSingle : Int = 16843289

/// Docs: <https://developer.android.com/reference/android/R.attr#listDivider>
pub const R_attr_listDivider : Int = 16843284

/// Docs: <https://developer.android.com/reference/android/R.attr#listDividerAlertDialog>
pub const R_attr_listDividerAlertDialog : Int = 16843525

/// Docs: <https://developer.android.com/reference/android/R.attr#listMenuViewStyle>
pub const R_attr_listMenuViewStyle : Int = 16844018

/// Docs: <https://developer.android.com/reference/android/R.attr#listPopupWindowStyle>
pub const R_attr_listPopupWindowStyle : Int = 16843519

/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemHeight>
pub const R_attr_listPreferredItemHeight : Int = 16842829

/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemHeightLarge>
pub const R_attr_listPreferredItemHeightLarge : Int = 16843654

/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemHeightSmall>
pub const R_attr_listPreferredItemHeightSmall : Int = 16843655

/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemPaddingEnd>
pub const R_attr_listPreferredItemPaddingEnd : Int = 16843710

/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemPaddingLeft>
pub const R_attr_listPreferredItemPaddingLeft : Int = 16843683

/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemPaddingRight>
pub const R_attr_listPreferredItemPaddingRight : Int = 16843684

/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemPaddingStart>
pub const R_attr_listPreferredItemPaddingStart : Int = 16843709

/// Docs: <https://developer.android.com/reference/android/R.attr#listSelector>
pub const R_attr_listSelector : Int = 16843003

/// Docs: <https://developer.android.com/reference/android/R.attr#listSeparatorTextViewStyle>
pub const R_attr_listSeparatorTextViewStyle : Int = 16843272

/// Docs: <https://developer.android.com/reference/android/R.attr#listViewStyle>
pub const R_attr_listViewStyle : Int = 16842868

/// Docs: <https://developer.android.com/reference/android/R.attr#listViewWhiteStyle>
pub const R_attr_listViewWhiteStyle : Int = 16842869

/// Docs: <https://developer.android.com/reference/android/R.attr#localeConfig>
pub const R_attr_localeConfig : Int = 16844379

/// Docs: <https://developer.android.com/reference/android/R.attr#lockTaskMode>
pub const R_attr_lockTaskMode : Int = 16844013

/// Docs: <https://developer.android.com/reference/android/R.attr#logo>
pub const R_attr_logo : Int = 16843454

/// Docs: <https://developer.android.com/reference/android/R.attr#logoDescription>
pub const R_attr_logoDescription : Int = 16844009

/// Docs: <https://developer.android.com/reference/android/R.attr#longClickable>
pub const R_attr_longClickable : Int = 16842982

/// Docs: <https://developer.android.com/reference/android/R.attr#loopViews>
pub const R_attr_loopViews : Int = 16843527

/// Docs: <https://developer.android.com/reference/android/R.attr#manageSpaceActivity>
pub const R_attr_manageSpaceActivity : Int = 16842756

/// Docs: <https://developer.android.com/reference/android/R.attr#mapViewStyle>
pub const R_attr_mapViewStyle : Int = 16842890

/// Docs: <https://developer.android.com/reference/android/R.attr#marqueeRepeatLimit>
pub const R_attr_marqueeRepeatLimit : Int = 16843293

/// Docs: <https://developer.android.com/reference/android/R.attr#matchOrder>
pub const R_attr_matchOrder : Int = 16843855

/// Docs: <https://developer.android.com/reference/android/R.attr#max>
pub const R_attr_max : Int = 16843062

/// Docs: <https://developer.android.com/reference/android/R.attr#maxAspectRatio>
pub const R_attr_maxAspectRatio : Int = 16844128

/// Docs: <https://developer.android.com/reference/android/R.attr#maxButtonHeight>
pub const R_attr_maxButtonHeight : Int = 16844029

/// Docs: <https://developer.android.com/reference/android/R.attr#maxDate>
pub const R_attr_maxDate : Int = 16843584

/// Docs: <https://developer.android.com/reference/android/R.attr#maxEms>
pub const R_attr_maxEms : Int = 16843095

/// Docs: <https://developer.android.com/reference/android/R.attr#maxHeight>
pub const R_attr_maxHeight : Int = 16843040

/// Docs: <https://developer.android.com/reference/android/R.attr#maxItemsPerRow>
pub const R_attr_maxItemsPerRow : Int = 16843060

/// Docs: <https://developer.android.com/reference/android/R.attr#maxLength>
pub const R_attr_maxLength : Int = 16843104

/// Docs: <https://developer.android.com/reference/android/R.attr#maxLevel>
pub const R_attr_maxLevel : Int = 16843186

/// Docs: <https://developer.android.com/reference/android/R.attr#maxLines>
pub const R_attr_maxLines : Int = 16843091

/// Docs: <https://developer.android.com/reference/android/R.attr#maxLongVersionCode>
pub const R_attr_maxLongVersionCode : Int = 16844163

/// Docs: <https://developer.android.com/reference/android/R.attr#maxRecents>
pub const R_attr_maxRecents : Int = 16843846

/// Docs: <https://developer.android.com/reference/android/R.attr#maxResizeHeight>
pub const R_attr_maxResizeHeight : Int = 16844339

/// Docs: <https://developer.android.com/reference/android/R.attr#maxResizeWidth>
pub const R_attr_maxResizeWidth : Int = 16844338

/// Docs: <https://developer.android.com/reference/android/R.attr#maxRows>
pub const R_attr_maxRows : Int = 16843059

/// Docs: <https://developer.android.com/reference/android/R.attr#maxSdkVersion>
pub const R_attr_maxSdkVersion : Int = 16843377

/// Docs: <https://developer.android.com/reference/android/R.attr#maxWidth>
pub const R_attr_maxWidth : Int = 16843039

/// Docs: <https://developer.android.com/reference/android/R.attr#maximumAngle>
pub const R_attr_maximumAngle : Int = 16843903

/// Docs: <https://developer.android.com/reference/android/R.attr#measureAllChildren>
pub const R_attr_measureAllChildren : Int = 16843018

/// Docs: <https://developer.android.com/reference/android/R.attr#measureWithLargestChild>
pub const R_attr_measureWithLargestChild : Int = 16843476

/// Docs: <https://developer.android.com/reference/android/R.attr#mediaRouteButtonStyle>
pub const R_attr_mediaRouteButtonStyle : Int = 16843693

/// Docs: <https://developer.android.com/reference/android/R.attr#mediaRouteTypes>
pub const R_attr_mediaRouteTypes : Int = 16843694

/// Docs: <https://developer.android.com/reference/android/R.attr#memtagMode>
pub const R_attr_memtagMode : Int = 16844324

/// Docs: <https://developer.android.com/reference/android/R.attr#menuCategory>
pub const R_attr_menuCategory : Int = 16843230

/// Docs: <https://developer.android.com/reference/android/R.attr#mimeGroup>
pub const R_attr_mimeGroup : Int = 16844309

/// Docs: <https://developer.android.com/reference/android/R.attr#mimeType>
pub const R_attr_mimeType : Int = 16842790

/// Docs: <https://developer.android.com/reference/android/R.attr#min>
pub const R_attr_min : Int = 16844089

/// Docs: <https://developer.android.com/reference/android/R.attr#minAspectRatio>
pub const R_attr_minAspectRatio : Int = 16844187

/// Docs: <https://developer.android.com/reference/android/R.attr#minDate>
pub const R_attr_minDate : Int = 16843583

/// Docs: <https://developer.android.com/reference/android/R.attr#minEms>
pub const R_attr_minEms : Int = 16843098

/// Docs: <https://developer.android.com/reference/android/R.attr#minHeight>
pub const R_attr_minHeight : Int = 16843072

/// Docs: <https://developer.android.com/reference/android/R.attr#minLevel>
pub const R_attr_minLevel : Int = 16843185

/// Docs: <https://developer.android.com/reference/android/R.attr#minLines>
pub const R_attr_minLines : Int = 16843094

/// Docs: <https://developer.android.com/reference/android/R.attr#minResizeHeight>
pub const R_attr_minResizeHeight : Int = 16843670

/// Docs: <https://developer.android.com/reference/android/R.attr#minResizeWidth>
pub const R_attr_minResizeWidth : Int = 16843669

/// Docs: <https://developer.android.com/reference/android/R.attr#minSdkVersion>
pub const R_attr_minSdkVersion : Int = 16843276

/// Docs: <https://developer.android.com/reference/android/R.attr#minWidth>
pub const R_attr_minWidth : Int = 16843071

/// Docs: <https://developer.android.com/reference/android/R.attr#minimumHorizontalAngle>
pub const R_attr_minimumHorizontalAngle : Int = 16843901

/// Docs: <https://developer.android.com/reference/android/R.attr#minimumVerticalAngle>
pub const R_attr_minimumVerticalAngle : Int = 16843902

/// Docs: <https://developer.android.com/reference/android/R.attr#mipMap>
pub const R_attr_mipMap : Int = 16843725

/// Docs: <https://developer.android.com/reference/android/R.attr#mirrorForRtl>
pub const R_attr_mirrorForRtl : Int = 16843726

/// Docs: <https://developer.android.com/reference/android/R.attr#mode>
pub const R_attr_mode : Int = 16843134

/// Docs: <https://developer.android.com/reference/android/R.attr#moreIcon>
pub const R_attr_moreIcon : Int = 16843061

/// Docs: <https://developer.android.com/reference/android/R.attr#multiArch>
pub const R_attr_multiArch : Int = 16843918

/// Docs: <https://developer.android.com/reference/android/R.attr#multiprocess>
pub const R_attr_multiprocess : Int = 16842771

/// Docs: <https://developer.android.com/reference/android/R.attr#name>
pub const R_attr_name : Int = 16842755

/// Docs: <https://developer.android.com/reference/android/R.attr#nativeHeapZeroInitialized>
pub const R_attr_nativeHeapZeroInitialized : Int = 16844325

/// Docs: <https://developer.android.com/reference/android/R.attr#navigationBarColor>
pub const R_attr_navigationBarColor : Int = 16843858

/// Docs: <https://developer.android.com/reference/android/R.attr#navigationBarDividerColor>
pub const R_attr_navigationBarDividerColor : Int = 16844141

/// Docs: <https://developer.android.com/reference/android/R.attr#navigationContentDescription>
pub const R_attr_navigationContentDescription : Int = 16843969

/// Docs: <https://developer.android.com/reference/android/R.attr#navigationIcon>
pub const R_attr_navigationIcon : Int = 16843968

/// Docs: <https://developer.android.com/reference/android/R.attr#navigationMode>
pub const R_attr_navigationMode : Int = 16843471

/// Docs: <https://developer.android.com/reference/android/R.attr#negativeButtonText>
pub const R_attr_negativeButtonText : Int = 16843254

/// Docs: <https://developer.android.com/reference/android/R.attr#nestedScrollingEnabled>
pub const R_attr_nestedScrollingEnabled : Int = 16843830

/// Docs: <https://developer.android.com/reference/android/R.attr#networkSecurityConfig>
pub const R_attr_networkSecurityConfig : Int = 16844071

/// Docs: <https://developer.android.com/reference/android/R.attr#nextClusterForward>
pub const R_attr_nextClusterForward : Int = 16844098

/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusDown>
pub const R_attr_nextFocusDown : Int = 16842980

/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusForward>
pub const R_attr_nextFocusForward : Int = 16843580

/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusLeft>
pub const R_attr_nextFocusLeft : Int = 16842977

/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusRight>
pub const R_attr_nextFocusRight : Int = 16842978

/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusUp>
pub const R_attr_nextFocusUp : Int = 16842979

/// Docs: <https://developer.android.com/reference/android/R.attr#noHistory>
pub const R_attr_noHistory : Int = 16843309

/// Docs: <https://developer.android.com/reference/android/R.attr#nonInteractiveUiTimeout>
pub const R_attr_nonInteractiveUiTimeout : Int = 16844175

/// Docs: <https://developer.android.com/reference/android/R.attr#normalScreens>
pub const R_attr_normalScreens : Int = 16843397

/// Docs: <https://developer.android.com/reference/android/R.attr#notificationTimeout>
pub const R_attr_notificationTimeout : Int = 16843651

/// Docs: <https://developer.android.com/reference/android/R.attr#numColumns>
pub const R_attr_numColumns : Int = 16843032

/// Docs: <https://developer.android.com/reference/android/R.attr#numStars>
pub const R_attr_numStars : Int = 16843076

/// Docs: <https://developer.android.com/reference/android/R.attr#numberPickerStyle>
pub const R_attr_numberPickerStyle : Int = 16844068

/// Docs: <https://developer.android.com/reference/android/R.attr#numbersBackgroundColor>
pub const R_attr_numbersBackgroundColor : Int = 16843938

/// Docs: <https://developer.android.com/reference/android/R.attr#numbersInnerTextColor>
pub const R_attr_numbersInnerTextColor : Int = 16844001

/// Docs: <https://developer.android.com/reference/android/R.attr#numbersSelectorColor>
pub const R_attr_numbersSelectorColor : Int = 16843939

/// Docs: <https://developer.android.com/reference/android/R.attr#numbersTextColor>
pub const R_attr_numbersTextColor : Int = 16843937

/// Docs: <https://developer.android.com/reference/android/R.attr#numeric>
pub const R_attr_numeric : Int = 16843109

/// Docs: <https://developer.android.com/reference/android/R.attr#numericModifiers>
pub const R_attr_numericModifiers : Int = 16844111

/// Docs: <https://developer.android.com/reference/android/R.attr#numericShortcut>
pub const R_attr_numericShortcut : Int = 16843236

/// Docs: <https://developer.android.com/reference/android/R.attr#offset>
pub const R_attr_offset : Int = 16844052

/// Docs: <https://developer.android.com/reference/android/R.attr#onClick>
pub const R_attr_onClick : Int = 16843375

/// Docs: <https://developer.android.com/reference/android/R.attr#oneshot>
pub const R_attr_oneshot : Int = 16843159

/// Docs: <https://developer.android.com/reference/android/R.attr#opacity>
pub const R_attr_opacity : Int = 16843550

/// Docs: <https://developer.android.com/reference/android/R.attr#opticalInsetBottom>
pub const R_attr_opticalInsetBottom : Int = 16844171

/// Docs: <https://developer.android.com/reference/android/R.attr#opticalInsetLeft>
pub const R_attr_opticalInsetLeft : Int = 16844168

/// Docs: <https://developer.android.com/reference/android/R.attr#opticalInsetRight>
pub const R_attr_opticalInsetRight : Int = 16844170

/// Docs: <https://developer.android.com/reference/android/R.attr#opticalInsetTop>
pub const R_attr_opticalInsetTop : Int = 16844169

/// Docs: <https://developer.android.com/reference/android/R.attr#order>
pub const R_attr_order : Int = 16843242

/// Docs: <https://developer.android.com/reference/android/R.attr#orderInCategory>
pub const R_attr_orderInCategory : Int = 16843231

/// Docs: <https://developer.android.com/reference/android/R.attr#ordering>
pub const R_attr_ordering : Int = 16843490

/// Docs: <https://developer.android.com/reference/android/R.attr#orderingFromXml>
pub const R_attr_orderingFromXml : Int = 16843239

/// Docs: <https://developer.android.com/reference/android/R.attr#orientation>
pub const R_attr_orientation : Int = 16842948

/// Docs: <https://developer.android.com/reference/android/R.attr#outAnimation>
pub const R_attr_outAnimation : Int = 16843128

/// Docs: <https://developer.android.com/reference/android/R.attr#outlineAmbientShadowColor>
pub const R_attr_outlineAmbientShadowColor : Int = 16844162

/// Docs: <https://developer.android.com/reference/android/R.attr#outlineProvider>
pub const R_attr_outlineProvider : Int = 16843960

/// Docs: <https://developer.android.com/reference/android/R.attr#outlineSpotShadowColor>
pub const R_attr_outlineSpotShadowColor : Int = 16844161

/// Docs: <https://developer.android.com/reference/android/R.attr#overScrollFooter>
pub const R_attr_overScrollFooter : Int = 16843459

/// Docs: <https://developer.android.com/reference/android/R.attr#overScrollHeader>
pub const R_attr_overScrollHeader : Int = 16843458

/// Docs: <https://developer.android.com/reference/android/R.attr#overScrollMode>
pub const R_attr_overScrollMode : Int = 16843457

/// Docs: <https://developer.android.com/reference/android/R.attr#overlapAnchor>
pub const R_attr_overlapAnchor : Int = 16843874

/// Docs: <https://developer.android.com/reference/android/R.attr#overridesImplicitlyEnabledSubtype>
pub const R_attr_overridesImplicitlyEnabledSubtype : Int = 16843682

/// Docs: <https://developer.android.com/reference/android/R.attr#packageNames>
pub const R_attr_packageNames : Int = 16843649

/// Docs: <https://developer.android.com/reference/android/R.attr#packageType>
pub const R_attr_packageType : Int = 16844167

/// Docs: <https://developer.android.com/reference/android/R.attr#padding>
pub const R_attr_padding : Int = 16842965

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingBottom>
pub const R_attr_paddingBottom : Int = 16842969

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingEnd>
pub const R_attr_paddingEnd : Int = 16843700

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingHorizontal>
pub const R_attr_paddingHorizontal : Int = 16844093

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingLeft>
pub const R_attr_paddingLeft : Int = 16842966

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingMode>
pub const R_attr_paddingMode : Int = 16843863

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingRight>
pub const R_attr_paddingRight : Int = 16842968

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingStart>
pub const R_attr_paddingStart : Int = 16843699

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingTop>
pub const R_attr_paddingTop : Int = 16842967

/// Docs: <https://developer.android.com/reference/android/R.attr#paddingVertical>
pub const R_attr_paddingVertical : Int = 16844094

/// Docs: <https://developer.android.com/reference/android/R.attr#panelBackground>
pub const R_attr_panelBackground : Int = 16842846

/// Docs: <https://developer.android.com/reference/android/R.attr#panelColorBackground>
pub const R_attr_panelColorBackground : Int = 16842849

/// Docs: <https://developer.android.com/reference/android/R.attr#panelColorForeground>
pub const R_attr_panelColorForeground : Int = 16842848

/// Docs: <https://developer.android.com/reference/android/R.attr#panelFullBackground>
pub const R_attr_panelFullBackground : Int = 16842847

/// Docs: <https://developer.android.com/reference/android/R.attr#panelTextAppearance>
pub const R_attr_panelTextAppearance : Int = 16842850

/// Docs: <https://developer.android.com/reference/android/R.attr#parentActivityName>
pub const R_attr_parentActivityName : Int = 16843687

/// Docs: <https://developer.android.com/reference/android/R.attr#password>
pub const R_attr_password : Int = 16843100

/// Docs: <https://developer.android.com/reference/android/R.attr#passwordsActivity>
pub const R_attr_passwordsActivity : Int = 16844351

/// Docs: <https://developer.android.com/reference/android/R.attr#path>
pub const R_attr_path : Int = 16842794

/// Docs: <https://developer.android.com/reference/android/R.attr#pathAdvancedPattern>
pub const R_attr_pathAdvancedPattern : Int = 16844320

/// Docs: <https://developer.android.com/reference/android/R.attr#pathData>
pub const R_attr_pathData : Int = 16843781

/// Docs: <https://developer.android.com/reference/android/R.attr#pathPattern>
pub const R_attr_pathPattern : Int = 16842796

/// Docs: <https://developer.android.com/reference/android/R.attr#pathPrefix>
pub const R_attr_pathPrefix : Int = 16842795

/// Docs: <https://developer.android.com/reference/android/R.attr#pathSuffix>
pub const R_attr_pathSuffix : Int = 16844318

/// Docs: <https://developer.android.com/reference/android/R.attr#patternPathData>
pub const R_attr_patternPathData : Int = 16843978

/// Docs: <https://developer.android.com/reference/android/R.attr#permission>
pub const R_attr_permission : Int = 16842758

/// Docs: <https://developer.android.com/reference/android/R.attr#permissionFlags>
pub const R_attr_permissionFlags : Int = 16843719

/// Docs: <https://developer.android.com/reference/android/R.attr#permissionGroup>
pub const R_attr_permissionGroup : Int = 16842762

/// Docs: <https://developer.android.com/reference/android/R.attr#permissionGroupFlags>
pub const R_attr_permissionGroupFlags : Int = 16843717

/// Docs: <https://developer.android.com/reference/android/R.attr#persistableMode>
pub const R_attr_persistableMode : Int = 16843821

/// Docs: <https://developer.android.com/reference/android/R.attr#persistent>
pub const R_attr_persistent : Int = 16842765

/// Docs: <https://developer.android.com/reference/android/R.attr#persistentDrawingCache>
pub const R_attr_persistentDrawingCache : Int = 16842990

/// Docs: <https://developer.android.com/reference/android/R.attr#persistentWhenFeatureAvailable>
pub const R_attr_persistentWhenFeatureAvailable : Int = 16844131

/// Docs: <https://developer.android.com/reference/android/R.attr#phoneNumber>
pub const R_attr_phoneNumber : Int = 16843111

/// Docs: <https://developer.android.com/reference/android/R.attr#physicalKeyboardHintLanguageTag>
pub const R_attr_physicalKeyboardHintLanguageTag : Int = 16844411

/// Docs: <https://developer.android.com/reference/android/R.attr#physicalKeyboardHintLayoutType>
pub const R_attr_physicalKeyboardHintLayoutType : Int = 16844412

/// Docs: <https://developer.android.com/reference/android/R.attr#pivotX>
pub const R_attr_pivotX : Int = 16843189

/// Docs: <https://developer.android.com/reference/android/R.attr#pivotY>
pub const R_attr_pivotY : Int = 16843190

/// Docs: <https://developer.android.com/reference/android/R.attr#pointerIcon>
pub const R_attr_pointerIcon : Int = 16844041

/// Docs: <https://developer.android.com/reference/android/R.attr#popupAnimationStyle>
pub const R_attr_popupAnimationStyle : Int = 16843465

/// Docs: <https://developer.android.com/reference/android/R.attr#popupBackground>
pub const R_attr_popupBackground : Int = 16843126

/// Docs: <https://developer.android.com/reference/android/R.attr#popupCharacters>
pub const R_attr_popupCharacters : Int = 16843332

/// Docs: <https://developer.android.com/reference/android/R.attr#popupElevation>
pub const R_attr_popupElevation : Int = 16843916

/// Docs: <https://developer.android.com/reference/android/R.attr#popupEnterTransition>
pub const R_attr_popupEnterTransition : Int = 16844063

/// Docs: <https://developer.android.com/reference/android/R.attr#popupExitTransition>
pub const R_attr_popupExitTransition : Int = 16844064

/// Docs: <https://developer.android.com/reference/android/R.attr#popupKeyboard>
pub const R_attr_popupKeyboard : Int = 16843331

/// Docs: <https://developer.android.com/reference/android/R.attr#popupLayout>
pub const R_attr_popupLayout : Int = 16843323

/// Docs: <https://developer.android.com/reference/android/R.attr#popupMenuStyle>
pub const R_attr_popupMenuStyle : Int = 16843520

/// Docs: <https://developer.android.com/reference/android/R.attr#popupTheme>
pub const R_attr_popupTheme : Int = 16843945

/// Docs: <https://developer.android.com/reference/android/R.attr#popupWindowStyle>
pub const R_attr_popupWindowStyle : Int = 16842870

/// Docs: <https://developer.android.com/reference/android/R.attr#port>
pub const R_attr_port : Int = 16842793

/// Docs: <https://developer.android.com/reference/android/R.attr#positiveButtonText>
pub const R_attr_positiveButtonText : Int = 16843253

/// Docs: <https://developer.android.com/reference/android/R.attr#preferKeepClear>
pub const R_attr_preferKeepClear : Int = 16844381

/// Docs: <https://developer.android.com/reference/android/R.attr#preferMinimalPostProcessing>
pub const R_attr_preferMinimalPostProcessing : Int = 16844300

/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceCategoryStyle>
pub const R_attr_preferenceCategoryStyle : Int = 16842892

/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceFragmentStyle>
pub const R_attr_preferenceFragmentStyle : Int = 16844038

/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceInformationStyle>
pub const R_attr_preferenceInformationStyle : Int = 16842893

/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceLayoutChild>
pub const R_attr_preferenceLayoutChild : Int = 16842900

/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceScreenStyle>
pub const R_attr_preferenceScreenStyle : Int = 16842891

/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceStyle>
pub const R_attr_preferenceStyle : Int = 16842894

/// Docs: <https://developer.android.com/reference/android/R.attr#presentationTheme>
pub const R_attr_presentationTheme : Int = 16843712

/// Docs: <https://developer.android.com/reference/android/R.attr#preserveLegacyExternalStorage>
pub const R_attr_preserveLegacyExternalStorage : Int = 16844308

/// Docs: <https://developer.android.com/reference/android/R.attr#previewImage>
pub const R_attr_previewImage : Int = 16843482

/// Docs: <https://developer.android.com/reference/android/R.attr#previewLayout>
pub const R_attr_previewLayout : Int = 16844327

/// Docs: <https://developer.android.com/reference/android/R.attr#primaryContentAlpha>
pub const R_attr_primaryContentAlpha : Int = 16844114

/// Docs: <https://developer.android.com/reference/android/R.attr#priority>
pub const R_attr_priority : Int = 16842780

/// Docs: <https://developer.android.com/reference/android/R.attr#privateImeOptions>
pub const R_attr_privateImeOptions : Int = 16843299

/// Docs: <https://developer.android.com/reference/android/R.attr#process>
pub const R_attr_process : Int = 16842769

/// Docs: <https://developer.android.com/reference/android/R.attr#progress>
pub const R_attr_progress : Int = 16843063

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBackgroundTint>
pub const R_attr_progressBackgroundTint : Int = 16843877

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBackgroundTintMode>
pub const R_attr_progressBackgroundTintMode : Int = 16843878

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarPadding>
pub const R_attr_progressBarPadding : Int = 16843545

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyle>
pub const R_attr_progressBarStyle : Int = 16842871

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleHorizontal>
pub const R_attr_progressBarStyleHorizontal : Int = 16842872

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleInverse>
pub const R_attr_progressBarStyleInverse : Int = 16843399

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleLarge>
pub const R_attr_progressBarStyleLarge : Int = 16842874

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleLargeInverse>
pub const R_attr_progressBarStyleLargeInverse : Int = 16843401

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleSmall>
pub const R_attr_progressBarStyleSmall : Int = 16842873

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleSmallInverse>
pub const R_attr_progressBarStyleSmallInverse : Int = 16843400

/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleSmallTitle>
pub const R_attr_progressBarStyleSmallTitle : Int = 16843279

/// Docs: <https://developer.android.com/reference/android/R.attr#progressDrawable>
pub const R_attr_progressDrawable : Int = 16843068

/// Docs: <https://developer.android.com/reference/android/R.attr#progressTint>
pub const R_attr_progressTint : Int = 16843875

/// Docs: <https://developer.android.com/reference/android/R.attr#progressTintMode>
pub const R_attr_progressTintMode : Int = 16843876

/// Docs: <https://developer.android.com/reference/android/R.attr#prompt>
pub const R_attr_prompt : Int = 16843131

/// Docs: <https://developer.android.com/reference/android/R.attr#propertyName>
pub const R_attr_propertyName : Int = 16843489

/// Docs: <https://developer.android.com/reference/android/R.attr#propertyXName>
pub const R_attr_propertyXName : Int = 16843892

/// Docs: <https://developer.android.com/reference/android/R.attr#propertyYName>
pub const R_attr_propertyYName : Int = 16843893

/// Docs: <https://developer.android.com/reference/android/R.attr#protectionLevel>
pub const R_attr_protectionLevel : Int = 16842761

/// Docs: <https://developer.android.com/reference/android/R.attr#publicKey>
pub const R_attr_publicKey : Int = 16843686

/// Docs: <https://developer.android.com/reference/android/R.attr#query>
pub const R_attr_query : Int = 16844431

/// Docs: <https://developer.android.com/reference/android/R.attr#queryActionMsg>
pub const R_attr_queryActionMsg : Int = 16843227

/// Docs: <https://developer.android.com/reference/android/R.attr#queryAdvancedPattern>
pub const R_attr_queryAdvancedPattern : Int = 16844434

/// Docs: <https://developer.android.com/reference/android/R.attr#queryAfterZeroResults>
pub const R_attr_queryAfterZeroResults : Int = 16843394

/// Docs: <https://developer.android.com/reference/android/R.attr#queryBackground>
pub const R_attr_queryBackground : Int = 16843911

/// Docs: <https://developer.android.com/reference/android/R.attr#queryHint>
pub const R_attr_queryHint : Int = 16843608

/// Docs: <https://developer.android.com/reference/android/R.attr#queryPattern>
pub const R_attr_queryPattern : Int = 16844433

/// Docs: <https://developer.android.com/reference/android/R.attr#queryPrefix>
pub const R_attr_queryPrefix : Int = 16844432

/// Docs: <https://developer.android.com/reference/android/R.attr#querySuffix>
pub const R_attr_querySuffix : Int = 16844435

/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleSmallWindowLarge>
pub const R_attr_quickContactBadgeStyleSmallWindowLarge : Int = 16843443

/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleSmallWindowMedium>
pub const R_attr_quickContactBadgeStyleSmallWindowMedium : Int = 16843442

/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleSmallWindowSmall>
pub const R_attr_quickContactBadgeStyleSmallWindowSmall : Int = 16843441

/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleWindowLarge>
pub const R_attr_quickContactBadgeStyleWindowLarge : Int = 16843440

/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleWindowMedium>
pub const R_attr_quickContactBadgeStyleWindowMedium : Int = 16843439

/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleWindowSmall>
pub const R_attr_quickContactBadgeStyleWindowSmall : Int = 16843438

/// Docs: <https://developer.android.com/reference/android/R.attr#radioButtonStyle>
pub const R_attr_radioButtonStyle : Int = 16842878

/// Docs: <https://developer.android.com/reference/android/R.attr#radius>
pub const R_attr_radius : Int = 16843176

/// Docs: <https://developer.android.com/reference/android/R.attr#rating>
pub const R_attr_rating : Int = 16843077

/// Docs: <https://developer.android.com/reference/android/R.attr#ratingBarStyle>
pub const R_attr_ratingBarStyle : Int = 16842876

/// Docs: <https://developer.android.com/reference/android/R.attr#ratingBarStyleIndicator>
pub const R_attr_ratingBarStyleIndicator : Int = 16843280

/// Docs: <https://developer.android.com/reference/android/R.attr#ratingBarStyleSmall>
pub const R_attr_ratingBarStyleSmall : Int = 16842877

/// Docs: <https://developer.android.com/reference/android/R.attr#readPermission>
pub const R_attr_readPermission : Int = 16842759

/// Docs: <https://developer.android.com/reference/android/R.attr#recognitionService>
pub const R_attr_recognitionService : Int = 16843932

/// Docs: <https://developer.android.com/reference/android/R.attr#recreateOnConfigChanges>
pub const R_attr_recreateOnConfigChanges : Int = 16844103

/// Docs: <https://developer.android.com/reference/android/R.attr#recycleEnabled>
pub const R_attr_recycleEnabled : Int = 16844121

/// Docs: <https://developer.android.com/reference/android/R.attr#relinquishTaskIdentity>
pub const R_attr_relinquishTaskIdentity : Int = 16843894

/// Docs: <https://developer.android.com/reference/android/R.attr#reparent>
pub const R_attr_reparent : Int = 16843964

/// Docs: <https://developer.android.com/reference/android/R.attr#reparentWithOverlay>
pub const R_attr_reparentWithOverlay : Int = 16843965

/// Docs: <https://developer.android.com/reference/android/R.attr#repeatCount>
pub const R_attr_repeatCount : Int = 16843199

/// Docs: <https://developer.android.com/reference/android/R.attr#repeatMode>
pub const R_attr_repeatMode : Int = 16843200

/// Docs: <https://developer.android.com/reference/android/R.attr#reqFiveWayNav>
pub const R_attr_reqFiveWayNav : Int = 16843314

/// Docs: <https://developer.android.com/reference/android/R.attr#reqHardKeyboard>
pub const R_attr_reqHardKeyboard : Int = 16843305

/// Docs: <https://developer.android.com/reference/android/R.attr#reqKeyboardType>
pub const R_attr_reqKeyboardType : Int = 16843304

/// Docs: <https://developer.android.com/reference/android/R.attr#reqNavigation>
pub const R_attr_reqNavigation : Int = 16843306

/// Docs: <https://developer.android.com/reference/android/R.attr#reqTouchScreen>
pub const R_attr_reqTouchScreen : Int = 16843303

/// Docs: <https://developer.android.com/reference/android/R.attr#requestLegacyExternalStorage>
pub const R_attr_requestLegacyExternalStorage : Int = 16844291

/// Docs: <https://developer.android.com/reference/android/R.attr#requestRawExternalStorageAccess>
pub const R_attr_requestRawExternalStorageAccess : Int = 16844357

/// Docs: <https://developer.android.com/reference/android/R.attr#requireContentUriPermissionFromCaller>
pub const R_attr_requireContentUriPermissionFromCaller : Int = 16844443

/// Docs: <https://developer.android.com/reference/android/R.attr#requireDeviceScreenOn>
pub const R_attr_requireDeviceScreenOn : Int = 16844317

/// Docs: <https://developer.android.com/reference/android/R.attr#requireDeviceUnlock>
pub const R_attr_requireDeviceUnlock : Int = 16843756

/// Docs: <https://developer.android.com/reference/android/R.attr#required>
pub const R_attr_required : Int = 16843406

/// Docs: <https://developer.android.com/reference/android/R.attr#requiredAccountType>
pub const R_attr_requiredAccountType : Int = 16843734

/// Docs: <https://developer.android.com/reference/android/R.attr#requiredDisplayCategory>
pub const R_attr_requiredDisplayCategory : Int = 16844409

/// Docs: <https://developer.android.com/reference/android/R.attr#requiredFeature>
pub const R_attr_requiredFeature : Int = 16844116

/// Docs: <https://developer.android.com/reference/android/R.attr#requiredForAllUsers>
pub const R_attr_requiredForAllUsers : Int = 16843728

/// Docs: <https://developer.android.com/reference/android/R.attr#requiredNotFeature>
pub const R_attr_requiredNotFeature : Int = 16844117

/// Docs: <https://developer.android.com/reference/android/R.attr#requiredSplitTypes>
pub const R_attr_requiredSplitTypes : Int = 16844366

/// Docs: <https://developer.android.com/reference/android/R.attr#requiresFadingEdge>
pub const R_attr_requiresFadingEdge : Int = 16843685

/// Docs: <https://developer.android.com/reference/android/R.attr#requiresSmallestWidthDp>
pub const R_attr_requiresSmallestWidthDp : Int = 16843620

/// Docs: <https://developer.android.com/reference/android/R.attr#resetEnabledSettingsOnAppDataCleared>
pub const R_attr_resetEnabledSettingsOnAppDataCleared : Int = 16844370

/// Docs: <https://developer.android.com/reference/android/R.attr#resizeClip>
pub const R_attr_resizeClip : Int = 16843983

/// Docs: <https://developer.android.com/reference/android/R.attr#resizeMode>
pub const R_attr_resizeMode : Int = 16843619

/// Docs: <https://developer.android.com/reference/android/R.attr#resizeable>
pub const R_attr_resizeable : Int = 16843405

/// Docs: <https://developer.android.com/reference/android/R.attr#resizeableActivity>
pub const R_attr_resizeableActivity : Int = 16844022

/// Docs: <https://developer.android.com/reference/android/R.attr#resource>
pub const R_attr_resource : Int = 16842789

/// Docs: <https://developer.android.com/reference/android/R.attr#resourcesMap>
pub const R_attr_resourcesMap : Int = 16844297

/// Docs: <https://developer.android.com/reference/android/R.attr#restoreAnyVersion>
pub const R_attr_restoreAnyVersion : Int = 16843450

/// Docs: <https://developer.android.com/reference/android/R.attr#restoreNeedsApplication>
pub const R_attr_restoreNeedsApplication : Int = 16843421

/// Docs: <https://developer.android.com/reference/android/R.attr#restrictedAccountType>
pub const R_attr_restrictedAccountType : Int = 16843733

/// Docs: <https://developer.android.com/reference/android/R.attr#restrictionType>
pub const R_attr_restrictionType : Int = 16843923

/// Docs: <https://developer.android.com/reference/android/R.attr#resumeWhilePausing>
pub const R_attr_resumeWhilePausing : Int = 16843954

/// Docs: <https://developer.android.com/reference/android/R.attr#reversible>
pub const R_attr_reversible : Int = 16843851

/// Docs: <https://developer.android.com/reference/android/R.attr#revisionCode>
pub const R_attr_revisionCode : Int = 16843989

/// Docs: <https://developer.android.com/reference/android/R.attr#right>
pub const R_attr_right : Int = 16843183

/// Docs: <https://developer.android.com/reference/android/R.attr#ringtonePreferenceStyle>
pub const R_attr_ringtonePreferenceStyle : Int = 16842899

/// Docs: <https://developer.android.com/reference/android/R.attr#ringtoneType>
pub const R_attr_ringtoneType : Int = 16843257

/// Docs: <https://developer.android.com/reference/android/R.attr#rollbackDataPolicy>
pub const R_attr_rollbackDataPolicy : Int = 16844311

/// Docs: <https://developer.android.com/reference/android/R.attr#rotation>
pub const R_attr_rotation : Int = 16843558

/// Docs: <https://developer.android.com/reference/android/R.attr#rotationAnimation>
pub const R_attr_rotationAnimation : Int = 16844090

/// Docs: <https://developer.android.com/reference/android/R.attr#rotationX>
pub const R_attr_rotationX : Int = 16843559

/// Docs: <https://developer.android.com/reference/android/R.attr#rotationY>
pub const R_attr_rotationY : Int = 16843560

/// Docs: <https://developer.android.com/reference/android/R.attr#roundIcon>
pub const R_attr_roundIcon : Int = 16844076

/// Docs: <https://developer.android.com/reference/android/R.attr#rowCount>
pub const R_attr_rowCount : Int = 16843637

/// Docs: <https://developer.android.com/reference/android/R.attr#rowDelay>
pub const R_attr_rowDelay : Int = 16843216

/// Docs: <https://developer.android.com/reference/android/R.attr#rowEdgeFlags>
pub const R_attr_rowEdgeFlags : Int = 16843329

/// Docs: <https://developer.android.com/reference/android/R.attr#rowHeight>
pub const R_attr_rowHeight : Int = 16843058

/// Docs: <https://developer.android.com/reference/android/R.attr#rowOrderPreserved>
pub const R_attr_rowOrderPreserved : Int = 16843638

/// Docs: <https://developer.android.com/reference/android/R.attr#saveEnabled>
pub const R_attr_saveEnabled : Int = 16842983

/// Docs: <https://developer.android.com/reference/android/R.attr#scaleGravity>
pub const R_attr_scaleGravity : Int = 16843262

/// Docs: <https://developer.android.com/reference/android/R.attr#scaleHeight>
pub const R_attr_scaleHeight : Int = 16843261

/// Docs: <https://developer.android.com/reference/android/R.attr#scaleType>
pub const R_attr_scaleType : Int = 16843037

/// Docs: <https://developer.android.com/reference/android/R.attr#scaleWidth>
pub const R_attr_scaleWidth : Int = 16843260

/// Docs: <https://developer.android.com/reference/android/R.attr#scaleX>
pub const R_attr_scaleX : Int = 16843556

/// Docs: <https://developer.android.com/reference/android/R.attr#scaleY>
pub const R_attr_scaleY : Int = 16843557

/// Docs: <https://developer.android.com/reference/android/R.attr#scheme>
pub const R_attr_scheme : Int = 16842791

/// Docs: <https://developer.android.com/reference/android/R.attr#screenDensity>
pub const R_attr_screenDensity : Int = 16843467

/// Docs: <https://developer.android.com/reference/android/R.attr#screenOrientation>
pub const R_attr_screenOrientation : Int = 16842782

/// Docs: <https://developer.android.com/reference/android/R.attr#screenReaderFocusable>
pub const R_attr_screenReaderFocusable : Int = 16844148

/// Docs: <https://developer.android.com/reference/android/R.attr#screenSize>
pub const R_attr_screenSize : Int = 16843466

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollHorizontally>
pub const R_attr_scrollHorizontally : Int = 16843099

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollIndicators>
pub const R_attr_scrollIndicators : Int = 16844006

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollViewStyle>
pub const R_attr_scrollViewStyle : Int = 16842880

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollX>
pub const R_attr_scrollX : Int = 16842962

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollY>
pub const R_attr_scrollY : Int = 16842963

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarAlwaysDrawHorizontalTrack>
pub const R_attr_scrollbarAlwaysDrawHorizontalTrack : Int = 16842856

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarAlwaysDrawVerticalTrack>
pub const R_attr_scrollbarAlwaysDrawVerticalTrack : Int = 16842857

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarDefaultDelayBeforeFade>
pub const R_attr_scrollbarDefaultDelayBeforeFade : Int = 16843433

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarFadeDuration>
pub const R_attr_scrollbarFadeDuration : Int = 16843432

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarSize>
pub const R_attr_scrollbarSize : Int = 16842851

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarStyle>
pub const R_attr_scrollbarStyle : Int = 16842879

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarThumbHorizontal>
pub const R_attr_scrollbarThumbHorizontal : Int = 16842852

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarThumbVertical>
pub const R_attr_scrollbarThumbVertical : Int = 16842853

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarTrackHorizontal>
pub const R_attr_scrollbarTrackHorizontal : Int = 16842854

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarTrackVertical>
pub const R_attr_scrollbarTrackVertical : Int = 16842855

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbars>
pub const R_attr_scrollbars : Int = 16842974

/// Docs: <https://developer.android.com/reference/android/R.attr#scrollingCache>
pub const R_attr_scrollingCache : Int = 16843006

/// Docs: <https://developer.android.com/reference/android/R.attr#searchButtonText>
pub const R_attr_searchButtonText : Int = 16843269

/// Docs: <https://developer.android.com/reference/android/R.attr#searchHintIcon>
pub const R_attr_searchHintIcon : Int = 16843988

/// Docs: <https://developer.android.com/reference/android/R.attr#searchIcon>
pub const R_attr_searchIcon : Int = 16843907

/// Docs: <https://developer.android.com/reference/android/R.attr#searchMode>
pub const R_attr_searchMode : Int = 16843221

/// Docs: <https://developer.android.com/reference/android/R.attr#searchResultHighlightColor>
pub const R_attr_searchResultHighlightColor : Int = 16844418

/// Docs: <https://developer.android.com/reference/android/R.attr#searchSettingsDescription>
pub const R_attr_searchSettingsDescription : Int = 16843402

/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestAuthority>
pub const R_attr_searchSuggestAuthority : Int = 16843222

/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestIntentAction>
pub const R_attr_searchSuggestIntentAction : Int = 16843225

/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestIntentData>
pub const R_attr_searchSuggestIntentData : Int = 16843226

/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestPath>
pub const R_attr_searchSuggestPath : Int = 16843223

/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestSelection>
pub const R_attr_searchSuggestSelection : Int = 16843224

/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestThreshold>
pub const R_attr_searchSuggestThreshold : Int = 16843373

/// Docs: <https://developer.android.com/reference/android/R.attr#searchViewStyle>
pub const R_attr_searchViewStyle : Int = 16843904

/// Docs: <https://developer.android.com/reference/android/R.attr#secondaryContentAlpha>
pub const R_attr_secondaryContentAlpha : Int = 16844115

/// Docs: <https://developer.android.com/reference/android/R.attr#secondaryProgress>
pub const R_attr_secondaryProgress : Int = 16843064

/// Docs: <https://developer.android.com/reference/android/R.attr#secondaryProgressTint>
pub const R_attr_secondaryProgressTint : Int = 16843879

/// Docs: <https://developer.android.com/reference/android/R.attr#secondaryProgressTintMode>
pub const R_attr_secondaryProgressTintMode : Int = 16843880

/// Docs: <https://developer.android.com/reference/android/R.attr#secureElementName>
pub const R_attr_secureElementName : Int = 16844290

/// Docs: <https://developer.android.com/reference/android/R.attr#seekBarStyle>
pub const R_attr_seekBarStyle : Int = 16842875

/// Docs: <https://developer.android.com/reference/android/R.attr#segmentedButtonStyle>
pub const R_attr_segmentedButtonStyle : Int = 16843568

/// Docs: <https://developer.android.com/reference/android/R.attr#selectAllOnFocus>
pub const R_attr_selectAllOnFocus : Int = 16843102

/// Docs: <https://developer.android.com/reference/android/R.attr#selectable>
pub const R_attr_selectable : Int = 16843238

/// Docs: <https://developer.android.com/reference/android/R.attr#selectableAsDefault>
pub const R_attr_selectableAsDefault : Int = 16844352

/// Docs: <https://developer.android.com/reference/android/R.attr#selectableItemBackground>
pub const R_attr_selectableItemBackground : Int = 16843534

/// Docs: <https://developer.android.com/reference/android/R.attr#selectableItemBackgroundBorderless>
pub const R_attr_selectableItemBackgroundBorderless : Int = 16843868

/// Docs: <https://developer.android.com/reference/android/R.attr#selectedDateVerticalBar>
pub const R_attr_selectedDateVerticalBar : Int = 16843591

/// Docs: <https://developer.android.com/reference/android/R.attr#selectedWeekBackgroundColor>
pub const R_attr_selectedWeekBackgroundColor : Int = 16843586

/// Docs: <https://developer.android.com/reference/android/R.attr#selectionDividerHeight>
pub const R_attr_selectionDividerHeight : Int = 16844184

/// Docs: <https://developer.android.com/reference/android/R.attr#sessionService>
pub const R_attr_sessionService : Int = 16843837

/// Docs: <https://developer.android.com/reference/android/R.attr#settingsActivity>
pub const R_attr_settingsActivity : Int = 16843301

/// Docs: <https://developer.android.com/reference/android/R.attr#settingsSliceUri>
pub const R_attr_settingsSliceUri : Int = 16844179

/// Docs: <https://developer.android.com/reference/android/R.attr#settingsSubtitle>
pub const R_attr_settingsSubtitle : Int = 16844422

/// Docs: <https://developer.android.com/reference/android/R.attr#setupActivity>
pub const R_attr_setupActivity : Int = 16843766

/// Docs: <https://developer.android.com/reference/android/R.attr#shadowColor>
pub const R_attr_shadowColor : Int = 16843105

/// Docs: <https://developer.android.com/reference/android/R.attr#shadowDx>
pub const R_attr_shadowDx : Int = 16843106

/// Docs: <https://developer.android.com/reference/android/R.attr#shadowDy>
pub const R_attr_shadowDy : Int = 16843107

/// Docs: <https://developer.android.com/reference/android/R.attr#shadowRadius>
pub const R_attr_shadowRadius : Int = 16843108

/// Docs: <https://developer.android.com/reference/android/R.attr#shape>
pub const R_attr_shape : Int = 16843162

/// Docs: <https://developer.android.com/reference/android/R.attr#shareInterpolator>
pub const R_attr_shareInterpolator : Int = 16843195

/// Docs: <https://developer.android.com/reference/android/R.attr#sharedUserId>
pub const R_attr_sharedUserId : Int = 16842763

/// Docs: <https://developer.android.com/reference/android/R.attr#sharedUserLabel>
pub const R_attr_sharedUserLabel : Int = 16843361

/// Docs: <https://developer.android.com/reference/android/R.attr#sharedUserMaxSdkVersion>
pub const R_attr_sharedUserMaxSdkVersion : Int = 16844365

/// Docs: <https://developer.android.com/reference/android/R.attr#shell>
pub const R_attr_shell : Int = 16844180

/// Docs: <https://developer.android.com/reference/android/R.attr#shiftDrawingOffsetForStartOverhang>
pub const R_attr_shiftDrawingOffsetForStartOverhang : Int = 16844450

/// Docs: <https://developer.android.com/reference/android/R.attr#shortcutDisabledMessage>
pub const R_attr_shortcutDisabledMessage : Int = 16844075

/// Docs: <https://developer.android.com/reference/android/R.attr#shortcutId>
pub const R_attr_shortcutId : Int = 16844072

/// Docs: <https://developer.android.com/reference/android/R.attr#shortcutLongLabel>
pub const R_attr_shortcutLongLabel : Int = 16844074

/// Docs: <https://developer.android.com/reference/android/R.attr#shortcutShortLabel>
pub const R_attr_shortcutShortLabel : Int = 16844073

/// Docs: <https://developer.android.com/reference/android/R.attr#shouldDefaultToObserveMode>
pub const R_attr_shouldDefaultToObserveMode : Int = 16844448

/// Docs: <https://developer.android.com/reference/android/R.attr#shouldDisableView>
pub const R_attr_shouldDisableView : Int = 16843246

/// Docs: <https://developer.android.com/reference/android/R.attr#shouldUseDefaultUnfoldTransition>
pub const R_attr_shouldUseDefaultUnfoldTransition : Int = 16844364

/// Docs: <https://developer.android.com/reference/android/R.attr#showAsAction>
pub const R_attr_showAsAction : Int = 16843481

/// Docs: <https://developer.android.com/reference/android/R.attr#showBackdrop>
pub const R_attr_showBackdrop : Int = 16844380

/// Docs: <https://developer.android.com/reference/android/R.attr#showClockAndComplications>
pub const R_attr_showClockAndComplications : Int = 16844372

/// Docs: <https://developer.android.com/reference/android/R.attr#showDefault>
pub const R_attr_showDefault : Int = 16843258

/// Docs: <https://developer.android.com/reference/android/R.attr#showDividers>
pub const R_attr_showDividers : Int = 16843561

/// Docs: <https://developer.android.com/reference/android/R.attr#showForAllUsers>
pub const R_attr_showForAllUsers : Int = 16844015

/// Docs: <https://developer.android.com/reference/android/R.attr#showInInputMethodPicker>
pub const R_attr_showInInputMethodPicker : Int = 16844360

/// Docs: <https://developer.android.com/reference/android/R.attr#showMetadataInPreview>
pub const R_attr_showMetadataInPreview : Int = 16844079

/// Docs: <https://developer.android.com/reference/android/R.attr#showOnLockScreen>
pub const R_attr_showOnLockScreen : Int = 16843721

/// Docs: <https://developer.android.com/reference/android/R.attr#showSilent>
pub const R_attr_showSilent : Int = 16843259

/// Docs: <https://developer.android.com/reference/android/R.attr#showText>
pub const R_attr_showText : Int = 16843949

/// Docs: <https://developer.android.com/reference/android/R.attr#showWeekNumber>
pub const R_attr_showWeekNumber : Int = 16843582

/// Docs: <https://developer.android.com/reference/android/R.attr#showWhenLocked>
pub const R_attr_showWhenLocked : Int = 16844137

/// Docs: <https://developer.android.com/reference/android/R.attr#shownWeekCount>
pub const R_attr_shownWeekCount : Int = 16843585

/// Docs: <https://developer.android.com/reference/android/R.attr#shrinkColumns>
pub const R_attr_shrinkColumns : Int = 16843082

/// Docs: <https://developer.android.com/reference/android/R.attr#singleLine>
pub const R_attr_singleLine : Int = 16843101

/// Docs: <https://developer.android.com/reference/android/R.attr#singleLineTitle>
pub const R_attr_singleLineTitle : Int = 16844124

/// Docs: <https://developer.android.com/reference/android/R.attr#singleUser>
pub const R_attr_singleUser : Int = 16843711

/// Docs: <https://developer.android.com/reference/android/R.attr#slideEdge>
pub const R_attr_slideEdge : Int = 16843824

/// Docs: <https://developer.android.com/reference/android/R.attr#smallIcon>
pub const R_attr_smallIcon : Int = 16843422

/// Docs: <https://developer.android.com/reference/android/R.attr#smallScreens>
pub const R_attr_smallScreens : Int = 16843396

/// Docs: <https://developer.android.com/reference/android/R.attr#smoothScrollbar>
pub const R_attr_smoothScrollbar : Int = 16843313

/// Docs: <https://developer.android.com/reference/android/R.attr#soundEffectsEnabled>
pub const R_attr_soundEffectsEnabled : Int = 16843285

/// Docs: <https://developer.android.com/reference/android/R.attr#spacing>
pub const R_attr_spacing : Int = 16843027

/// Docs: <https://developer.android.com/reference/android/R.attr#spinnerDropDownItemStyle>
pub const R_attr_spinnerDropDownItemStyle : Int = 16842887

/// Docs: <https://developer.android.com/reference/android/R.attr#spinnerItemStyle>
pub const R_attr_spinnerItemStyle : Int = 16842889

/// Docs: <https://developer.android.com/reference/android/R.attr#spinnerMode>
pub const R_attr_spinnerMode : Int = 16843505

/// Docs: <https://developer.android.com/reference/android/R.attr#spinnerStyle>
pub const R_attr_spinnerStyle : Int = 16842881

/// Docs: <https://developer.android.com/reference/android/R.attr#spinnersShown>
pub const R_attr_spinnersShown : Int = 16843595

/// Docs: <https://developer.android.com/reference/android/R.attr#splashScreenTheme>
pub const R_attr_splashScreenTheme : Int = 16844337

/// Docs: <https://developer.android.com/reference/android/R.attr#splitMotionEvents>
pub const R_attr_splitMotionEvents : Int = 16843503

/// Docs: <https://developer.android.com/reference/android/R.attr#splitName>
pub const R_attr_splitName : Int = 16844105

/// Docs: <https://developer.android.com/reference/android/R.attr#splitTrack>
pub const R_attr_splitTrack : Int = 16843852

/// Docs: <https://developer.android.com/reference/android/R.attr#splitTypes>
pub const R_attr_splitTypes : Int = 16844367

/// Docs: <https://developer.android.com/reference/android/R.attr#spotShadowAlpha>
pub const R_attr_spotShadowAlpha : Int = 16843967

/// Docs: <https://developer.android.com/reference/android/R.attr#src>
pub const R_attr_src : Int = 16843033

/// Docs: <https://developer.android.com/reference/android/R.attr#ssp>
pub const R_attr_ssp : Int = 16843747

/// Docs: <https://developer.android.com/reference/android/R.attr#sspAdvancedPattern>
pub const R_attr_sspAdvancedPattern : Int = 16844321

/// Docs: <https://developer.android.com/reference/android/R.attr#sspPattern>
pub const R_attr_sspPattern : Int = 16843749

/// Docs: <https://developer.android.com/reference/android/R.attr#sspPrefix>
pub const R_attr_sspPrefix : Int = 16843748

/// Docs: <https://developer.android.com/reference/android/R.attr#sspSuffix>
pub const R_attr_sspSuffix : Int = 16844319

/// Docs: <https://developer.android.com/reference/android/R.attr#stackFromBottom>
pub const R_attr_stackFromBottom : Int = 16843005

/// Docs: <https://developer.android.com/reference/android/R.attr#stackViewStyle>
pub const R_attr_stackViewStyle : Int = 16843838

/// Docs: <https://developer.android.com/reference/android/R.attr#starStyle>
pub const R_attr_starStyle : Int = 16842882

/// Docs: <https://developer.android.com/reference/android/R.attr#start>
pub const R_attr_start : Int = 16843995

/// Docs: <https://developer.android.com/reference/android/R.attr#startColor>
pub const R_attr_startColor : Int = 16843165

/// Docs: <https://developer.android.com/reference/android/R.attr#startDelay>
pub const R_attr_startDelay : Int = 16843746

/// Docs: <https://developer.android.com/reference/android/R.attr#startOffset>
pub const R_attr_startOffset : Int = 16843198

/// Docs: <https://developer.android.com/reference/android/R.attr#startX>
pub const R_attr_startX : Int = 16844048

/// Docs: <https://developer.android.com/reference/android/R.attr#startY>
pub const R_attr_startY : Int = 16844049

/// Docs: <https://developer.android.com/reference/android/R.attr#startYear>
pub const R_attr_startYear : Int = 16843132

/// Docs: <https://developer.android.com/reference/android/R.attr#stateListAnimator>
pub const R_attr_stateListAnimator : Int = 16843848

/// Docs: <https://developer.android.com/reference/android/R.attr#stateNotNeeded>
pub const R_attr_stateNotNeeded : Int = 16842774

/// Docs: <https://developer.android.com/reference/android/R.attr#state_above_anchor>
pub const R_attr_state_above_anchor : Int = 16842922

/// Docs: <https://developer.android.com/reference/android/R.attr#state_accelerated>
pub const R_attr_state_accelerated : Int = 16843547

/// Docs: <https://developer.android.com/reference/android/R.attr#state_activated>
pub const R_attr_state_activated : Int = 16843518

/// Docs: <https://developer.android.com/reference/android/R.attr#state_active>
pub const R_attr_state_active : Int = 16842914

/// Docs: <https://developer.android.com/reference/android/R.attr#state_checkable>
pub const R_attr_state_checkable : Int = 16842911

/// Docs: <https://developer.android.com/reference/android/R.attr#state_checked>
pub const R_attr_state_checked : Int = 16842912

/// Docs: <https://developer.android.com/reference/android/R.attr#state_drag_can_accept>
pub const R_attr_state_drag_can_accept : Int = 16843624

/// Docs: <https://developer.android.com/reference/android/R.attr#state_drag_hovered>
pub const R_attr_state_drag_hovered : Int = 16843625

/// Docs: <https://developer.android.com/reference/android/R.attr#state_empty>
pub const R_attr_state_empty : Int = 16842921

/// Docs: <https://developer.android.com/reference/android/R.attr#state_enabled>
pub const R_attr_state_enabled : Int = 16842910

/// Docs: <https://developer.android.com/reference/android/R.attr#state_expanded>
pub const R_attr_state_expanded : Int = 16842920

/// Docs: <https://developer.android.com/reference/android/R.attr#state_first>
pub const R_attr_state_first : Int = 16842916

/// Docs: <https://developer.android.com/reference/android/R.attr#state_focused>
pub const R_attr_state_focused : Int = 16842908

/// Docs: <https://developer.android.com/reference/android/R.attr#state_hovered>
pub const R_attr_state_hovered : Int = 16843623

/// Docs: <https://developer.android.com/reference/android/R.attr#state_last>
pub const R_attr_state_last : Int = 16842918

/// Docs: <https://developer.android.com/reference/android/R.attr#state_long_pressable>
pub const R_attr_state_long_pressable : Int = 16843324

/// Docs: <https://developer.android.com/reference/android/R.attr#state_middle>
pub const R_attr_state_middle : Int = 16842917

/// Docs: <https://developer.android.com/reference/android/R.attr#state_multiline>
pub const R_attr_state_multiline : Int = 16843597

/// Docs: <https://developer.android.com/reference/android/R.attr#state_pressed>
pub const R_attr_state_pressed : Int = 16842919

/// Docs: <https://developer.android.com/reference/android/R.attr#state_selected>
pub const R_attr_state_selected : Int = 16842913

/// Docs: <https://developer.android.com/reference/android/R.attr#state_single>
pub const R_attr_state_single : Int = 16842915

/// Docs: <https://developer.android.com/reference/android/R.attr#state_window_focused>
pub const R_attr_state_window_focused : Int = 16842909

/// Docs: <https://developer.android.com/reference/android/R.attr#staticWallpaperPreview>
pub const R_attr_staticWallpaperPreview : Int = 16843569

/// Docs: <https://developer.android.com/reference/android/R.attr#statusBarColor>
pub const R_attr_statusBarColor : Int = 16843857

/// Docs: <https://developer.android.com/reference/android/R.attr#stepSize>
pub const R_attr_stepSize : Int = 16843078

/// Docs: <https://developer.android.com/reference/android/R.attr#stopWithTask>
pub const R_attr_stopWithTask : Int = 16843626

/// Docs: <https://developer.android.com/reference/android/R.attr#streamType>
pub const R_attr_streamType : Int = 16843273

/// Docs: <https://developer.android.com/reference/android/R.attr#stretchColumns>
pub const R_attr_stretchColumns : Int = 16843081

/// Docs: <https://developer.android.com/reference/android/R.attr#stretchMode>
pub const R_attr_stretchMode : Int = 16843030

/// Docs: <https://developer.android.com/reference/android/R.attr#strokeAlpha>
pub const R_attr_strokeAlpha : Int = 16843979

/// Docs: <https://developer.android.com/reference/android/R.attr#strokeColor>
pub const R_attr_strokeColor : Int = 16843782

/// Docs: <https://developer.android.com/reference/android/R.attr#strokeLineCap>
pub const R_attr_strokeLineCap : Int = 16843787

/// Docs: <https://developer.android.com/reference/android/R.attr#strokeLineJoin>
pub const R_attr_strokeLineJoin : Int = 16843788

/// Docs: <https://developer.android.com/reference/android/R.attr#strokeMiterLimit>
pub const R_attr_strokeMiterLimit : Int = 16843789

/// Docs: <https://developer.android.com/reference/android/R.attr#strokeWidth>
pub const R_attr_strokeWidth : Int = 16843783

/// Docs: <https://developer.android.com/reference/android/R.attr#stylusHandwritingSettingsActivity>
pub const R_attr_stylusHandwritingSettingsActivity : Int = 16844420

/// Docs: <https://developer.android.com/reference/android/R.attr#subMenuArrow>
pub const R_attr_subMenuArrow : Int = 16844019

/// Docs: <https://developer.android.com/reference/android/R.attr#submitBackground>
pub const R_attr_submitBackground : Int = 16843912

/// Docs: <https://developer.android.com/reference/android/R.attr#subtitle>
pub const R_attr_subtitle : Int = 16843473

/// Docs: <https://developer.android.com/reference/android/R.attr#subtitleTextAppearance>
pub const R_attr_subtitleTextAppearance : Int = 16843823

/// Docs: <https://developer.android.com/reference/android/R.attr#subtitleTextColor>
pub const R_attr_subtitleTextColor : Int = 16844004

/// Docs: <https://developer.android.com/reference/android/R.attr#subtitleTextStyle>
pub const R_attr_subtitleTextStyle : Int = 16843513

/// Docs: <https://developer.android.com/reference/android/R.attr#subtypeExtraValue>
pub const R_attr_subtypeExtraValue : Int = 16843674

/// Docs: <https://developer.android.com/reference/android/R.attr#subtypeId>
pub const R_attr_subtypeId : Int = 16843713

/// Docs: <https://developer.android.com/reference/android/R.attr#subtypeLocale>
pub const R_attr_subtypeLocale : Int = 16843673

/// Docs: <https://developer.android.com/reference/android/R.attr#suggestActionMsg>
pub const R_attr_suggestActionMsg : Int = 16843228

/// Docs: <https://developer.android.com/reference/android/R.attr#suggestActionMsgColumn>
pub const R_attr_suggestActionMsgColumn : Int = 16843229

/// Docs: <https://developer.android.com/reference/android/R.attr#suggestionRowLayout>
pub const R_attr_suggestionRowLayout : Int = 16843910

/// Docs: <https://developer.android.com/reference/android/R.attr#summary>
pub const R_attr_summary : Int = 16843241

/// Docs: <https://developer.android.com/reference/android/R.attr#summaryColumn>
pub const R_attr_summaryColumn : Int = 16843426

/// Docs: <https://developer.android.com/reference/android/R.attr#summaryOff>
pub const R_attr_summaryOff : Int = 16843248

/// Docs: <https://developer.android.com/reference/android/R.attr#summaryOn>
pub const R_attr_summaryOn : Int = 16843247

/// Docs: <https://developer.android.com/reference/android/R.attr#supportedTypes>
pub const R_attr_supportedTypes : Int = 16844369

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsAssist>
pub const R_attr_supportsAssist : Int = 16844016

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsBatteryGameMode>
pub const R_attr_supportsBatteryGameMode : Int = 16844374

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsConnectionlessStylusHandwriting>
pub const R_attr_supportsConnectionlessStylusHandwriting : Int = 16844447

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsInlineSuggestions>
pub const R_attr_supportsInlineSuggestions : Int = 16844301

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsInlineSuggestionsWithTouchExploration>
pub const R_attr_supportsInlineSuggestionsWithTouchExploration : Int = 16844397

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsLaunchVoiceAssistFromKeyguard>
pub const R_attr_supportsLaunchVoiceAssistFromKeyguard : Int = 16844017

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsLocalInteraction>
pub const R_attr_supportsLocalInteraction : Int = 16844047

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsMultipleDisplays>
pub const R_attr_supportsMultipleDisplays : Int = 16844182

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsPerformanceGameMode>
pub const R_attr_supportsPerformanceGameMode : Int = 16844375

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsPictureInPicture>
pub const R_attr_supportsPictureInPicture : Int = 16844023

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsRtl>
pub const R_attr_supportsRtl : Int = 16843695

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsStylusHandwriting>
pub const R_attr_supportsStylusHandwriting : Int = 16844371

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsSwitchingToNextInputMethod>
pub const R_attr_supportsSwitchingToNextInputMethod : Int = 16843755

/// Docs: <https://developer.android.com/reference/android/R.attr#supportsUploading>
pub const R_attr_supportsUploading : Int = 16843419

/// Docs: <https://developer.android.com/reference/android/R.attr#suppressesSpellChecker>
pub const R_attr_suppressesSpellChecker : Int = 16844355

/// Docs: <https://developer.android.com/reference/android/R.attr#switchMinWidth>
pub const R_attr_switchMinWidth : Int = 16843632

/// Docs: <https://developer.android.com/reference/android/R.attr#switchPadding>
pub const R_attr_switchPadding : Int = 16843633

/// Docs: <https://developer.android.com/reference/android/R.attr#switchPreferenceStyle>
pub const R_attr_switchPreferenceStyle : Int = 16843629

/// Docs: <https://developer.android.com/reference/android/R.attr#switchStyle>
pub const R_attr_switchStyle : Int = 16843839

/// Docs: <https://developer.android.com/reference/android/R.attr#switchTextAppearance>
pub const R_attr_switchTextAppearance : Int = 16843630

/// Docs: <https://developer.android.com/reference/android/R.attr#switchTextOff>
pub const R_attr_switchTextOff : Int = 16843628

/// Docs: <https://developer.android.com/reference/android/R.attr#switchTextOn>
pub const R_attr_switchTextOn : Int = 16843627

/// Docs: <https://developer.android.com/reference/android/R.attr#syncable>
pub const R_attr_syncable : Int = 16842777

/// Docs: <https://developer.android.com/reference/android/R.attr#systemUserOnly>
pub const R_attr_systemUserOnly : Int = 16844429

/// Docs: <https://developer.android.com/reference/android/R.attr#tabStripEnabled>
pub const R_attr_tabStripEnabled : Int = 16843453

/// Docs: <https://developer.android.com/reference/android/R.attr#tabStripLeft>
pub const R_attr_tabStripLeft : Int = 16843451

/// Docs: <https://developer.android.com/reference/android/R.attr#tabStripRight>
pub const R_attr_tabStripRight : Int = 16843452

/// Docs: <https://developer.android.com/reference/android/R.attr#tabWidgetStyle>
pub const R_attr_tabWidgetStyle : Int = 16842883

/// Docs: <https://developer.android.com/reference/android/R.attr#tag>
pub const R_attr_tag : Int = 16842961

/// Docs: <https://developer.android.com/reference/android/R.attr#targetActivity>
pub const R_attr_targetActivity : Int = 16843266

/// Docs: <https://developer.android.com/reference/android/R.attr#targetCellHeight>
pub const R_attr_targetCellHeight : Int = 16844341

/// Docs: <https://developer.android.com/reference/android/R.attr#targetCellWidth>
pub const R_attr_targetCellWidth : Int = 16844340

/// Docs: <https://developer.android.com/reference/android/R.attr#targetClass>
pub const R_attr_targetClass : Int = 16842799

/// Docs: <https://developer.android.com/reference/android/R.attr#targetDescriptions>
pub const R_attr_targetDescriptions : Int = 16843680

/// Docs: <https://developer.android.com/reference/android/R.attr#targetId>
pub const R_attr_targetId : Int = 16843740

/// Docs: <https://developer.android.com/reference/android/R.attr#targetName>
pub const R_attr_targetName : Int = 16843853

/// Docs: <https://developer.android.com/reference/android/R.attr#targetPackage>
pub const R_attr_targetPackage : Int = 16842785

/// Docs: <https://developer.android.com/reference/android/R.attr#targetProcesses>
pub const R_attr_targetProcesses : Int = 16844097

/// Docs: <https://developer.android.com/reference/android/R.attr#targetSandboxVersion>
pub const R_attr_targetSandboxVersion : Int = 16844108

/// Docs: <https://developer.android.com/reference/android/R.attr#targetSdkVersion>
pub const R_attr_targetSdkVersion : Int = 16843376

/// Docs: <https://developer.android.com/reference/android/R.attr#taskAffinity>
pub const R_attr_taskAffinity : Int = 16842770

/// Docs: <https://developer.android.com/reference/android/R.attr#taskCloseEnterAnimation>
pub const R_attr_taskCloseEnterAnimation : Int = 16842942

/// Docs: <https://developer.android.com/reference/android/R.attr#taskCloseExitAnimation>
pub const R_attr_taskCloseExitAnimation : Int = 16842943

/// Docs: <https://developer.android.com/reference/android/R.attr#taskOpenEnterAnimation>
pub const R_attr_taskOpenEnterAnimation : Int = 16842940

/// Docs: <https://developer.android.com/reference/android/R.attr#taskOpenExitAnimation>
pub const R_attr_taskOpenExitAnimation : Int = 16842941

/// Docs: <https://developer.android.com/reference/android/R.attr#taskToBackEnterAnimation>
pub const R_attr_taskToBackEnterAnimation : Int = 16842946

/// Docs: <https://developer.android.com/reference/android/R.attr#taskToBackExitAnimation>
pub const R_attr_taskToBackExitAnimation : Int = 16842947

/// Docs: <https://developer.android.com/reference/android/R.attr#taskToFrontEnterAnimation>
pub const R_attr_taskToFrontEnterAnimation : Int = 16842944

/// Docs: <https://developer.android.com/reference/android/R.attr#taskToFrontExitAnimation>
pub const R_attr_taskToFrontExitAnimation : Int = 16842945

/// Docs: <https://developer.android.com/reference/android/R.attr#tension>
pub const R_attr_tension : Int = 16843370

/// Docs: <https://developer.android.com/reference/android/R.attr#testOnly>
pub const R_attr_testOnly : Int = 16843378

/// Docs: <https://developer.android.com/reference/android/R.attr#text>
pub const R_attr_text : Int = 16843087

/// Docs: <https://developer.android.com/reference/android/R.attr#textAlignment>
pub const R_attr_textAlignment : Int = 16843697

/// Docs: <https://developer.android.com/reference/android/R.attr#textAllCaps>
pub const R_attr_textAllCaps : Int = 16843660

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearance>
pub const R_attr_textAppearance : Int = 16842804

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceButton>
pub const R_attr_textAppearanceButton : Int = 16843271

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceInverse>
pub const R_attr_textAppearanceInverse : Int = 16842805

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceLarge>
pub const R_attr_textAppearanceLarge : Int = 16842816

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceLargeInverse>
pub const R_attr_textAppearanceLargeInverse : Int = 16842819

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceLargePopupMenu>
pub const R_attr_textAppearanceLargePopupMenu : Int = 16843521

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceListItem>
pub const R_attr_textAppearanceListItem : Int = 16843678

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceListItemSecondary>
pub const R_attr_textAppearanceListItemSecondary : Int = 16843826

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceListItemSmall>
pub const R_attr_textAppearanceListItemSmall : Int = 16843679

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceMedium>
pub const R_attr_textAppearanceMedium : Int = 16842817

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceMediumInverse>
pub const R_attr_textAppearanceMediumInverse : Int = 16842820

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearancePopupMenuHeader>
pub const R_attr_textAppearancePopupMenuHeader : Int = 16844034

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSearchResultSubtitle>
pub const R_attr_textAppearanceSearchResultSubtitle : Int = 16843424

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSearchResultTitle>
pub const R_attr_textAppearanceSearchResultTitle : Int = 16843425

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSmall>
pub const R_attr_textAppearanceSmall : Int = 16842818

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSmallInverse>
pub const R_attr_textAppearanceSmallInverse : Int = 16842821

/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSmallPopupMenu>
pub const R_attr_textAppearanceSmallPopupMenu : Int = 16843522

/// Docs: <https://developer.android.com/reference/android/R.attr#textCheckMark>
pub const R_attr_textCheckMark : Int = 16842822

/// Docs: <https://developer.android.com/reference/android/R.attr#textCheckMarkInverse>
pub const R_attr_textCheckMarkInverse : Int = 16842823

/// Docs: <https://developer.android.com/reference/android/R.attr#textColor>
pub const R_attr_textColor : Int = 16842904

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorAlertDialogListItem>
pub const R_attr_textColorAlertDialogListItem : Int = 16843526

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorHighlight>
pub const R_attr_textColorHighlight : Int = 16842905

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorHighlightInverse>
pub const R_attr_textColorHighlightInverse : Int = 16843599

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorHint>
pub const R_attr_textColorHint : Int = 16842906

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorHintInverse>
pub const R_attr_textColorHintInverse : Int = 16842815

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorLink>
pub const R_attr_textColorLink : Int = 16842907

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorLinkInverse>
pub const R_attr_textColorLinkInverse : Int = 16843600

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimary>
pub const R_attr_textColorPrimary : Int = 16842806

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryDisableOnly>
pub const R_attr_textColorPrimaryDisableOnly : Int = 16842807

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryInverse>
pub const R_attr_textColorPrimaryInverse : Int = 16842809

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryInverseDisableOnly>
pub const R_attr_textColorPrimaryInverseDisableOnly : Int = 16843403

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryInverseNoDisable>
pub const R_attr_textColorPrimaryInverseNoDisable : Int = 16842813

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryNoDisable>
pub const R_attr_textColorPrimaryNoDisable : Int = 16842811

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorSecondary>
pub const R_attr_textColorSecondary : Int = 16842808

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorSecondaryInverse>
pub const R_attr_textColorSecondaryInverse : Int = 16842810

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorSecondaryInverseNoDisable>
pub const R_attr_textColorSecondaryInverseNoDisable : Int = 16842814

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorSecondaryNoDisable>
pub const R_attr_textColorSecondaryNoDisable : Int = 16842812

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorTertiary>
pub const R_attr_textColorTertiary : Int = 16843282

/// Docs: <https://developer.android.com/reference/android/R.attr#textColorTertiaryInverse>
pub const R_attr_textColorTertiaryInverse : Int = 16843283

/// Docs: <https://developer.android.com/reference/android/R.attr#textCursorDrawable>
pub const R_attr_textCursorDrawable : Int = 16843618

/// Docs: <https://developer.android.com/reference/android/R.attr#textDirection>
pub const R_attr_textDirection : Int = 16843696

/// Docs: <https://developer.android.com/reference/android/R.attr#textEditNoPasteWindowLayout>
pub const R_attr_textEditNoPasteWindowLayout : Int = 16843541

/// Docs: <https://developer.android.com/reference/android/R.attr#textEditPasteWindowLayout>
pub const R_attr_textEditPasteWindowLayout : Int = 16843540

/// Docs: <https://developer.android.com/reference/android/R.attr#textEditSideNoPasteWindowLayout>
pub const R_attr_textEditSideNoPasteWindowLayout : Int = 16843615

/// Docs: <https://developer.android.com/reference/android/R.attr#textEditSidePasteWindowLayout>
pub const R_attr_textEditSidePasteWindowLayout : Int = 16843614

/// Docs: <https://developer.android.com/reference/android/R.attr#textEditSuggestionItemLayout>
pub const R_attr_textEditSuggestionItemLayout : Int = 16843636

/// Docs: <https://developer.android.com/reference/android/R.attr#textFilterEnabled>
pub const R_attr_textFilterEnabled : Int = 16843007

/// Docs: <https://developer.android.com/reference/android/R.attr#textFontWeight>
pub const R_attr_textFontWeight : Int = 16844165

/// Docs: <https://developer.android.com/reference/android/R.attr#textIsSelectable>
pub const R_attr_textIsSelectable : Int = 16843542

/// Docs: <https://developer.android.com/reference/android/R.attr#textLocale>
pub const R_attr_textLocale : Int = 16844178

/// Docs: <https://developer.android.com/reference/android/R.attr#textOff>
pub const R_attr_textOff : Int = 16843045

/// Docs: <https://developer.android.com/reference/android/R.attr#textOn>
pub const R_attr_textOn : Int = 16843044

/// Docs: <https://developer.android.com/reference/android/R.attr#textScaleX>
pub const R_attr_textScaleX : Int = 16843089

/// Docs: <https://developer.android.com/reference/android/R.attr#textSelectHandle>
pub const R_attr_textSelectHandle : Int = 16843463

/// Docs: <https://developer.android.com/reference/android/R.attr#textSelectHandleLeft>
pub const R_attr_textSelectHandleLeft : Int = 16843461

/// Docs: <https://developer.android.com/reference/android/R.attr#textSelectHandleRight>
pub const R_attr_textSelectHandleRight : Int = 16843462

/// Docs: <https://developer.android.com/reference/android/R.attr#textSelectHandleWindowStyle>
pub const R_attr_textSelectHandleWindowStyle : Int = 16843464

/// Docs: <https://developer.android.com/reference/android/R.attr#textSize>
pub const R_attr_textSize : Int = 16842901

/// Docs: <https://developer.android.com/reference/android/R.attr#textStyle>
pub const R_attr_textStyle : Int = 16842903

/// Docs: <https://developer.android.com/reference/android/R.attr#textSuggestionsWindowStyle>
pub const R_attr_textSuggestionsWindowStyle : Int = 16843635

/// Docs: <https://developer.android.com/reference/android/R.attr#textViewStyle>
pub const R_attr_textViewStyle : Int = 16842884

/// Docs: <https://developer.android.com/reference/android/R.attr#theme>
pub const R_attr_theme : Int = 16842752

/// Docs: <https://developer.android.com/reference/android/R.attr#thickness>
pub const R_attr_thickness : Int = 16843360

/// Docs: <https://developer.android.com/reference/android/R.attr#thicknessRatio>
pub const R_attr_thicknessRatio : Int = 16843164

/// Docs: <https://developer.android.com/reference/android/R.attr#thumb>
pub const R_attr_thumb : Int = 16843074

/// Docs: <https://developer.android.com/reference/android/R.attr#thumbOffset>
pub const R_attr_thumbOffset : Int = 16843075

/// Docs: <https://developer.android.com/reference/android/R.attr#thumbPosition>
pub const R_attr_thumbPosition : Int = 16844005

/// Docs: <https://developer.android.com/reference/android/R.attr#thumbTextPadding>
pub const R_attr_thumbTextPadding : Int = 16843634

/// Docs: <https://developer.android.com/reference/android/R.attr#thumbTint>
pub const R_attr_thumbTint : Int = 16843889

/// Docs: <https://developer.android.com/reference/android/R.attr#thumbTintMode>
pub const R_attr_thumbTintMode : Int = 16843890

/// Docs: <https://developer.android.com/reference/android/R.attr#thumbnail>
pub const R_attr_thumbnail : Int = 16843429

/// Docs: <https://developer.android.com/reference/android/R.attr#tickMark>
pub const R_attr_tickMark : Int = 16844042

/// Docs: <https://developer.android.com/reference/android/R.attr#tickMarkTint>
pub const R_attr_tickMarkTint : Int = 16844043

/// Docs: <https://developer.android.com/reference/android/R.attr#tickMarkTintMode>
pub const R_attr_tickMarkTintMode : Int = 16844044

/// Docs: <https://developer.android.com/reference/android/R.attr#tileMode>
pub const R_attr_tileMode : Int = 16843265

/// Docs: <https://developer.android.com/reference/android/R.attr#tileModeX>
pub const R_attr_tileModeX : Int = 16843895

/// Docs: <https://developer.android.com/reference/android/R.attr#tileModeY>
pub const R_attr_tileModeY : Int = 16843896

/// Docs: <https://developer.android.com/reference/android/R.attr#tileService>
pub const R_attr_tileService : Int = 16844391

/// Docs: <https://developer.android.com/reference/android/R.attr#timePickerDialogTheme>
pub const R_attr_timePickerDialogTheme : Int = 16843934

/// Docs: <https://developer.android.com/reference/android/R.attr#timePickerMode>
pub const R_attr_timePickerMode : Int = 16843956

/// Docs: <https://developer.android.com/reference/android/R.attr#timePickerStyle>
pub const R_attr_timePickerStyle : Int = 16843933

/// Docs: <https://developer.android.com/reference/android/R.attr#timeZone>
pub const R_attr_timeZone : Int = 16843724

/// Docs: <https://developer.android.com/reference/android/R.attr#tint>
pub const R_attr_tint : Int = 16843041

/// Docs: <https://developer.android.com/reference/android/R.attr#tintMode>
pub const R_attr_tintMode : Int = 16843771

/// Docs: <https://developer.android.com/reference/android/R.attr#title>
pub const R_attr_title : Int = 16843233

/// Docs: <https://developer.android.com/reference/android/R.attr#titleCondensed>
pub const R_attr_titleCondensed : Int = 16843234

/// Docs: <https://developer.android.com/reference/android/R.attr#titleMargin>
pub const R_attr_titleMargin : Int = 16844024

/// Docs: <https://developer.android.com/reference/android/R.attr#titleMarginBottom>
pub const R_attr_titleMarginBottom : Int = 16844028

/// Docs: <https://developer.android.com/reference/android/R.attr#titleMarginEnd>
pub const R_attr_titleMarginEnd : Int = 16844026

/// Docs: <https://developer.android.com/reference/android/R.attr#titleMarginStart>
pub const R_attr_titleMarginStart : Int = 16844025

/// Docs: <https://developer.android.com/reference/android/R.attr#titleMarginTop>
pub const R_attr_titleMarginTop : Int = 16844027

/// Docs: <https://developer.android.com/reference/android/R.attr#titleTextAppearance>
pub const R_attr_titleTextAppearance : Int = 16843822

/// Docs: <https://developer.android.com/reference/android/R.attr#titleTextColor>
pub const R_attr_titleTextColor : Int = 16844003

/// Docs: <https://developer.android.com/reference/android/R.attr#titleTextStyle>
pub const R_attr_titleTextStyle : Int = 16843512

/// Docs: <https://developer.android.com/reference/android/R.attr#toAlpha>
pub const R_attr_toAlpha : Int = 16843211

/// Docs: <https://developer.android.com/reference/android/R.attr#toDegrees>
pub const R_attr_toDegrees : Int = 16843188

/// Docs: <https://developer.android.com/reference/android/R.attr#toExtendBottom>
pub const R_attr_toExtendBottom : Int = 16844390

/// Docs: <https://developer.android.com/reference/android/R.attr#toExtendLeft>
pub const R_attr_toExtendLeft : Int = 16844387

/// Docs: <https://developer.android.com/reference/android/R.attr#toExtendRight>
pub const R_attr_toExtendRight : Int = 16844389

/// Docs: <https://developer.android.com/reference/android/R.attr#toExtendTop>
pub const R_attr_toExtendTop : Int = 16844388

/// Docs: <https://developer.android.com/reference/android/R.attr#toId>
pub const R_attr_toId : Int = 16843849

/// Docs: <https://developer.android.com/reference/android/R.attr#toScene>
pub const R_attr_toScene : Int = 16843742

/// Docs: <https://developer.android.com/reference/android/R.attr#toXDelta>
pub const R_attr_toXDelta : Int = 16843207

/// Docs: <https://developer.android.com/reference/android/R.attr#toXScale>
pub const R_attr_toXScale : Int = 16843203

/// Docs: <https://developer.android.com/reference/android/R.attr#toYDelta>
pub const R_attr_toYDelta : Int = 16843209

/// Docs: <https://developer.android.com/reference/android/R.attr#toYScale>
pub const R_attr_toYScale : Int = 16843205

/// Docs: <https://developer.android.com/reference/android/R.attr#toolbarStyle>
pub const R_attr_toolbarStyle : Int = 16843946

/// Docs: <https://developer.android.com/reference/android/R.attr#tooltipText>
pub const R_attr_tooltipText : Int = 16844084

/// Docs: <https://developer.android.com/reference/android/R.attr#top>
pub const R_attr_top : Int = 16843182

/// Docs: <https://developer.android.com/reference/android/R.attr#topBright>
pub const R_attr_topBright : Int = 16842955

/// Docs: <https://developer.android.com/reference/android/R.attr#topDark>
pub const R_attr_topDark : Int = 16842951

/// Docs: <https://developer.android.com/reference/android/R.attr#topLeftRadius>
pub const R_attr_topLeftRadius : Int = 16843177

/// Docs: <https://developer.android.com/reference/android/R.attr#topOffset>
pub const R_attr_topOffset : Int = 16843352

/// Docs: <https://developer.android.com/reference/android/R.attr#topRightRadius>
pub const R_attr_topRightRadius : Int = 16843178

/// Docs: <https://developer.android.com/reference/android/R.attr#touchscreenBlocksFocus>
pub const R_attr_touchscreenBlocksFocus : Int = 16843919

/// Docs: <https://developer.android.com/reference/android/R.attr#track>
pub const R_attr_track : Int = 16843631

/// Docs: <https://developer.android.com/reference/android/R.attr#trackTint>
pub const R_attr_trackTint : Int = 16843993

/// Docs: <https://developer.android.com/reference/android/R.attr#trackTintMode>
pub const R_attr_trackTintMode : Int = 16843994

/// Docs: <https://developer.android.com/reference/android/R.attr#transcriptMode>
pub const R_attr_transcriptMode : Int = 16843008

/// Docs: <https://developer.android.com/reference/android/R.attr#transformPivotX>
pub const R_attr_transformPivotX : Int = 16843552

/// Docs: <https://developer.android.com/reference/android/R.attr#transformPivotY>
pub const R_attr_transformPivotY : Int = 16843553

/// Docs: <https://developer.android.com/reference/android/R.attr#transition>
pub const R_attr_transition : Int = 16843743

/// Docs: <https://developer.android.com/reference/android/R.attr#transitionGroup>
pub const R_attr_transitionGroup : Int = 16843777

/// Docs: <https://developer.android.com/reference/android/R.attr#transitionName>
pub const R_attr_transitionName : Int = 16843776

/// Docs: <https://developer.android.com/reference/android/R.attr#transitionOrdering>
pub const R_attr_transitionOrdering : Int = 16843744

/// Docs: <https://developer.android.com/reference/android/R.attr#transitionVisibilityMode>
pub const R_attr_transitionVisibilityMode : Int = 16843900

/// Docs: <https://developer.android.com/reference/android/R.attr#translateX>
pub const R_attr_translateX : Int = 16843866

/// Docs: <https://developer.android.com/reference/android/R.attr#translateY>
pub const R_attr_translateY : Int = 16843867

/// Docs: <https://developer.android.com/reference/android/R.attr#translationX>
pub const R_attr_translationX : Int = 16843554

/// Docs: <https://developer.android.com/reference/android/R.attr#translationY>
pub const R_attr_translationY : Int = 16843555

/// Docs: <https://developer.android.com/reference/android/R.attr#translationZ>
pub const R_attr_translationZ : Int = 16843770

/// Docs: <https://developer.android.com/reference/android/R.attr#trimPathEnd>
pub const R_attr_trimPathEnd : Int = 16843785

/// Docs: <https://developer.android.com/reference/android/R.attr#trimPathOffset>
pub const R_attr_trimPathOffset : Int = 16843786

/// Docs: <https://developer.android.com/reference/android/R.attr#trimPathStart>
pub const R_attr_trimPathStart : Int = 16843784

/// Docs: <https://developer.android.com/reference/android/R.attr#ttcIndex>
pub const R_attr_ttcIndex : Int = 16844143

/// Docs: <https://developer.android.com/reference/android/R.attr#tunerCount>
pub const R_attr_tunerCount : Int = 16844061

/// Docs: <https://developer.android.com/reference/android/R.attr#turnScreenOn>
pub const R_attr_turnScreenOn : Int = 16844138

/// Docs: <https://developer.android.com/reference/android/R.attr#type>
pub const R_attr_type : Int = 16843169

/// Docs: <https://developer.android.com/reference/android/R.attr#typeface>
pub const R_attr_typeface : Int = 16842902

/// Docs: <https://developer.android.com/reference/android/R.attr#uiOptions>
pub const R_attr_uiOptions : Int = 16843672

/// Docs: <https://developer.android.com/reference/android/R.attr#uncertainGestureColor>
pub const R_attr_uncertainGestureColor : Int = 16843382

/// Docs: <https://developer.android.com/reference/android/R.attr#unfocusedMonthDateColor>
pub const R_attr_unfocusedMonthDateColor : Int = 16843588

/// Docs: <https://developer.android.com/reference/android/R.attr#unselectedAlpha>
pub const R_attr_unselectedAlpha : Int = 16843278

/// Docs: <https://developer.android.com/reference/android/R.attr#updatePeriodMillis>
pub const R_attr_updatePeriodMillis : Int = 16843344

/// Docs: <https://developer.android.com/reference/android/R.attr#use32bitAbi>
pub const R_attr_use32bitAbi : Int = 16844053

/// Docs: <https://developer.android.com/reference/android/R.attr#useAppZygote>
pub const R_attr_useAppZygote : Int = 16844183

/// Docs: <https://developer.android.com/reference/android/R.attr#useBoundsForWidth>
pub const R_attr_useBoundsForWidth : Int = 16844440

/// Docs: <https://developer.android.com/reference/android/R.attr#useDefaultMargins>
pub const R_attr_useDefaultMargins : Int = 16843641

/// Docs: <https://developer.android.com/reference/android/R.attr#useEmbeddedDex>
pub const R_attr_useEmbeddedDex : Int = 16844190

/// Docs: <https://developer.android.com/reference/android/R.attr#useIntrinsicSizeAsMinimum>
pub const R_attr_useIntrinsicSizeAsMinimum : Int = 16843536

/// Docs: <https://developer.android.com/reference/android/R.attr#useLevel>
pub const R_attr_useLevel : Int = 16843167

/// Docs: <https://developer.android.com/reference/android/R.attr#useLocalePreferredLineHeightForMinimum>
pub const R_attr_useLocalePreferredLineHeightForMinimum : Int = 16844445

/// Docs: <https://developer.android.com/reference/android/R.attr#userVisible>
pub const R_attr_userVisible : Int = 16843409

/// Docs: <https://developer.android.com/reference/android/R.attr#usesCleartextTraffic>
pub const R_attr_usesCleartextTraffic : Int = 16844012

/// Docs: <https://developer.android.com/reference/android/R.attr#usesPermissionFlags>
pub const R_attr_usesPermissionFlags : Int = 16844356

/// Docs: <https://developer.android.com/reference/android/R.attr#value>
pub const R_attr_value : Int = 16842788

/// Docs: <https://developer.android.com/reference/android/R.attr#valueFrom>
pub const R_attr_valueFrom : Int = 16843486

/// Docs: <https://developer.android.com/reference/android/R.attr#valueTo>
pub const R_attr_valueTo : Int = 16843487

/// Docs: <https://developer.android.com/reference/android/R.attr#valueType>
pub const R_attr_valueType : Int = 16843488

/// Docs: <https://developer.android.com/reference/android/R.attr#variablePadding>
pub const R_attr_variablePadding : Int = 16843157

/// Docs: <https://developer.android.com/reference/android/R.attr#vendor>
pub const R_attr_vendor : Int = 16843751

/// Docs: <https://developer.android.com/reference/android/R.attr#version>
pub const R_attr_version : Int = 16844057

/// Docs: <https://developer.android.com/reference/android/R.attr#versionCode>
pub const R_attr_versionCode : Int = 16843291

/// Docs: <https://developer.android.com/reference/android/R.attr#versionCodeMajor>
pub const R_attr_versionCodeMajor : Int = 16844150

/// Docs: <https://developer.android.com/reference/android/R.attr#versionMajor>
pub const R_attr_versionMajor : Int = 16844151

/// Docs: <https://developer.android.com/reference/android/R.attr#versionName>
pub const R_attr_versionName : Int = 16843292

/// Docs: <https://developer.android.com/reference/android/R.attr#verticalCorrection>
pub const R_attr_verticalCorrection : Int = 16843322

/// Docs: <https://developer.android.com/reference/android/R.attr#verticalDivider>
pub const R_attr_verticalDivider : Int = 16843054

/// Docs: <https://developer.android.com/reference/android/R.attr#verticalGap>
pub const R_attr_verticalGap : Int = 16843328

/// Docs: <https://developer.android.com/reference/android/R.attr#verticalScrollbarPosition>
pub const R_attr_verticalScrollbarPosition : Int = 16843572

/// Docs: <https://developer.android.com/reference/android/R.attr#verticalSpacing>
pub const R_attr_verticalSpacing : Int = 16843029

/// Docs: <https://developer.android.com/reference/android/R.attr#viewportHeight>
pub const R_attr_viewportHeight : Int = 16843779

/// Docs: <https://developer.android.com/reference/android/R.attr#viewportWidth>
pub const R_attr_viewportWidth : Int = 16843778

/// Docs: <https://developer.android.com/reference/android/R.attr#visibility>
pub const R_attr_visibility : Int = 16842972

/// Docs: <https://developer.android.com/reference/android/R.attr#visible>
pub const R_attr_visible : Int = 16843156

/// Docs: <https://developer.android.com/reference/android/R.attr#visibleToInstantApps>
pub const R_attr_visibleToInstantApps : Int = 16844081

/// Docs: <https://developer.android.com/reference/android/R.attr#vmSafeMode>
pub const R_attr_vmSafeMode : Int = 16843448

/// Docs: <https://developer.android.com/reference/android/R.attr#voiceIcon>
pub const R_attr_voiceIcon : Int = 16843908

/// Docs: <https://developer.android.com/reference/android/R.attr#voiceLanguage>
pub const R_attr_voiceLanguage : Int = 16843349

/// Docs: <https://developer.android.com/reference/android/R.attr#voiceLanguageModel>
pub const R_attr_voiceLanguageModel : Int = 16843347

/// Docs: <https://developer.android.com/reference/android/R.attr#voiceMaxResults>
pub const R_attr_voiceMaxResults : Int = 16843350

/// Docs: <https://developer.android.com/reference/android/R.attr#voicePromptText>
pub const R_attr_voicePromptText : Int = 16843348

/// Docs: <https://developer.android.com/reference/android/R.attr#voiceSearchMode>
pub const R_attr_voiceSearchMode : Int = 16843346

/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperCloseEnterAnimation>
pub const R_attr_wallpaperCloseEnterAnimation : Int = 16843413

/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperCloseExitAnimation>
pub const R_attr_wallpaperCloseExitAnimation : Int = 16843414

/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperIntraCloseEnterAnimation>
pub const R_attr_wallpaperIntraCloseEnterAnimation : Int = 16843417

/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperIntraCloseExitAnimation>
pub const R_attr_wallpaperIntraCloseExitAnimation : Int = 16843418

/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperIntraOpenEnterAnimation>
pub const R_attr_wallpaperIntraOpenEnterAnimation : Int = 16843415

/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperIntraOpenExitAnimation>
pub const R_attr_wallpaperIntraOpenExitAnimation : Int = 16843416

/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperOpenEnterAnimation>
pub const R_attr_wallpaperOpenEnterAnimation : Int = 16843411

/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperOpenExitAnimation>
pub const R_attr_wallpaperOpenExitAnimation : Int = 16843412

/// Docs: <https://developer.android.com/reference/android/R.attr#webTextViewStyle>
pub const R_attr_webTextViewStyle : Int = 16843449

/// Docs: <https://developer.android.com/reference/android/R.attr#webViewStyle>
pub const R_attr_webViewStyle : Int = 16842885

/// Docs: <https://developer.android.com/reference/android/R.attr#weekDayTextAppearance>
pub const R_attr_weekDayTextAppearance : Int = 16843592

/// Docs: <https://developer.android.com/reference/android/R.attr#weekNumberColor>
pub const R_attr_weekNumberColor : Int = 16843589

/// Docs: <https://developer.android.com/reference/android/R.attr#weekSeparatorLineColor>
pub const R_attr_weekSeparatorLineColor : Int = 16843590

/// Docs: <https://developer.android.com/reference/android/R.attr#weightSum>
pub const R_attr_weightSum : Int = 16843048

/// Docs: <https://developer.android.com/reference/android/R.attr#widgetCategory>
pub const R_attr_widgetCategory : Int = 16843716

/// Docs: <https://developer.android.com/reference/android/R.attr#widgetFeatures>
pub const R_attr_widgetFeatures : Int = 16844153

/// Docs: <https://developer.android.com/reference/android/R.attr#widgetLayout>
pub const R_attr_widgetLayout : Int = 16843243

/// Docs: <https://developer.android.com/reference/android/R.attr#width>
pub const R_attr_width : Int = 16843097

/// Docs: <https://developer.android.com/reference/android/R.attr#windowActionBar>
pub const R_attr_windowActionBar : Int = 16843469

/// Docs: <https://developer.android.com/reference/android/R.attr#windowActionBarOverlay>
pub const R_attr_windowActionBarOverlay : Int = 16843492

/// Docs: <https://developer.android.com/reference/android/R.attr#windowActionModeOverlay>
pub const R_attr_windowActionModeOverlay : Int = 16843485

/// Docs: <https://developer.android.com/reference/android/R.attr#windowActivityTransitions>
pub const R_attr_windowActivityTransitions : Int = 16843981

/// Docs: <https://developer.android.com/reference/android/R.attr#windowAllowEnterTransitionOverlap>
pub const R_attr_windowAllowEnterTransitionOverlap : Int = 16843836

/// Docs: <https://developer.android.com/reference/android/R.attr#windowAllowReturnTransitionOverlap>
pub const R_attr_windowAllowReturnTransitionOverlap : Int = 16843835

/// Docs: <https://developer.android.com/reference/android/R.attr#windowAnimationStyle>
pub const R_attr_windowAnimationStyle : Int = 16842926

/// Docs: <https://developer.android.com/reference/android/R.attr#windowBackground>
pub const R_attr_windowBackground : Int = 16842836

/// Docs: <https://developer.android.com/reference/android/R.attr#windowBackgroundBlurRadius>
pub const R_attr_windowBackgroundBlurRadius : Int = 16844331

/// Docs: <https://developer.android.com/reference/android/R.attr#windowBackgroundFallback>
pub const R_attr_windowBackgroundFallback : Int = 16844035

/// Docs: <https://developer.android.com/reference/android/R.attr#windowBlurBehindEnabled>
pub const R_attr_windowBlurBehindEnabled : Int = 16844316

/// Docs: <https://developer.android.com/reference/android/R.attr#windowBlurBehindRadius>
pub const R_attr_windowBlurBehindRadius : Int = 16844315

/// Docs: <https://developer.android.com/reference/android/R.attr#windowClipToOutline>
pub const R_attr_windowClipToOutline : Int = 16843947

/// Docs: <https://developer.android.com/reference/android/R.attr#windowCloseOnTouchOutside>
pub const R_attr_windowCloseOnTouchOutside : Int = 16843611

/// Docs: <https://developer.android.com/reference/android/R.attr#windowContentOverlay>
pub const R_attr_windowContentOverlay : Int = 16842841

/// Docs: <https://developer.android.com/reference/android/R.attr#windowContentTransitionManager>
pub const R_attr_windowContentTransitionManager : Int = 16843769

/// Docs: <https://developer.android.com/reference/android/R.attr#windowContentTransitions>
pub const R_attr_windowContentTransitions : Int = 16843768

/// Docs: <https://developer.android.com/reference/android/R.attr#windowDisablePreview>
pub const R_attr_windowDisablePreview : Int = 16843298

/// Docs: <https://developer.android.com/reference/android/R.attr#windowDrawsSystemBarBackgrounds>
pub const R_attr_windowDrawsSystemBarBackgrounds : Int = 16843856

/// Docs: <https://developer.android.com/reference/android/R.attr#windowElevation>
pub const R_attr_windowElevation : Int = 16843920

/// Docs: <https://developer.android.com/reference/android/R.attr#windowEnableSplitTouch>
pub const R_attr_windowEnableSplitTouch : Int = 16843543

/// Docs: <https://developer.android.com/reference/android/R.attr#windowEnterAnimation>
pub const R_attr_windowEnterAnimation : Int = 16842932

/// Docs: <https://developer.android.com/reference/android/R.attr#windowEnterTransition>
pub const R_attr_windowEnterTransition : Int = 16843831

/// Docs: <https://developer.android.com/reference/android/R.attr#windowExitAnimation>
pub const R_attr_windowExitAnimation : Int = 16842933

/// Docs: <https://developer.android.com/reference/android/R.attr#windowExitTransition>
pub const R_attr_windowExitTransition : Int = 16843832

/// Docs: <https://developer.android.com/reference/android/R.attr#windowFrame>
pub const R_attr_windowFrame : Int = 16842837

/// Docs: <https://developer.android.com/reference/android/R.attr#windowFullscreen>
pub const R_attr_windowFullscreen : Int = 16843277

/// Docs: <https://developer.android.com/reference/android/R.attr#windowHideAnimation>
pub const R_attr_windowHideAnimation : Int = 16842935

/// Docs: <https://developer.android.com/reference/android/R.attr#windowIsFloating>
pub const R_attr_windowIsFloating : Int = 16842839

/// Docs: <https://developer.android.com/reference/android/R.attr#windowIsFrameRatePowerSavingsBalanced>
pub const R_attr_windowIsFrameRatePowerSavingsBalanced : Int = 16844451

/// Docs: <https://developer.android.com/reference/android/R.attr#windowIsTranslucent>
pub const R_attr_windowIsTranslucent : Int = 16842840

/// Docs: <https://developer.android.com/reference/android/R.attr#windowLayoutAffinity>
pub const R_attr_windowLayoutAffinity : Int = 16844313

/// Docs: <https://developer.android.com/reference/android/R.attr#windowLayoutInDisplayCutoutMode>
pub const R_attr_windowLayoutInDisplayCutoutMode : Int = 16844166

/// Docs: <https://developer.android.com/reference/android/R.attr#windowLightNavigationBar>
pub const R_attr_windowLightNavigationBar : Int = 16844140

/// Docs: <https://developer.android.com/reference/android/R.attr#windowLightStatusBar>
pub const R_attr_windowLightStatusBar : Int = 16844000

/// Docs: <https://developer.android.com/reference/android/R.attr#windowMinWidthMajor>
pub const R_attr_windowMinWidthMajor : Int = 16843606

/// Docs: <https://developer.android.com/reference/android/R.attr#windowMinWidthMinor>
pub const R_attr_windowMinWidthMinor : Int = 16843607

/// Docs: <https://developer.android.com/reference/android/R.attr#windowNoDisplay>
pub const R_attr_windowNoDisplay : Int = 16843294

/// Docs: <https://developer.android.com/reference/android/R.attr#windowNoMoveAnimation>
pub const R_attr_windowNoMoveAnimation : Int = 16844421

/// Docs: <https://developer.android.com/reference/android/R.attr#windowNoTitle>
pub const R_attr_windowNoTitle : Int = 16842838

/// Docs: <https://developer.android.com/reference/android/R.attr#windowOptOutEdgeToEdgeEnforcement>
pub const R_attr_windowOptOutEdgeToEdgeEnforcement : Int = 16844442

/// Docs: <https://developer.android.com/reference/android/R.attr#windowOverscan>
pub const R_attr_windowOverscan : Int = 16843727

/// Docs: <https://developer.android.com/reference/android/R.attr#windowReenterTransition>
pub const R_attr_windowReenterTransition : Int = 16843951

/// Docs: <https://developer.android.com/reference/android/R.attr#windowReturnTransition>
pub const R_attr_windowReturnTransition : Int = 16843950

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementEnterTransition>
pub const R_attr_windowSharedElementEnterTransition : Int = 16843833

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementExitTransition>
pub const R_attr_windowSharedElementExitTransition : Int = 16843834

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementReenterTransition>
pub const R_attr_windowSharedElementReenterTransition : Int = 16843953

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementReturnTransition>
pub const R_attr_windowSharedElementReturnTransition : Int = 16843952

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementsUseOverlay>
pub const R_attr_windowSharedElementsUseOverlay : Int = 16843963

/// Docs: <https://developer.android.com/reference/android/R.attr#windowShowAnimation>
pub const R_attr_windowShowAnimation : Int = 16842934

/// Docs: <https://developer.android.com/reference/android/R.attr#windowShowWallpaper>
pub const R_attr_windowShowWallpaper : Int = 16843410

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSoftInputMode>
pub const R_attr_windowSoftInputMode : Int = 16843307

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenAnimatedIcon>
pub const R_attr_windowSplashScreenAnimatedIcon : Int = 16844333

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenAnimationDuration>
pub const R_attr_windowSplashScreenAnimationDuration : Int = 16844334

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenBackground>
pub const R_attr_windowSplashScreenBackground : Int = 16844332

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenBehavior>
pub const R_attr_windowSplashScreenBehavior : Int = 16844392

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenBrandingImage>
pub const R_attr_windowSplashScreenBrandingImage : Int = 16844335

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenIconBackgroundColor>
pub const R_attr_windowSplashScreenIconBackgroundColor : Int = 16844336

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashscreenContent>
pub const R_attr_windowSplashscreenContent : Int = 16844132

/// Docs: <https://developer.android.com/reference/android/R.attr#windowSwipeToDismiss>
pub const R_attr_windowSwipeToDismiss : Int = 16843763

/// Docs: <https://developer.android.com/reference/android/R.attr#windowTitleBackgroundStyle>
pub const R_attr_windowTitleBackgroundStyle : Int = 16842844

/// Docs: <https://developer.android.com/reference/android/R.attr#windowTitleSize>
pub const R_attr_windowTitleSize : Int = 16842842

/// Docs: <https://developer.android.com/reference/android/R.attr#windowTitleStyle>
pub const R_attr_windowTitleStyle : Int = 16842843

/// Docs: <https://developer.android.com/reference/android/R.attr#windowTransitionBackgroundFadeDuration>
pub const R_attr_windowTransitionBackgroundFadeDuration : Int = 16843873

/// Docs: <https://developer.android.com/reference/android/R.attr#windowTranslucentNavigation>
pub const R_attr_windowTranslucentNavigation : Int = 16843760

/// Docs: <https://developer.android.com/reference/android/R.attr#windowTranslucentStatus>
pub const R_attr_windowTranslucentStatus : Int = 16843759

/// Docs: <https://developer.android.com/reference/android/R.attr#writePermission>
pub const R_attr_writePermission : Int = 16842760

/// Docs: <https://developer.android.com/reference/android/R.attr#x>
pub const R_attr_x : Int = 16842924

/// Docs: <https://developer.android.com/reference/android/R.attr#xlargeScreens>
pub const R_attr_xlargeScreens : Int = 16843455

/// Docs: <https://developer.android.com/reference/android/R.attr#y>
pub const R_attr_y : Int = 16842925

/// Docs: <https://developer.android.com/reference/android/R.attr#yearListItemTextAppearance>
pub const R_attr_yearListItemTextAppearance : Int = 16843929

/// Docs: <https://developer.android.com/reference/android/R.attr#yearListSelectorColor>
pub const R_attr_yearListSelectorColor : Int = 16843930

/// Docs: <https://developer.android.com/reference/android/R.attr#yesNoPreferenceStyle>
pub const R_attr_yesNoPreferenceStyle : Int = 16842896

/// Docs: <https://developer.android.com/reference/android/R.attr#zAdjustment>
pub const R_attr_zAdjustment : Int = 16843201

/// Docs: <https://developer.android.com/reference/android/R.attr#zygotePreloadName>
pub const R_attr_zygotePreloadName : Int = 16844189

let m_r_attr__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/R$attr", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/R.attr#attr()>
pub fn R_attr::new() -> R_attr {
  let made = m_r_attr__new.invoke_new_0()
  match made {
    Some(obj) => R_attr::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_attr::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] R_attr::cast(obj : T) -> R_attr? {
  @JniRuntime.cast(obj.as_jobject())
}

