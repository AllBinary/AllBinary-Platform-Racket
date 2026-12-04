#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define RTSLayerEvent%
  (class AllBinaryEventObject%
    (super-new)
    (field [f_rtsLayer JR.null])
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 "RTSLayerEvent: \n")
        (send _stringBuffer jm_append_1 "RTSLayer: ")
        (send _stringBuffer jm_append_1 (send (send this jm_getRtsLayer_0) jm_toString_0))
        (jreturn (send _stringBuffer jm_toString_0)))))
    (define/public (jm_getRtsLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_rtsLayer this)))))
    (define/public (jm_setRtsLayer_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (set-field! f_rtsLayer this _rtsLayer))))))
(define (RTSLayerEvent.jclassValue) RTSLayerEvent%)

(JR.registerClass! RTSLayerEvent% AllBinaryEventObject% #f)

(define (RTSLayerEvent.jinit_1 this _rtsLayer)
  (AllBinaryEventObject.jinit_1 this _rtsLayer)
    (set-field! f_rtsLayer this (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (let ()
      (let/ec jreturn
        (void))))
(define (RTSLayerEvent.jnew_1 _rtsLayer)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new RTSLayerEvent% [jclass "RTSLayerEvent"]))
  (RTSLayerEvent.jinit_1 this _rtsLayer)
  this)



