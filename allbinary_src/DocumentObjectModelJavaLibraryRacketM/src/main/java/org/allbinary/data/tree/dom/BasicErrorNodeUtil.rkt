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
;; package org.allbinary.data.tree.dom

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/business/error/ErrorData.rkt" (ErrorData.jm_getInstance_0)])
(lazy-require ["./ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(provide (all-defined-out))

(define BasicErrorNodeUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.BasicErrorNodeUtil")))
(define (BasicErrorNodeUtil.jclassValue) BasicErrorNodeUtil%)
(JR.registerType "BasicErrorNodeUtil" BasicErrorNodeUtil%)

(define (BasicErrorNodeUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicErrorNodeUtil.jnew_0)
  (define this (new BasicErrorNodeUtil% [jclass "BasicErrorNodeUtil"]))
  (BasicErrorNodeUtil.jinit_0 this)
  this)

(define (BasicErrorNodeUtil.jm_get_2 _document _errorText)
    (let ([_node JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise (JR.newException "Exception" "Error Node Creation Failure"))))])
            (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_NAME (ErrorData.jm_getInstance_0))))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_TEXT (ErrorData.jm_getInstance_0)) _errorText))
            (jreturn _node)))))



