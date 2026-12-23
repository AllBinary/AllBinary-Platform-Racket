#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.android.api5

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/android/api1/ActivityFractureUtilAPI1.rkt")
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchScreenTypeFactory.rkt" (TouchScreenTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchScreenFactory.rkt" (TouchScreenFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/android/api1/ActivityFractureUtilAPI1.rkt"))

(define ActivityFractureUtilAPI5%
  (class ActivityFractureUtilAPI1%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.api5.ActivityFractureUtilAPI5")
    (field [f_FEATURE_TOUCHSCREEN_MULTITOUCH JR.null])
    (field [f_FEATURE_TOUCHSCREEN JR.null])
    (field [f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT JR.null])
    (define/override (jm_process_1 _activity)
    (let ([_touchScreenFactory JR.null][_touchScreenTypeFactory JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _touchScreenFactory (TouchScreenFactory.jm_getInstance_0))
        (set! _touchScreenTypeFactory (TouchScreenTypeFactory.jm_getInstance_0))
        (JR.send _touchScreenFactory jm_setTouch_1 (JR.send this jm_isTouch_1 _activity))
        (JR.send _touchScreenFactory jm_setMultiTouch_1 (JR.send this jm_isMultiTouch_1 _activity))
        (JR.send _touchScreenFactory jm_setMultiTouchDistinct_1 (JR.send this jm_isMultiTouchDistinct_1 _activity))
        (JR.send _touchScreenTypeFactory jm_update_1 _activity)
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 (JR.send _touchScreenFactory jm_toString_0) this (JR.get-field f_PROCESS _commonStrings)))))
    (define/public (jm_isTouch_1 _activity)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isFeature_2 _activity (JR.get-field f_FEATURE_TOUCHSCREEN this))))))
    (define/public (jm_isMultiTouch_1 _activity)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isFeature_2 _activity (JR.get-field f_FEATURE_TOUCHSCREEN_MULTITOUCH this))))))
    (define/public (jm_isMultiTouchDistinct_1 _activity)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isFeature_2 _activity (JR.get-field f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT this))))))
    (define/public (jm_isFeature_2 _activity _property)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send _activity jm_getPackageManager_0) jm_hasSystemFeature_1 _property)))))))
(define (ActivityFractureUtilAPI5.jclassValue) ActivityFractureUtilAPI5%)
(JR.registerType "ActivityFractureUtilAPI5" ActivityFractureUtilAPI5%)

(JR.registerClass! ActivityFractureUtilAPI5% ActivityFractureUtilAPI1% #f)

(define ActivityFractureUtilAPI5.jcell_instance5 'jnone)
(define (ActivityFractureUtilAPI5.jstatic_instance5)
  (JR.clinitChain ActivityFractureUtilAPI1%)
  (when (eq? ActivityFractureUtilAPI5.jcell_instance5 'jnone) (set! ActivityFractureUtilAPI5.jcell_instance5 (ActivityFractureUtilAPI5.jnew_0)))
  ActivityFractureUtilAPI5.jcell_instance5)
(define (ActivityFractureUtilAPI5.jsetstatic_instance5 value)
  (JR.clinitChain ActivityFractureUtilAPI1%) (set! ActivityFractureUtilAPI5.jcell_instance5 value))

(define (ActivityFractureUtilAPI5.jinit_0 this)
  (ActivityFractureUtilAPI1.jinit_0 this)
    (set-field! f_FEATURE_TOUCHSCREEN_MULTITOUCH this "android.hardware.touchscreen.multitouch")
    (set-field! f_FEATURE_TOUCHSCREEN this "android.hardware.touchscreen")
    (set-field! f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT this "android.hardware.touchscreen.multitouch.distinct")
  (void))
(define (ActivityFractureUtilAPI5.jnew_0)
  (JR.clinitChain ActivityFractureUtilAPI1%)
  (define this (new ActivityFractureUtilAPI5% [jclass "ActivityFractureUtilAPI5"]))
  (ActivityFractureUtilAPI5.jinit_0 this)
  this)

(define (ActivityFractureUtilAPI5.jm_getInstance_0)
  (JR.clinitChain ActivityFractureUtilAPI1%)
    (let ()
      (let/ec jreturn
        (jreturn (ActivityFractureUtilAPI5.jstatic_instance5)))))



