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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GeographicMapCellHistoryProgressBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgressBase")
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isAnyProgress_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (GeographicMapCellHistoryProgressBase.jclassValue) GeographicMapCellHistoryProgressBase%)
(JR.registerType "GeographicMapCellHistoryProgressBase" GeographicMapCellHistoryProgressBase%)

(define GeographicMapCellHistoryProgressBase.jcell_instance 'jnone)
(define (GeographicMapCellHistoryProgressBase.jstatic_instance)
  (when (eq? GeographicMapCellHistoryProgressBase.jcell_instance 'jnone) (set! GeographicMapCellHistoryProgressBase.jcell_instance (GeographicMapCellHistoryProgressBase.jnew_0)))
  GeographicMapCellHistoryProgressBase.jcell_instance)
(define (GeographicMapCellHistoryProgressBase.jsetstatic_instance value) (set! GeographicMapCellHistoryProgressBase.jcell_instance value))

(define (GeographicMapCellHistoryProgressBase.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GeographicMapCellHistoryProgressBase.jnew_0)
  (define this (new GeographicMapCellHistoryProgressBase% [jclass "GeographicMapCellHistoryProgressBase"]))
  (GeographicMapCellHistoryProgressBase.jinit_0 this)
  this)

(define (GeographicMapCellHistoryProgressBase.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GeographicMapCellHistoryProgressBase.jstatic_instance)))))



