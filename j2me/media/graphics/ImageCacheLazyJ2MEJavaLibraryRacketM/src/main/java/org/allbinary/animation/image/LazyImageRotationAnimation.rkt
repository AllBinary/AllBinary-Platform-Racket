#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../org/allbinary/animation/RotationAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/NullRotationAnimationFactory.rkt" (NullRotationAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/ScaleProperties.rkt" (ScaleProperties.jstatic_instance)])
(lazy-require ["../../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/RotationAnimation.rkt"))

(define LazyImageRotationAnimation%
  (class RotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.LazyImageRotationAnimation")
    (field [f_layoutIndex 0])
    (field [f_instanceId 0])
    (field [f_animationInterfaceFactoryInterface JR.null])
    (field [f_NULL_INDEX_ANIMATION JR.null])
    (field [f_animation JR.null])
    (field [f_scaleProperties JR.null])
    (define/public (jm_setRealAnimation_0)
    (let ([_animation JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (LazyImageRotationAnimation.jstatic_SET_REAL_ANIMATION) _e)))])
            (set! _animation (JR.get-field f_animation this))
            (JR.send (JR.get-field f_animationInterfaceFactoryInterface this) jm_setInitialScale_1 (JR.get-field f_scaleProperties this))
            (JR.set-field! f_animation this (JR.send (JR.get-field f_animationInterfaceFactoryInterface this) jm_getInstance_1 (JR.get-field f_instanceId this)))
            (JR.send (JR.get-field f_animation this) jm_setState_1 _animation)))))
    (define/override (jm_setScale_2 _scaleX _scaleY)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_setScale_2 _scaleX _scaleY))))
    (define/override (jm_getAnimationBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getAnimationBehavior_0)))))
    (define/override (jm_set_1 _gl)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_set_1 _gl))))
    (define/override (jm_setAlpha_1 _alpha)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_setAlpha_1 _alpha))))
    (define/override (jm_setDx_1 _dx)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_setDx_1 _dx))))
    (define/override (jm_setDy_1 _dy)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_setDy_1 _dy))))
    (define/override (jm_setMaxScale_2 _maxScaleX _maxScaleY)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_setMaxScale_2 _maxScaleX _maxScaleY))))
    (define/override (jm_nextRotation_0)
    (let ([_rotationAnimation JR.null])
      (let/ec jreturn
        (set! _rotationAnimation (JR.get-field f_animation this))
        (JR.send _rotationAnimation jm_nextRotation_0))))
    (define/override (jm_previousRotation_0)
    (let ([_rotationAnimation JR.null])
      (let/ec jreturn
        (set! _rotationAnimation (JR.get-field f_animation this))
        (JR.send _rotationAnimation jm_previousRotation_0))))
    (define/override (jm_nextRotationX_0)
    (let ([_rotationAnimation JR.null])
      (let/ec jreturn
        (set! _rotationAnimation (JR.get-field f_animation this))
        (JR.send _rotationAnimation jm_nextRotationX_0))))
    (define/override (jm_previousRotationX_0)
    (let ([_rotationAnimation JR.null])
      (let/ec jreturn
        (set! _rotationAnimation (JR.get-field f_animation this))
        (JR.send _rotationAnimation jm_previousRotationX_0))))
    (define/override (jm_nextRotationZ_0)
    (let ([_rotationAnimation JR.null])
      (let/ec jreturn
        (set! _rotationAnimation (JR.get-field f_animation this))
        (JR.send _rotationAnimation jm_nextRotationZ_0))))
    (define/override (jm_previousRotationZ_0)
    (let ([_rotationAnimation JR.null])
      (let/ec jreturn
        (set! _rotationAnimation (JR.get-field f_animation this))
        (JR.send _rotationAnimation jm_previousRotationZ_0))))
    (define/override (jm_changeBasicColor_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_changeBasicColor_1 _basicColor))))
    (define/override (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getBasicColorP_0)))))
    (define/override (jm_getChangeBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getChangeBasicColor_0)))))
    (define/override (jm_getChangeColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getChangeColor_0)))))
    (define/override (jm_getColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getColor_0)))))
    (define/override (jm_getDx_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getDx_0)))))
    (define/override (jm_getDy_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getDy_0)))))
    (define/override (jm_isThreed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_isThreed_0)))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_nextFrame_0))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_reset_0))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_setFrame_1 _index))))
    (define/override (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getFrame_0)))))
    (define/override (jm_getAnimationSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getAnimationSize_0)))))
    (define/override (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getSize_0)))))
    (define/override (jm_previousFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_previousFrame_0))))
    (define/override (jm_isLastFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_isLastFrame_0)))))
    (define/override (jm_setSequence_1 _sequence)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_animation this) jm_setSequence_1 _sequence))))
    (define/override (jm_getSequence_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getSequence_0)))))
    (define/override (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_animation this) jm_getWidth_0)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_animation this) jm_paintXY_3 _graphics _x _y)))))
    (define/override (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_animation this) jm_paintThreedXYZ_4 _graphics _x _y _z)))))
    (define/override (jm_toString_0)
    (let ([_commonSeps JR.null][_image JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _image (JR.send (JR.get-field f_animationInterfaceFactoryInterface this) jm_getImage_0))
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (super jm_toString_0)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.send _image jm_getName_0)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_appendint_1 (JR.send _image jm_getWidth_0)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_appendint_1 (JR.send _image jm_getHeight_0)) jm_toString_0)))))))
(define (LazyImageRotationAnimation.jclassValue) LazyImageRotationAnimation%)
(JR.registerType "LazyImageRotationAnimation" LazyImageRotationAnimation%)

(JR.registerClass! LazyImageRotationAnimation% RotationAnimation% #f)

(define LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION 'jnone)
(define (LazyImageRotationAnimation.jstatic_SET_REAL_ANIMATION)
  (when (eq? LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION 'jnone) (set! LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION "setRealAnimation"))
  LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION)
(define (LazyImageRotationAnimation.jsetstatic_SET_REAL_ANIMATION value)
  (JR.clinitChain RotationAnimation%) (set! LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION value))

(define (LazyImageRotationAnimation.jinit_5 this _layoutIndex _instanceId _scaleProperties _animationInterfaceFactoryInterface _animationBehavior)
  (RotationAnimation.jinit_3 this (AngleInfo.jm_getInstance_1 (JR.get-field f_QUARTER_TOTAL_ANGLE (AngleFactory.jm_getInstance_0))) (CircularIndexUtil.jm_createInstance_1 4) _animationBehavior)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    (set-field! f_scaleProperties this (ScaleProperties.jstatic_instance))
    (let ([_imageCache JR.null][_logUtil JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_layoutIndex this _layoutIndex)
        (JR.set-field! f_instanceId this _instanceId)
        (JR.set-field! f_animationInterfaceFactoryInterface this _animationInterfaceFactoryInterface)
        (set! _imageCache (ImageCacheFactory.jm_getInstance_0))
        (JR.send _imageCache jm_add_1 this)
        (JR.set-field! f_scaleProperties this _scaleProperties)
        (JR.set-field! f_NULL_INDEX_ANIMATION this (JR.send (NullRotationAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
        (void)
        (JR.set-field! f_animation this (LazyImageRotationAnimation_ActualRotationAnimation.jnew_1 this _animationBehavior this)))))
(define (LazyImageRotationAnimation.jnew_5 _layoutIndex _instanceId _scaleProperties _animationInterfaceFactoryInterface _animationBehavior)
  (JR.clinitChain RotationAnimation%)
  (define this (new LazyImageRotationAnimation% [jclass "LazyImageRotationAnimation"]))
  (LazyImageRotationAnimation.jinit_5 this _layoutIndex _instanceId _scaleProperties _animationInterfaceFactoryInterface _animationBehavior)
  this)

(define LazyImageRotationAnimation_ActualRotationAnimation%
  (class RotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.LazyImageRotationAnimation_ActualRotationAnimation")
    (field [f_lazyImageRotationAnimation JR.null])
    (field [f_index 0])
    (field [f_jlocalOuter JR.null])
    (field [f_jcap_animationBehavior JR.null])
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
                (JR.set-field! f_index this _index))))
    (define/override (jm_getFrame_0)
    (let ()
      (let/ec jreturn
                (jreturn (JR.get-field f_index this)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_logUtil JR.null])
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (set! _logUtil (LogUtil.jm_getInstance_0))
                    (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
                    (JR.send (ImageCacheFactory.jm_getInstance_0) jm_insertFirst_1 (JR.get-field f_jlocalOuter this))
                    (JR.set-field! f_animation (JR.get-field f_lazyImageRotationAnimation this) (JR.get-field f_NULL_INDEX_ANIMATION (JR.get-field f_lazyImageRotationAnimation this)))))))
    (define/override (jm_paintThreedXYZ_4 _graphics _x _y _z)
    (let ([_logUtil JR.null])
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (set! _logUtil (LogUtil.jm_getInstance_0))
                    (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
                    (JR.send (ImageCacheFactory.jm_getInstance_0) jm_insertFirst_1 (JR.get-field f_jlocalOuter this))
                    (JR.set-field! f_animation (JR.get-field f_lazyImageRotationAnimation this) (JR.get-field f_NULL_INDEX_ANIMATION (JR.get-field f_lazyImageRotationAnimation this)))))))))
(define (LazyImageRotationAnimation_ActualRotationAnimation.jclassValue) LazyImageRotationAnimation_ActualRotationAnimation%)
(JR.registerType "LazyImageRotationAnimation_ActualRotationAnimation" LazyImageRotationAnimation_ActualRotationAnimation%)

(JR.registerClass! LazyImageRotationAnimation_ActualRotationAnimation% RotationAnimation% #f)

(define (LazyImageRotationAnimation_ActualRotationAnimation.jinit_1 this _lazyImageRotationAnimation)
  (RotationAnimation.jinit_3 this (AngleInfo.jm_getInstance_1 (JR.get-field f_QUARTER_TOTAL_ANGLE (AngleFactory.jm_getInstance_0))) (CircularIndexUtil.jm_createInstance_1 4) (JR.get-field f_jcap_animationBehavior this))
            
            
    (let ()
      (let/ec jreturn
                (void)
                (JR.set-field! f_lazyImageRotationAnimation this _lazyImageRotationAnimation))))
(define (LazyImageRotationAnimation_ActualRotationAnimation.jnew_1 jlocalOuter jcap_animationBehavior _lazyImageRotationAnimation)
  (JR.clinitChain RotationAnimation%)
  (define this (new LazyImageRotationAnimation_ActualRotationAnimation% [jclass "LazyImageRotationAnimation_ActualRotationAnimation"]))
  (set-field! f_jlocalOuter this jlocalOuter)
  (set-field! f_jcap_animationBehavior this jcap_animationBehavior)
  (LazyImageRotationAnimation_ActualRotationAnimation.jinit_1 this _lazyImageRotationAnimation)
  this)




