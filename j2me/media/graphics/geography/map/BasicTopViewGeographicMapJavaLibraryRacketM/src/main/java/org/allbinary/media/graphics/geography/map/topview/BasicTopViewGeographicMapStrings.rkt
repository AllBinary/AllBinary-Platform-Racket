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
;; package org.allbinary.media.graphics.geography.map.topview

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicTopViewGeographicMapStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings")
    (field [f_DEFAULT JR.null])
    (field [f_OTHER JR.null])
    (field [f_WALL JR.null])
    (field [f_OFF_MAP JR.null])
    (field [f_FLOOR JR.null])
    (field [f_DOOR JR.null])
    (field [f_STAIRS_UP JR.null])
    (field [f_STAIRS_DOWN JR.null])))
(define (BasicTopViewGeographicMapStrings.jclassValue) BasicTopViewGeographicMapStrings%)
(JR.registerType "BasicTopViewGeographicMapStrings" BasicTopViewGeographicMapStrings%)

(define BasicTopViewGeographicMapStrings.jcell_instance 'jnone)
(define (BasicTopViewGeographicMapStrings.jstatic_instance)
  (when (eq? BasicTopViewGeographicMapStrings.jcell_instance 'jnone) (set! BasicTopViewGeographicMapStrings.jcell_instance (BasicTopViewGeographicMapStrings.jnew_0)))
  BasicTopViewGeographicMapStrings.jcell_instance)
(define (BasicTopViewGeographicMapStrings.jsetstatic_instance value) (set! BasicTopViewGeographicMapStrings.jcell_instance value))

(define (BasicTopViewGeographicMapStrings.jinit_0 this)
    (set-field! f_DEFAULT this "Default")
    (set-field! f_OTHER this "Other")
    (set-field! f_WALL this "Wall")
    (set-field! f_OFF_MAP this "OffMap")
    (set-field! f_FLOOR this "Floor")
    (set-field! f_DOOR this "Door")
    (set-field! f_STAIRS_UP this "StairsUp")
    (set-field! f_STAIRS_DOWN this "StairsDown")
  (void))
(define (BasicTopViewGeographicMapStrings.jnew_0)
  (define this (new BasicTopViewGeographicMapStrings% [jclass "BasicTopViewGeographicMapStrings"]))
  (BasicTopViewGeographicMapStrings.jinit_0 this)
  this)

(define (BasicTopViewGeographicMapStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicTopViewGeographicMapStrings.jstatic_instance)))))



