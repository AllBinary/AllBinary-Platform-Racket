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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../android/content/res/Configuration.rkt" (Configuration.jstatic_TOUCHSCREEN_FINGER Configuration.jstatic_TOUCHSCREEN_STYLUS Configuration.jstatic_TOUCHSCREEN_NOTOUCH Configuration.jstatic_TOUCHSCREEN_UNDEFINED)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["./TouchScreenFactory.rkt" (TouchScreenFactory.jm_getInstance_0)])
(lazy-require ["./TouchScreenTypesFactory.rkt" (TouchScreenTypesFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define TouchScreenTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchScreenTypeFactory")
    (define/public (jm_update_1 _activity)
    (let ([_commonStrings JR.null][_touchScreenFactory JR.null][_touchScreenTypesFactory JR.null][_configuration JR.null][_touchScreen JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _touchScreenFactory (TouchScreenFactory.jm_getInstance_0))
        (set! _touchScreenTypesFactory (TouchScreenTypesFactory.jm_getInstance_0))
        (set! _configuration (JR.send (JR.send _activity jm_getResources_0) jm_getConfiguration_0))
        (set! _touchScreen (JR.get-field f_touchscreen _configuration))
        (if (= _touchScreen (Configuration.jstatic_TOUCHSCREEN_FINGER))
            (begin
            (JR.send _touchScreenFactory jm_setTouchScreenType_1 (JR.get-field f_FINGER _touchScreenTypesFactory))
            (when (not (JR.send _touchScreenFactory jm_isTouch_0))
                (begin
                (PreLogUtil.jm_put_3 "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" this (JR.get-field f_PROCESS _commonStrings))
                (JR.send _touchScreenFactory jm_setTouch_1 #t))))
            (if (= _touchScreen (Configuration.jstatic_TOUCHSCREEN_STYLUS))
            (begin
            (JR.send _touchScreenFactory jm_setTouchScreenType_1 (JR.get-field f_STYLUS _touchScreenTypesFactory))
            (when (not (JR.send _touchScreenFactory jm_isTouch_0))
                (begin
                (PreLogUtil.jm_put_3 "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" this (JR.get-field f_PROCESS _commonStrings))
                (JR.send _touchScreenFactory jm_setTouch_1 #t))))
            (if (= _touchScreen (Configuration.jstatic_TOUCHSCREEN_NOTOUCH))
            (begin
            (JR.send _touchScreenFactory jm_setTouchScreenType_1 (JR.get-field f_NOTOUCH _touchScreenTypesFactory)))
            (when (= _touchScreen (Configuration.jstatic_TOUCHSCREEN_UNDEFINED))
            (begin
            (JR.send _touchScreenFactory jm_setTouchScreenType_1 (JR.get-field f_UNDEFINED _touchScreenTypesFactory))))))))))))
(define (TouchScreenTypeFactory.jclassValue) TouchScreenTypeFactory%)
(JR.registerType "TouchScreenTypeFactory" TouchScreenTypeFactory%)

(define TouchScreenTypeFactory.jcell_instance 'jnone)
(define (TouchScreenTypeFactory.jstatic_instance)
  (when (eq? TouchScreenTypeFactory.jcell_instance 'jnone) (set! TouchScreenTypeFactory.jcell_instance (TouchScreenTypeFactory.jnew_0)))
  TouchScreenTypeFactory.jcell_instance)
(define (TouchScreenTypeFactory.jsetstatic_instance value) (set! TouchScreenTypeFactory.jcell_instance value))

(define (TouchScreenTypeFactory.jinit_0 this)
  (void))
(define (TouchScreenTypeFactory.jnew_0)
  (define this (new TouchScreenTypeFactory% [jclass "TouchScreenTypeFactory"]))
  (TouchScreenTypeFactory.jinit_0 this)
  this)

(define (TouchScreenTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TouchScreenTypeFactory.jstatic_instance)))))



