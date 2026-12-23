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
;; package org.allbinary.logic.visual.dhtml.html.table

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define HtmlTableData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.table.HtmlTableData")
    (field [f_LEFT JR.null])
    (field [f_RIGHT JR.null])
    (field [f_NONE JR.null])
    (field [f_TOP JR.null])
    (field [f_BOTTOM JR.null])
    (field [f_TOPBOT JR.null])
    (field [f_SIDES JR.null])
    (field [f_ALL JR.null])
    (field [f_BORDERED JR.null])
    (field [f_BASIC JR.null])
    (field [f_ROWS JR.null])
    (field [f_FRAMES JR.null])))
(define (HtmlTableData.jclassValue) HtmlTableData%)
(JR.registerType "HtmlTableData" HtmlTableData%)

(define HtmlTableData.jcell_instance 'jnone)
(define (HtmlTableData.jstatic_instance)
  (when (eq? HtmlTableData.jcell_instance 'jnone) (set! HtmlTableData.jcell_instance (HtmlTableData.jnew_0)))
  HtmlTableData.jcell_instance)
(define (HtmlTableData.jsetstatic_instance value) (set! HtmlTableData.jcell_instance value))

(define (HtmlTableData.jinit_0 this)
    (set-field! f_LEFT this (JR.get-field f_LEFT (CommonStrings.jm_getInstance_0)))
    (set-field! f_RIGHT this (JR.get-field f_RIGHT (CommonStrings.jm_getInstance_0)))
    (set-field! f_NONE this "none")
    (set-field! f_TOP this "top")
    (set-field! f_BOTTOM this "bottom")
    (set-field! f_TOPBOT this "topbot")
    (set-field! f_SIDES this "sides")
    (set-field! f_ALL this "all")
    (set-field! f_BORDERED this "border")
    (set-field! f_BASIC this "basic")
    (set-field! f_ROWS this "rows")
    (set-field! f_FRAMES this (vector (JR.get-field f_NONE this) (JR.get-field f_TOP this) (JR.get-field f_BOTTOM this) (JR.get-field f_TOPBOT this) (JR.get-field f_SIDES this) (JR.get-field f_ALL this) (JR.get-field f_BORDERED this)))
  (void))
(define (HtmlTableData.jnew_0)
  (define this (new HtmlTableData% [jclass "HtmlTableData"]))
  (HtmlTableData.jinit_0 this)
  this)

(define (HtmlTableData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HtmlTableData.jstatic_instance)))))



