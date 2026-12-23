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
;; package org.allbinary.android.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/init/Init.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/AndroidResources.rkt" (AndroidResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonBlankResource.rkt" (TouchButtonBlankResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonDownResource.rkt" (TouchButtonDownResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonGenericActionResource.rkt" (TouchButtonGenericActionResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonStartResource.rkt" (TouchButtonStartResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.rkt" (TouchButtonStrafeLeftResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonStrafeRightResource.rkt" (TouchButtonStrafeRightResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonTurnLeftResource.rkt" (TouchButtonTurnLeftResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonTurnRightResource.rkt" (TouchButtonTurnRightResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/button/TouchButtonUpResource.rkt" (TouchButtonUpResource.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/OperatingSystemFactory.rkt" (OperatingSystemFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/init/Init.rkt"))

(define TouchButtonAndroidResources%
  (class Init%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.button.TouchButtonAndroidResources")
    (define/override (jm_init_0)
    (let ([_resourceUtil JR.null][_androidResources JR.null][_RESOURCE_STRING_ARRAY JR.null][_RESOURCE_ARRAY JR.null][_index JR.null])
      (let/ec jreturn
        (set! _resourceUtil (ResourceUtil.jm_getInstance_0))
        (set! _androidResources (AndroidResources.jm_getInstance_0))
        (set! _RESOURCE_STRING_ARRAY (vector (TouchButtonBlankResource.jm_getInstance_0) (TouchButtonGenericActionResource.jm_getInstance_0) (TouchButtonStartResource.jm_getInstance_0) (TouchButtonUpResource.jm_getInstance_0) (TouchButtonDownResource.jm_getInstance_0) (TouchButtonTurnLeftResource.jm_getInstance_0) (TouchButtonTurnRightResource.jm_getInstance_0) (TouchButtonStrafeLeftResource.jm_getInstance_0) (TouchButtonStrafeRightResource.jm_getInstance_0)))
        (set! _RESOURCE_ARRAY (JR.newTypedArray #\I 0 (JR.length _RESOURCE_STRING_ARRAY)))
        (if (= (JR.get-field f_STANDARD_BUTTON_SIZE (CommonButtons.jm_getInstance_0)) 128)
            (begin
            (vector-set! _RESOURCE_ARRAY 0 (JR.get-field f_touch_button_128_by_128 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 1 (JR.get-field f_touch_button_generic_action_128_by_128 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 2 (JR.get-field f_touch_button_start_128_by_128 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 3 (JR.get-field f_touch_button_up_arrow_128_by_128 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 4 (JR.get-field f_touch_button_down_arrow_128_by_128 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 5 (JR.get-field f_touch_button_turn_left_arrow_128_by_128 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 6 (JR.get-field f_touch_button_turn_right_arrow_128_by_128 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 7 (JR.get-field f_touch_button_strafe_left_arrow_128_by_128 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 8 (JR.get-field f_touch_button_strafe_right_arrow_128_by_128 (JR.get-field f_raw _androidResources)))
            (when (JR.send (JR.send (OperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0) jm_isOverScan_0)
                (begin
                (JR.send _resourceUtil jm_addResource_2 (JR.get-field f_HINT (vector-ref _RESOURCE_STRING_ARRAY 2)) (Integer.jm_valueOf_1 (JR.get-field f_ouya_o (JR.get-field f_raw _androidResources)))))))
            (begin
            (vector-set! _RESOURCE_ARRAY 0 (JR.get-field f_touch_button_64_by_64 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 1 (JR.get-field f_touch_button_generic_action_64_by_64 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 2 (JR.get-field f_touch_button_start_64_by_64 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 3 (JR.get-field f_touch_button_up_arrow_64_by_64 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 4 (JR.get-field f_touch_button_down_arrow_64_by_64 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 5 (JR.get-field f_touch_button_turn_left_arrow_64_by_64 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 6 (JR.get-field f_touch_button_turn_right_arrow_64_by_64 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 7 (JR.get-field f_touch_button_strafe_left_arrow_64_by_64 (JR.get-field f_raw _androidResources)))
            (vector-set! _RESOURCE_ARRAY 8 (JR.get-field f_touch_button_strafe_right_arrow_64_by_64 (JR.get-field f_raw _androidResources)))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _RESOURCE_ARRAY))
                (let/ec jcontinue
            (JR.send _resourceUtil jm_addResource_2 (JR.get-field f_RESOURCE (vector-ref _RESOURCE_STRING_ARRAY _index)) (Integer.jm_valueOf_1 (vector-ref _RESOURCE_ARRAY _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (TouchButtonAndroidResources.jclassValue) TouchButtonAndroidResources%)
(JR.registerType "TouchButtonAndroidResources" TouchButtonAndroidResources%)

(JR.registerClass! TouchButtonAndroidResources% Init% #f)

(define (TouchButtonAndroidResources.jinit_0 this)
  (Init.jinit_0 this)
  (void))
(define (TouchButtonAndroidResources.jnew_0)
  (JR.clinitChain Init%)
  (define this (new TouchButtonAndroidResources% [jclass "TouchButtonAndroidResources"]))
  (TouchButtonAndroidResources.jinit_0 this)
  this)



