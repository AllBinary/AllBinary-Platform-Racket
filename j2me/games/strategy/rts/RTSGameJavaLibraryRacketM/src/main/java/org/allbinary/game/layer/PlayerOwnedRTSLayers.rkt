#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define PlayerOwnedRTSLayers%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.PlayerOwnedRTSLayers")
    (field [f_rtsLayerList JR.null])
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "All: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.get-field f_rtsLayerList this) jm_size_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (PlayerOwnedRTSLayers.jclassValue) PlayerOwnedRTSLayers%)
(JR.registerType "PlayerOwnedRTSLayers" PlayerOwnedRTSLayers%)

(define (PlayerOwnedRTSLayers.jinit_0 this)
    (set-field! f_rtsLayerList this (BasicArrayListD.jnew_0))
  (void))
(define (PlayerOwnedRTSLayers.jnew_0)
  (define this (new PlayerOwnedRTSLayers% [jclass "PlayerOwnedRTSLayers"]))
  (PlayerOwnedRTSLayers.jinit_0 this)
  this)



