#lang racket/base
;; Generated Code Do Not Modify
;; package javax.microedition.lcdui

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./CommandListener.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CommandListener.rkt"))

(define NullCommandListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "javax.microedition.lcdui.NullCommandListener")
    (define/public (jm_commandAction_2 _c _d)
    (let ()
      (let/ec jreturn (void))))))
(define (NullCommandListener.jclassValue) NullCommandListener%)
(JR.registerType "NullCommandListener" NullCommandListener%)

(define NullCommandListener.jcell_NULL_COMMAND_LISTENER 'jnone)
(define (NullCommandListener.jstatic_NULL_COMMAND_LISTENER)
  (when (eq? NullCommandListener.jcell_NULL_COMMAND_LISTENER 'jnone) (set! NullCommandListener.jcell_NULL_COMMAND_LISTENER (NullCommandListener.jnew_0)))
  NullCommandListener.jcell_NULL_COMMAND_LISTENER)
(define (NullCommandListener.jsetstatic_NULL_COMMAND_LISTENER value) (set! NullCommandListener.jcell_NULL_COMMAND_LISTENER value))

(define (NullCommandListener.jinit_0 this)
  (void))
(define (NullCommandListener.jnew_0)
  (define this (new NullCommandListener% [jclass "NullCommandListener"]))
  (NullCommandListener.jinit_0 this)
  this)



