#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
(provide (all-defined-out))

(define SpriteFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.SpriteFactoryInterface")
    (define/public (jm_createSprite_3 _image _frameWidth _frameHeight)
      (raise (JR.newException "AbstractMethodError" "createSprite")))))
(define (SpriteFactoryInterface.jclassValue) SpriteFactoryInterface%)
(JR.registerType "SpriteFactoryInterface" SpriteFactoryInterface%)

(define (SpriteFactoryInterface.jinit_0 this)
  (void))
(define (SpriteFactoryInterface.jnew_0)
  (define this (new SpriteFactoryInterface% [jclass "SpriteFactoryInterface"]))
  (SpriteFactoryInterface.jinit_0 this)
  this)



