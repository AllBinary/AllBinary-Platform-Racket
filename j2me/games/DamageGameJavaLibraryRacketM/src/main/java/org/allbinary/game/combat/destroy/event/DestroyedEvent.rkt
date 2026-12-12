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
;; package org.allbinary.game.combat.destroy.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(lazy-require ["../../../../../../org/allbinary/game/displayable/canvas/NullGameCanvas.rkt" (NullGameCanvas.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./DestroyedEventHandler.rkt" (DestroyedEventHandler.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define DestroyedEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.combat.destroy.event.DestroyedEvent")
    (field [f_allBinaryGameCanvas JR.null])
    (field [f_allBinaryLayerInterface JR.null])
    (define/public (jm_getAllBinaryGameCanvas_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_allBinaryGameCanvas this)))))
    (define/public (jm_getLayerInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_allBinaryLayerInterface this)))))
    (define/public (jm_setAllBinaryGameCanvas_1 _allBinaryGameCanvas)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allBinaryGameCanvas this _allBinaryGameCanvas))))
    (define/public (jm_setLayerInterfaceForCircularStaticPool_1 _allBinaryLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allBinaryLayerInterface this _allBinaryLayerInterface))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "DestroyedEvent: \n")
        (JR.send _stringBuffer jm_append_1 "AllBinaryLayerInterface: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_allBinaryLayerInterface this) jm_toString_0))
        (JR.send _stringBuffer jm_append_1 "\nAllBinaryGameCanvas: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.send this jm_getAllBinaryGameCanvas_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (DestroyedEvent.jclassValue) DestroyedEvent%)
(JR.registerType "DestroyedEvent" DestroyedEvent%)

(JR.registerClass! DestroyedEvent% AllBinaryEventObject% #f)

(define (DestroyedEvent.jinit_1 this _combatGameCanvas)
  (AllBinaryEventObject.jinit_1 this (DestroyedEventHandler.jm_getInstance_0))
    (set-field! f_allBinaryGameCanvas this (NullGameCanvas.jm_getInstance_0))
    (set-field! f_allBinaryLayerInterface this (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setAllBinaryGameCanvas_1 _combatGameCanvas))))
(define (DestroyedEvent.jnew_1 _combatGameCanvas)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new DestroyedEvent% [jclass "DestroyedEvent"]))
  (DestroyedEvent.jinit_1 this _combatGameCanvas)
  this)



