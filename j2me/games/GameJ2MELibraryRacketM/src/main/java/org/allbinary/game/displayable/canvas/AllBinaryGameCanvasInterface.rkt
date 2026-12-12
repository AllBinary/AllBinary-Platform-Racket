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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/displayable/DisplayableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/displayable/DisplayableInterface.rkt"))

(define AllBinaryGameCanvasInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface")
    (define/public (jm_getLayerManager_0)
      (raise (JR.newException "AbstractMethodError" "getLayerManager")))))
(define (AllBinaryGameCanvasInterface.jclassValue) AllBinaryGameCanvasInterface%)
(JR.registerType "AllBinaryGameCanvasInterface" AllBinaryGameCanvasInterface%)

(define (AllBinaryGameCanvasInterface.jinit_0 this)
  (void))
(define (AllBinaryGameCanvasInterface.jnew_0)
  (define this (new AllBinaryGameCanvasInterface% [jclass "AllBinaryGameCanvasInterface"]))
  (AllBinaryGameCanvasInterface.jinit_0 this)
  this)



