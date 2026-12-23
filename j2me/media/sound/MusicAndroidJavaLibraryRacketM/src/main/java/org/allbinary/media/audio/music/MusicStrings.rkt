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
;; package org.allbinary.media.audio.music

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MusicStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.MusicStrings")
    (field [f_SONG_EXTRA JR.null])
    (field [f_LEFT_VOLUME JR.null])
    (field [f_RIGHT_VOLUME JR.null])))
(define (MusicStrings.jclassValue) MusicStrings%)
(JR.registerType "MusicStrings" MusicStrings%)

(define MusicStrings.jcell_instance 'jnone)
(define (MusicStrings.jstatic_instance)
  (when (eq? MusicStrings.jcell_instance 'jnone) (set! MusicStrings.jcell_instance (MusicStrings.jnew_0)))
  MusicStrings.jcell_instance)
(define (MusicStrings.jsetstatic_instance value) (set! MusicStrings.jcell_instance value))

(define (MusicStrings.jinit_0 this)
    (set-field! f_SONG_EXTRA this "SONG")
    (set-field! f_LEFT_VOLUME this "LEFT_VOLUME")
    (set-field! f_RIGHT_VOLUME this "RIGHT_VOLUME")
  (void))
(define (MusicStrings.jnew_0)
  (define this (new MusicStrings% [jclass "MusicStrings"]))
  (MusicStrings.jinit_0 this)
  this)

(define (MusicStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (MusicStrings.jstatic_instance)))))



