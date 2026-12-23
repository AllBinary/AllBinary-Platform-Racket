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
;; package org.allbinary.input.automation.osgi

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../bundle/input/automation/InputAutomationBundleActivator.rkt" (InputAutomationBundleActivator.jm_getBundleContext_0)])
(lazy-require ["../../../../../org/allbinary/gui/dialog/BasicTextJDialog.rkt" (BasicTextJDialog.jnew_1)])
(provide (all-defined-out))

(define DesktopBundle%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.osgi.DesktopBundle")
    (field [f_bundle JR.null])
    (define/public (jm_start_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_bundle this) jm_start_0))))))
(define (DesktopBundle.jclassValue) DesktopBundle%)
(JR.registerType "DesktopBundle" DesktopBundle%)

(define DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME 'jnone)
(define (DesktopBundle.jstatic_DESKTOP_SYMBOLIC_NAME)
  (when (eq? DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME 'jnone) (set! DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME "org.knopflerfish.bundle.desktop"))
  DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME)
(define (DesktopBundle.jsetstatic_DESKTOP_SYMBOLIC_NAME value) (set! DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME value))

(define (DesktopBundle.jinit_0 this)
    
    (let ([_bundleContext JR.null][_textJDialog JR.null][_bundleArray JR.null][_bundle JR.null][_symbolicName JR.null][_index JR.null])
      (let/ec jreturn
        (set! _bundleContext (InputAutomationBundleActivator.jm_getBundleContext_0))
        (if (not (JR.null? _bundleContext))
            (begin
            (set! _bundleArray (JR.send _bundleContext jm_getBundles_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _bundleArray))
                    (let/ec jcontinue
                (set! _bundle (vector-ref _bundleArray _index))
                (set! _symbolicName (JR.send _bundle jm_getSymbolicName_0))
                (when (eq? (JR.compareTo _symbolicName (DesktopBundle.jstatic_DESKTOP_SYMBOLIC_NAME)) 0)
                    (begin
                    (JR.set-field! f_bundle this _bundle))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (set! _textJDialog (BasicTextJDialog.jnew_1 "BundlContext is Null"))
            (JR.send _textJDialog jm_setVisible_1 #t))))))
(define (DesktopBundle.jnew_0)
  (define this (new DesktopBundle% [jclass "DesktopBundle"]))
  (DesktopBundle.jinit_0 this)
  this)



