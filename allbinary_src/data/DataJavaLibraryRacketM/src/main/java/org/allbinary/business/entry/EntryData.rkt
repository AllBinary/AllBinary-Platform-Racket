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
;; package org.allbinary.business.entry

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define EntryData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.entry.EntryData")
    (field [f_ID JR.null])
    (field [f_ENCRYPTION JR.null])
    (field [f_TIMECREATED JR.null])
    (field [f_LASTMODIFIED JR.null])
    (field [f_DEFAULT JR.null])
    (field [f_SPECIAL JR.null])
    (field [f_ENABLE JR.null])
    (field [f_YES JR.null])
    (field [f_NO JR.null])))
(define (EntryData.jclassValue) EntryData%)
(JR.registerType "EntryData" EntryData%)

(define EntryData.jcell_instance 'jnone)
(define (EntryData.jstatic_instance)
  (when (eq? EntryData.jcell_instance 'jnone) (set! EntryData.jcell_instance (EntryData.jnew_0)))
  EntryData.jcell_instance)
(define (EntryData.jsetstatic_instance value) (set! EntryData.jcell_instance value))

(define (EntryData.jinit_0 this)
    (set-field! f_ID this "ENTRY_ID")
    (set-field! f_ENCRYPTION this "ENTRY_ENCRYPTION")
    (set-field! f_TIMECREATED this "ENTRY_TIMECREATED")
    (set-field! f_LASTMODIFIED this "ENTRY_LASTMODIFIED")
    (set-field! f_DEFAULT this "ENTRY_DEFAULT")
    (set-field! f_SPECIAL this "ENTRY_SPECIAL")
    (set-field! f_ENABLE this "ENTRY_ENABLE")
    (set-field! f_YES this "Yes")
    (set-field! f_NO this "No")
    (let ()
      (let/ec jreturn (void))))
(define (EntryData.jnew_0)
  (define this (new EntryData% [jclass "EntryData"]))
  (EntryData.jinit_0 this)
  this)

(define (EntryData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (EntryData.jstatic_instance)))))



