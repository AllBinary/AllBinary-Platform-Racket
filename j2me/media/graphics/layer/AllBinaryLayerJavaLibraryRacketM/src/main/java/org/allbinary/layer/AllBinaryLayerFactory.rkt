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
;; package org.allbinary.layer

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./AllBinaryLayerFactoryInterface.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/view/ViewPosition.rkt" (ViewPosition.jm_getInstanceD_0)])
(lazy-require ["./AllBinaryLayer.rkt" (AllBinaryLayer.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryLayerFactoryInterface.rkt"))

(define AllBinaryLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.AllBinaryLayerFactory")
    (field [f_rectangle JR.null])
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinaryLayer.jnew_3 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_rectangle this) (ViewPosition.jm_getInstanceD_0))))))))
(define (AllBinaryLayerFactory.jclassValue) AllBinaryLayerFactory%)
(JR.registerType "AllBinaryLayerFactory" AllBinaryLayerFactory%)

(define (AllBinaryLayerFactory.jinit_1 this _rectangle)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rectangle this _rectangle))))
(define (AllBinaryLayerFactory.jnew_1 _rectangle)
  (define this (new AllBinaryLayerFactory% [jclass "AllBinaryLayerFactory"]))
  (AllBinaryLayerFactory.jinit_1 this _rectangle)
  this)



