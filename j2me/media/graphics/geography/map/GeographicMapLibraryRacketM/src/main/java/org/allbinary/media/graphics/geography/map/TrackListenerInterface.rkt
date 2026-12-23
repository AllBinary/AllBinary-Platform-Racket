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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TrackListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.TrackListenerInterface")
    (define/public (jm_finished_1 _layerInterface)
      (raise (JR.newException "AbstractMethodError" "finished")))))
(define (TrackListenerInterface.jclassValue) TrackListenerInterface%)
(JR.registerType "TrackListenerInterface" TrackListenerInterface%)

(define (TrackListenerInterface.jinit_0 this)
  (void))
(define (TrackListenerInterface.jnew_0)
  (define this (new TrackListenerInterface% [jclass "TrackListenerInterface"]))
  (TrackListenerInterface.jinit_0 this)
  this)



