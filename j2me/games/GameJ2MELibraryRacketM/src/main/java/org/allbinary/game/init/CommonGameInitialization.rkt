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
;; package org.allbinary.game.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BaseGameInitialization.rkt")
(lazy-require ["../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory.rkt" (ResourceLoadingLevelFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseGameInitialization.rkt"))

(define CommonGameInitialization%
  (class BaseGameInitialization%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.CommonGameInitialization")
    (inherit/super jm_resourceInitialization_1)
    (field [f_commonStrings JR.null])
    (define/override (jm_init_3 _abeClientInformation _commandListener _level)
    (let ([_resourceLoadingLevelFactory JR.null][_progressCanvas JR.null])
      (let/ec jreturn
        (super jm_init_3 _abeClientInformation _commandListener _level)
        (set! _resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (when (and (not (JR.send this jm_isGameInitialized_0)) (= _level (JR.send (JR.get-field f_LOAD_ALL _resourceLoadingLevelFactory) jm_getLevel_0)))
            (begin
            (JR.send this jm_setGameInitialized_1 #t)
            (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_init_0)
            (JR.send _progressCanvas jm_addNormalPortion_2 50 "Integers")
            (JR.send (PointFactory.jm_getInstance_0) jm_init_0)
            (JR.send _progressCanvas jm_addNormalPortion_2 50 "Points")
            (AngleFactory.jm_getInstance_0)
            (JR.send _progressCanvas jm_addNormalPortion_2 50 "Angles")
            (JR.send this jm_initGame_0)
            (JR.send (vector-ref (JR.get-field f_resourceInitializationArray this) (JR.get-field f_GAME_RESOURCES this)) jm_init_0)))
        (super jm_resourceInitialization_1 _level))))
    (define/public (jm_initGame_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))))
(define (CommonGameInitialization.jclassValue) CommonGameInitialization%)
(JR.registerType "CommonGameInitialization" CommonGameInitialization%)

(JR.registerClass! CommonGameInitialization% BaseGameInitialization% #f)

(define (CommonGameInitialization.jinit_2 this _resourceInitializationArray _portion)
  (BaseGameInitialization.jinit_2 this _resourceInitializationArray _portion)
    (JR.set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (CommonGameInitialization.jnew_2 _resourceInitializationArray _portion)
  (JR.clinitChain BaseGameInitialization%)
  (define this (new CommonGameInitialization% [jclass "CommonGameInitialization"]))
  (CommonGameInitialization.jinit_2 this _resourceInitializationArray _portion)
  this)



