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
;; package org.allbinary.logic.control.contraints.display.browser

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DisplayInBrowserContraintsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsData")))
(define (DisplayInBrowserContraintsData.jclassValue) DisplayInBrowserContraintsData%)
(JR.registerType "DisplayInBrowserContraintsData" DisplayInBrowserContraintsData%)

(define DisplayInBrowserContraintsData.jcell_NAME 'jnone)
(define (DisplayInBrowserContraintsData.jstatic_NAME)
  (when (eq? DisplayInBrowserContraintsData.jcell_NAME 'jnone) (set! DisplayInBrowserContraintsData.jcell_NAME "DISPLAYBROWSERCONSTRAINTS_NAME"))
  DisplayInBrowserContraintsData.jcell_NAME)
(define (DisplayInBrowserContraintsData.jsetstatic_NAME value) (set! DisplayInBrowserContraintsData.jcell_NAME value))

(define DisplayInBrowserContraintsData.jcell_FRAMEABLE 'jnone)
(define (DisplayInBrowserContraintsData.jstatic_FRAMEABLE)
  (when (eq? DisplayInBrowserContraintsData.jcell_FRAMEABLE 'jnone) (set! DisplayInBrowserContraintsData.jcell_FRAMEABLE "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE"))
  DisplayInBrowserContraintsData.jcell_FRAMEABLE)
(define (DisplayInBrowserContraintsData.jsetstatic_FRAMEABLE value) (set! DisplayInBrowserContraintsData.jcell_FRAMEABLE value))

(define DisplayInBrowserContraintsData.jcell_MOUNTABLE 'jnone)
(define (DisplayInBrowserContraintsData.jstatic_MOUNTABLE)
  (when (eq? DisplayInBrowserContraintsData.jcell_MOUNTABLE 'jnone) (set! DisplayInBrowserContraintsData.jcell_MOUNTABLE "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE"))
  DisplayInBrowserContraintsData.jcell_MOUNTABLE)
(define (DisplayInBrowserContraintsData.jsetstatic_MOUNTABLE value) (set! DisplayInBrowserContraintsData.jcell_MOUNTABLE value))

(define DisplayInBrowserContraintsData.jcell_QUICKFRAMEABLE 'jnone)
(define (DisplayInBrowserContraintsData.jstatic_QUICKFRAMEABLE)
  (when (eq? DisplayInBrowserContraintsData.jcell_QUICKFRAMEABLE 'jnone) (set! DisplayInBrowserContraintsData.jcell_QUICKFRAMEABLE "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE"))
  DisplayInBrowserContraintsData.jcell_QUICKFRAMEABLE)
(define (DisplayInBrowserContraintsData.jsetstatic_QUICKFRAMEABLE value) (set! DisplayInBrowserContraintsData.jcell_QUICKFRAMEABLE value))

(define DisplayInBrowserContraintsData.jcell_MOUNTABLELINK 'jnone)
(define (DisplayInBrowserContraintsData.jstatic_MOUNTABLELINK)
  (when (eq? DisplayInBrowserContraintsData.jcell_MOUNTABLELINK 'jnone) (set! DisplayInBrowserContraintsData.jcell_MOUNTABLELINK "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK"))
  DisplayInBrowserContraintsData.jcell_MOUNTABLELINK)
(define (DisplayInBrowserContraintsData.jsetstatic_MOUNTABLELINK value) (set! DisplayInBrowserContraintsData.jcell_MOUNTABLELINK value))

(define (DisplayInBrowserContraintsData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DisplayInBrowserContraintsData.jnew_0)
  (define this (new DisplayInBrowserContraintsData% [jclass "DisplayInBrowserContraintsData"]))
  (DisplayInBrowserContraintsData.jinit_0 this)
  this)



