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
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./ABTextItem.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ABTextItem.rkt"))

(define CommandTextItem%
  (class ABTextItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.CommandTextItem")
    (field [f_command JR.null])
    (define/override (jm_isFocusable_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_getCommand_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_command this)))))))
(define (CommandTextItem.jclassValue) CommandTextItem%)
(JR.registerType "CommandTextItem" CommandTextItem%)

(JR.registerClass! CommandTextItem% ABTextItem% #f)

(define (CommandTextItem.jinit_5 this _command _layout _altText _backgroundBasicColor _foregroundBasicColor)
  (ABTextItem.jinit_5 this (JR.send _command jm_getLabel_0) _layout _altText _backgroundBasicColor _foregroundBasicColor)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_command this _command))))
(define (CommandTextItem.jnew_5 _command _layout _altText _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ABTextItem%)
  (define this (new CommandTextItem% [jclass "CommandTextItem"]))
  (CommandTextItem.jinit_5 this _command _layout _altText _backgroundBasicColor _foregroundBasicColor)
  this)



