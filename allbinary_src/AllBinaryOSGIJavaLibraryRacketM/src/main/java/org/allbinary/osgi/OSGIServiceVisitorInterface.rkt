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
;; package org.allbinary.osgi

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/logic/util/visitor/VisitorInterface.rkt"
  "../../../java/lang/Boolean.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/logic/util/visitor/VisitorInterface.rkt"))

(define OSGIServiceVisitorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.osgi.OSGIServiceVisitorInterface")
    (define/public (jm_visit_1 _osgiServiceInterface)
      (raise (JR.newException "AbstractMethodError" "visit")))))
(define (OSGIServiceVisitorInterface.jclassValue) OSGIServiceVisitorInterface%)
(JR.registerType "OSGIServiceVisitorInterface" OSGIServiceVisitorInterface%)

(define (OSGIServiceVisitorInterface.jinit_0 this)
  (void))
(define (OSGIServiceVisitorInterface.jnew_0)
  (define this (new OSGIServiceVisitorInterface% [jclass "OSGIServiceVisitorInterface"]))
  (OSGIServiceVisitorInterface.jinit_0 this)
  this)



