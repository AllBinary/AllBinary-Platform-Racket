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
;; package org.allbinary.layer.event

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(lazy-require ["../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define LayerManagerEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.event.LayerManagerEvent")
    (field [f_layerInterface JR.null])
    (field [f_crud JR.null])
    (define/public (jm_getLayerInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_layerInterface this)))))
    (define/public (jm_setLayerInterface_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layerInterface this _layerInterface))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "LayerManagerEvent: \n")
        (JR.send _stringBuffer jm_append_1 "LayerInterface: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getLayerInterface_0) jm_toString_0))
        (JR.send _stringBuffer jm_append_1 "\nCRUD: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_crud this))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (LayerManagerEvent.jclassValue) LayerManagerEvent%)
(JR.registerType "LayerManagerEvent" LayerManagerEvent%)

(JR.registerClass! LayerManagerEvent% AllBinaryEventObject% #f)

(define (LayerManagerEvent.jinit_2 this _layerManager _crud)
  (AllBinaryEventObject.jinit_1 this _layerManager)
    (set-field! f_layerInterface this (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_crud this _crud))))
(define (LayerManagerEvent.jnew_2 _layerManager _crud)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new LayerManagerEvent% [jclass "LayerManagerEvent"]))
  (LayerManagerEvent.jinit_2 this _layerManager _crud)
  this)



