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
;; package org.allbinary.game.terrain

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./BasicTerrainInfo.rkt" (BasicTerrainInfo.jstatic_NULL_BASIC_TERRAIN_INFO)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define TerrainEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.terrain.TerrainEvent")
    (field [f_basicTerrainInfo JR.null])
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "TerrainEvent: \n")
        (JR.send _stringBuffer jm_append_1 "LayerInterface: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_basicTerrainInfo this) jm_toString_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_getBasicTerrainInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicTerrainInfo this)))))
    (define/public (jm_setBasicTerrainInfo_1 _basicTerrainInfo)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicTerrainInfo this _basicTerrainInfo))))
    (define/public (jm_setBasicTerrainInfoForCircularStaticPool_1 _basicTerrainInfo)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicTerrainInfo this _basicTerrainInfo))))))
(define (TerrainEvent.jclassValue) TerrainEvent%)
(JR.registerType "TerrainEvent" TerrainEvent%)

(JR.registerClass! TerrainEvent% AllBinaryEventObject% #f)

(define (TerrainEvent.jinit_1 this _basicTerrainInfo)
  (AllBinaryEventObject.jinit_1 this _basicTerrainInfo)
    (set-field! f_basicTerrainInfo this (BasicTerrainInfo.jstatic_NULL_BASIC_TERRAIN_INFO))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setBasicTerrainInfo_1 (JR.get-field f_basicTerrainInfo this)))))
(define (TerrainEvent.jnew_1 _basicTerrainInfo)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new TerrainEvent% [jclass "TerrainEvent"]))
  (TerrainEvent.jinit_1 this _basicTerrainInfo)
  this)



