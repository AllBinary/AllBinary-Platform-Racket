#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/media/audio/music/BaseMusicService.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/audio/music/BaseMusicService.rkt"))

(define MusicService%
  (class BaseMusicService%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.MusicService")))
(define (MusicService.jclassValue) MusicService%)
(JR.registerType "MusicService" MusicService%)

(JR.registerClass! MusicService% BaseMusicService% #f)

(define (MusicService.jinit_0 this)
  (BaseMusicService.jinit_0 this)
  (void))
(define (MusicService.jnew_0)
  (JR.clinitChain BaseMusicService%)
  (define this (new MusicService% [jclass "MusicService"]))
  (MusicService.jinit_0 this)
  this)



