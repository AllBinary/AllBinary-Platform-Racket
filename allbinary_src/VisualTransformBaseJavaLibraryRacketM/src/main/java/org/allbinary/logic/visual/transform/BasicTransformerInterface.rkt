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
;; package org.allbinary.logic.visual.transform

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/InputStream.rkt"
  "../../../../../org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface.rkt"))

(define BasicTransformerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.BasicTransformerInterface")
    (define/public (jm_setInputStream_1 _inputStream)
      (raise (JR.newException "AbstractMethodError" "setInputStream")))
    (define/public (jm_setURIResolver_1 _uriResolver)
      (raise (JR.newException "AbstractMethodError" "setURIResolver")))
    (define/public (jm_getStreamSource_0)
      (raise (JR.newException "AbstractMethodError" "getStreamSource")))
    (define/public (jm_getInputStream_0)
      (raise (JR.newException "AbstractMethodError" "getInputStream")))
    (define/public (jm_getURIResolver_0)
      (raise (JR.newException "AbstractMethodError" "getURIResolver")))
    (define/public (jm_translate_1 _xmlDocumentStr)
      (raise (JR.newException "AbstractMethodError" "translate")))))
(define (BasicTransformerInterface.jclassValue) BasicTransformerInterface%)
(JR.registerType "BasicTransformerInterface" BasicTransformerInterface%)

(define (BasicTransformerInterface.jinit_0 this)
  (void))
(define (BasicTransformerInterface.jnew_0)
  (define this (new BasicTransformerInterface% [jclass "BasicTransformerInterface"]))
  (BasicTransformerInterface.jinit_0 this)
  this)



