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
;; package tags

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "./CustomTagSupport.rkt")
(lazy-require ["./TagStrings.rkt" (TagStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./CustomTagSupport.rkt"))

(define CommandTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "tags.CommandTag")
    (field [f_command JR.null])
    (define/public (jm_setCommand_1 _command)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_command this _command))))
    (define/public (jm_getCommand_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_command this)))))))
(define (CommandTag.jclassValue) CommandTag%)
(JR.registerType "CommandTag" CommandTag%)

(JR.registerClass! CommandTag% CustomTagSupport% #f)

(define (CommandTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    (set-field! f_tagStrings this (TagStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn (void))))
(define (CommandTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new CommandTag% [jclass "CommandTag"]))
  (CommandTag.jinit_0 this)
  this)



