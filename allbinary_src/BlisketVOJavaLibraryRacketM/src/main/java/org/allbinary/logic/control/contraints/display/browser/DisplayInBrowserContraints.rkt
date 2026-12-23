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
  "../../../../../../../allbinary_java.rkt"
  "./DisplayInBrowserContraintsInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./DisplayInBrowserContraintsInterface.rkt"))

(define DisplayInBrowserContraints%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints")
    (field [f_frameable #f])
    (field [f_mountable #f])
    (field [f_quickFrameable #f])
    (field [f_mountedLink JR.null])
    (define/public (jm_isMountable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mountable this)))))
    (define/public (jm_setMountable_1 _mountable)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mountable this _mountable))))
    (define/public (jm_isFrameable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frameable this)))))
    (define/public (jm_setFrameable_1 _frameable)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_frameable this _frameable))))
    (define/public (jm_isQuickFrameable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_quickFrameable this)))))
    (define/public (jm_setQuickFrameable_1 _quickFrameable)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_quickFrameable this _quickFrameable))))
    (define/public (jm_getMountedLink_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mountedLink this)))))
    (define/public (jm_setMountedLink_1 _mountedLink)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mountedLink this _mountedLink))))))
(define (DisplayInBrowserContraints.jclassValue) DisplayInBrowserContraints%)
(JR.registerType "DisplayInBrowserContraints" DisplayInBrowserContraints%)

(define (DisplayInBrowserContraints.jinit_1 this _node)
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (DisplayInBrowserContraints.jnew_1 _node)
  (define this (new DisplayInBrowserContraints% [jclass "DisplayInBrowserContraints"]))
  (DisplayInBrowserContraints.jinit_1 this _node)
  this)



