#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define SelectBuildingSound%
  (class CompositeSound%
    (super-new)))
(define (SelectBuildingSound.jclassValue) SelectBuildingSound%)

(define SelectBuildingSound.jcell_soundInterface 'jnone)
(define (SelectBuildingSound.jstatic_soundInterface)
  (when (eq? SelectBuildingSound.jcell_soundInterface 'jnone) (set! SelectBuildingSound.jcell_soundInterface (SelectBuildingSound.jnew_0)))
  SelectBuildingSound.jcell_soundInterface)
(define (SelectBuildingSound.jsetstatic_soundInterface value) (set! SelectBuildingSound.jcell_soundInterface value))

(define (SelectBuildingSound.jinit_0 this)
  (JR.superInit this 'jsuper_1 "resource:/wav/select_building.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (SelectBuildingSound.jnew_0)
  (define this (new SelectBuildingSound% [jclass "SelectBuildingSound"]))
  (SelectBuildingSound.jinit_0 this)
  this)

(define (SelectBuildingSound.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SelectBuildingSound.jstatic_soundInterface)))))



