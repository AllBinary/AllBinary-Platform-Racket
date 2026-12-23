#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.terrain

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./TerrainEventListenerInterface.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./TerrainEventListenerInterface.rkt"))

(define TerrainEventListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.terrain.TerrainEventListener")
    (field [f_list JR.null])
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onTerrainEvent_1 _terrainEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_clear_0)
        (JR.send (JR.get-field f_list this) jm_add_1 _terrainEvent))))
    (define/public (jm_getList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_list this)))))))
(define (TerrainEventListener.jclassValue) TerrainEventListener%)
(JR.registerType "TerrainEventListener" TerrainEventListener%)

(define (TerrainEventListener.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
  (void))
(define (TerrainEventListener.jnew_0)
  (define this (new TerrainEventListener% [jclass "TerrainEventListener"]))
  (TerrainEventListener.jinit_0 this)
  this)



