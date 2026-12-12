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
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt")
(lazy-require ["../../../../../org/allbinary/animation/AnimationBehaviorFactory.rkt" (AnimationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.rkt" (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2)])
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory.rkt" (ResourceLoadingLevelFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/os/OperatingSystemFactory.rkt" (OperatingSystemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/image/ImageCompleteUtil.rkt" (ImageCompleteUtil.jm_getInstance_0)])
(lazy-require ["./TouchButtonBlankResource.rkt" (TouchButtonBlankResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonGenericActionResource.rkt" (TouchButtonGenericActionResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonStartResource.rkt" (TouchButtonStartResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonUpResource.rkt" (TouchButtonUpResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonDownResource.rkt" (TouchButtonDownResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonTurnLeftResource.rkt" (TouchButtonTurnLeftResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonTurnRightResource.rkt" (TouchButtonTurnRightResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonStrafeLeftResource.rkt" (TouchButtonStrafeLeftResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonStrafeRightResource.rkt" (TouchButtonStrafeRightResource.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"))

(define TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory%
  (class BaseResourceAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory")
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (JR.send this jm_initImageCache_2 (ImageCacheFactory.jm_getInstance_0) _level))))
    (define/override (jm_initImageCache_2 _imageCache _level)
    (let ([_portion JR.null][_loadingString JR.null][_index JR.null][_progressCanvas JR.null][_touchButtonBlankResource JR.null][_touchButtonGenericActionResource JR.null][_touchButtonStartResource JR.null][_touchButtonUpResource JR.null][_touchButtonDownResource JR.null][_touchButtonTurnLeftResource JR.null][_touchButtonTurnRightResource JR.null][_touchButtonStrafeLeftResource JR.null][_touchButtonStrafeRightResource JR.null][_touchButtonBlankResourceImage JR.null][_touchButtonGenericActionResourceImage JR.null][_touchButtonStartResourceImage JR.null][_touchButtonUpResourceImage JR.null][_touchButtonDownResourceImage JR.null][_touchButtonTurnLeftResourceImage JR.null][_touchButtonTurnRightResourceImage JR.null][_touchButtonStrafeLeftResourceImage JR.null][_touchButtonStrafeRightResourceImage JR.null][_nullAnimationFactory JR.null][_imageCompleteUtil JR.null][_touchButtonStartHintResource JR.null])
      (let/ec jreturn
        (when (JR.send this jm_isInitialized_0)
            (begin
            (jreturn (void))))
        (set! _portion 140)
        (set! _loadingString (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send this jm_toString_0)) jm_append_1 " Loading: ") jm_toString_0))
        (set! _index 0)
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (set! _touchButtonBlankResource (TouchButtonBlankResource.jm_getInstance_0))
        (set! _touchButtonGenericActionResource (TouchButtonGenericActionResource.jm_getInstance_0))
        (set! _touchButtonStartResource (TouchButtonStartResource.jm_getInstance_0))
        (set! _touchButtonUpResource (TouchButtonUpResource.jm_getInstance_0))
        (set! _touchButtonDownResource (TouchButtonDownResource.jm_getInstance_0))
        (set! _touchButtonTurnLeftResource (TouchButtonTurnLeftResource.jm_getInstance_0))
        (set! _touchButtonTurnRightResource (TouchButtonTurnRightResource.jm_getInstance_0))
        (set! _touchButtonStrafeLeftResource (TouchButtonStrafeLeftResource.jm_getInstance_0))
        (set! _touchButtonStrafeRightResource (TouchButtonStrafeRightResource.jm_getInstance_0))
        (set! _touchButtonBlankResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonBlankResource)))
        (set! _touchButtonGenericActionResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonGenericActionResource)))
        (set! _touchButtonStartResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonStartResource)))
        (set! _touchButtonUpResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonUpResource)))
        (set! _touchButtonDownResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonDownResource)))
        (set! _touchButtonTurnLeftResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonTurnLeftResource)))
        (set! _touchButtonTurnRightResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonTurnRightResource)))
        (set! _touchButtonStrafeLeftResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonStrafeLeftResource)))
        (set! _touchButtonStrafeRightResourceImage (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_RESOURCE _touchButtonStrafeRightResource)))
        (set! _nullAnimationFactory (NullAnimationFactory.jm_getFactoryInstance_0))
        (when (JR.send (JR.send (OperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0) jm_isOverScan_0)
            (begin
            (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_HINT (TouchButtonStartResource.jm_getInstance_0)))))
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (set! _imageCompleteUtil (ImageCompleteUtil.jm_getInstance_0))
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonBlankResourceImage (JR.get-field f_RESOURCE _touchButtonBlankResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonBlankResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonBlankResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonBlankResource) _nullAnimationFactory)
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonGenericActionResourceImage (JR.get-field f_RESOURCE _touchButtonGenericActionResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonGenericActionResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonGenericActionResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonGenericActionResource) _nullAnimationFactory)
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonStartResourceImage (JR.get-field f_RESOURCE _touchButtonStartResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonStartResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonStartResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonUpResourceImage (JR.get-field f_RESOURCE _touchButtonUpResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonUpResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonUpResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonUpResource) _nullAnimationFactory)
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonDownResourceImage (JR.get-field f_RESOURCE _touchButtonDownResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonDownResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonDownResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonDownResource) _nullAnimationFactory)
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonTurnLeftResourceImage (JR.get-field f_RESOURCE _touchButtonTurnLeftResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonTurnLeftResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonTurnLeftResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonTurnLeftResource) _nullAnimationFactory)
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonTurnRightResourceImage (JR.get-field f_RESOURCE _touchButtonTurnRightResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonTurnRightResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonTurnRightResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonTurnRightResource) _nullAnimationFactory)
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonStrafeLeftResourceImage (JR.get-field f_RESOURCE _touchButtonStrafeLeftResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonStrafeLeftResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonStrafeLeftResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonStrafeLeftResource) _nullAnimationFactory)
        (JR.send _progressCanvas jm_addPortion_3 _portion _loadingString (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
        (JR.send _imageCompleteUtil jm_waitForImage_2 _touchButtonStrafeRightResourceImage (JR.get-field f_RESOURCE _touchButtonStrafeRightResource))
        (JR.send this jm_add_2 (JR.get-field f_RESOURCE _touchButtonStrafeRightResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonStrafeRightResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonStrafeRightResource) _nullAnimationFactory)
        (if (JR.send (JR.send (OperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0) jm_isOverScan_0)
            (begin
            (set! _touchButtonStartHintResource (JR.send _imageCache jm_getWithKey_1 (JR.get-field f_HINT (TouchButtonStartResource.jm_getInstance_0))))
            (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonStartResource) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 _touchButtonStartHintResource (AnimationBehaviorFactory.jm_getInstance_0))))
            (begin
            (JR.send this jm_add_2 (JR.get-field f_HINT _touchButtonStartResource) _nullAnimationFactory)))
        (super jm_init_1 _level))))
    (define/override (jm_isLoadingLevel_1 _level)
    (let ([_resourceLoadingLevelFactory JR.null])
      (let/ec jreturn
        (set! _resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (if (= _level (JR.send (JR.get-field f_LOAD_TOUCH _resourceLoadingLevelFactory) jm_getLevel_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn (super jm_isLoadingLevel_1 _level)))))))
    (define/override (jm_isFeature_0)
    (let ()
      (let/ec jreturn
        (if (not (JR.send (Features.jm_getInstance_0) jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))))
(define (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jclassValue) TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory% BaseResourceAnimationInterfaceFactoryInterfaceFactory% #f)

(define (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_1 this _name)
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this _name (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jnew_1 _name)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory% [jclass "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory"]))
  (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_1 this _name)
  this)

(define (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jm_createFactory_0)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jnew_1 "TouchButton Animations")))))



