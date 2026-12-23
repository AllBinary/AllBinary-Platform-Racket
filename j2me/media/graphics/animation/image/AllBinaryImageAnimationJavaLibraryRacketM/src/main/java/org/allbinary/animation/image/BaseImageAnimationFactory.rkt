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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt")
(lazy-require ["../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/image/AnimationFactoryImageScaleUtil.rkt" (AnimationFactoryImageScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/ScaleProperties.rkt" (ScaleProperties.jstatic_instance)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./AnimationFactoryInitializationVisitor.rkt" (AnimationFactoryInitializationVisitor.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"))

(define BaseImageAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.BaseImageAnimationFactory")
    (field [f_animationFactoryImageScaleUtil JR.null])
    (field [f_image JR.null])
    (field [f_animationBehaviorFactory JR.null])
    (field [f_sequenceArray JR.null])
    (field [f_animationFactoryInitializationVisitor JR.null])
    (field [f_scaleProperties JR.null])
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 _instanceId)))))
    (define/public (jm_getImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_image this)))))
    (define/public (jm_getSequenceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sequenceArray this)))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scaleProperties this _scaleProperties)
        (if (JR.get-field f_shouldScale (JR.get-field f_scaleProperties this))
            (begin
            (JR.set-field! f_scaleWidth (JR.get-field f_scaleProperties this) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.get-field f_width (JR.get-field f_animationFactoryInitializationVisitor this))) (JR.get-field f_scaleX (JR.get-field f_scaleProperties this))))))
            (JR.set-field! f_scaleHeight (JR.get-field f_scaleProperties this) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.get-field f_height (JR.get-field f_animationFactoryInitializationVisitor this))) (JR.get-field f_scaleY (JR.get-field f_scaleProperties this)))))))
            (begin
            (void))))))
    (define/public (jm_getAnimationFactoryInitializationVisitorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationFactoryInitializationVisitor this)))))
    (define/public (jm_getScalePropertiesP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_scaleProperties this)))))
    (define/override (jm_toString_0)
    (let ([_commonSeps JR.null][_commonLabels JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels))
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.get-field f_image this) jm_getHeight_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE _commonSeps))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_animationFactoryInitializationVisitor this) jm_toString_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (BaseImageAnimationFactory.jclassValue) BaseImageAnimationFactory%)
(JR.registerType "BaseImageAnimationFactory" BaseImageAnimationFactory%)

(define (BaseImageAnimationFactory.jinit_7 this _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
    (set-field! f_animationFactoryImageScaleUtil this (AnimationFactoryImageScaleUtil.jm_getInstance_0))
    
    
    
    
    (set-field! f_scaleProperties this (ScaleProperties.jstatic_instance))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationFactoryInitializationVisitor this (AnimationFactoryInitializationVisitor.jnew_0))
        (JR.set-field! f_image this _image)
        (JR.set-field! f_width (JR.get-field f_animationFactoryInitializationVisitor this) _width)
        (JR.set-field! f_height (JR.get-field f_animationFactoryInitializationVisitor this) _height)
        (JR.set-field! f_animationBehaviorFactory this _animationBehaviorFactory)
        (JR.set-field! f_sequenceArray this _sequenceArray)
        (JR.set-field! f_dx (JR.get-field f_animationFactoryInitializationVisitor this) _dx)
        (JR.set-field! f_dy (JR.get-field f_animationFactoryInitializationVisitor this) _dy))))
(define (BaseImageAnimationFactory.jnew_7 _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
  (define this (new BaseImageAnimationFactory% [jclass "BaseImageAnimationFactory"]))
  (BaseImageAnimationFactory.jinit_7 this _image _sequenceArray _width _height _dx _dy _animationBehaviorFactory)
  this)

(define (BaseImageAnimationFactory.jm_createFactoryBase_5 _image _sequenceArray _width _height _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (jreturn (BaseImageAnimationFactory.jnew_7 _image _sequenceArray _width _height 0 0 _animationBehaviorFactory)))))



