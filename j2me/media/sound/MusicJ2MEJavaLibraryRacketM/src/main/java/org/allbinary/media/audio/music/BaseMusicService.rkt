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
;; package org.allbinary.media.audio.music

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BaseMusicService%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.BaseMusicService")))
(define (BaseMusicService.jclassValue) BaseMusicService%)
(JR.registerType "BaseMusicService" BaseMusicService%)

(define (BaseMusicService.jinit_0 this)
  (void))
(define (BaseMusicService.jnew_0)
  (define this (new BaseMusicService% [jclass "BaseMusicService"]))
  (BaseMusicService.jinit_0 this)
  this)



