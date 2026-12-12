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
;; package org.allbinary.graphics.paint

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/init/InitInterface.rkt"
  "../../../../org/allbinary/init/UpdateInterface.rkt"
  "./PaintableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/init/InitInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/init/UpdateInterface.rkt"))
(provide (all-from-out "./PaintableInterface.rkt"))

(define InitUpdatePaintableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.paint.InitUpdatePaintableInterface")))
(define (InitUpdatePaintableInterface.jclassValue) InitUpdatePaintableInterface%)
(JR.registerType "InitUpdatePaintableInterface" InitUpdatePaintableInterface%)

(define (InitUpdatePaintableInterface.jinit_0 this)
  (void))
(define (InitUpdatePaintableInterface.jnew_0)
  (define this (new InitUpdatePaintableInterface% [jclass "InitUpdatePaintableInterface"]))
  (InitUpdatePaintableInterface.jinit_0 this)
  this)



