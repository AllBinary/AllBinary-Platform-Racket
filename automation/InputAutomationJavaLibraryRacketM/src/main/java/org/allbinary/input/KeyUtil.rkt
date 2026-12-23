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
;; package org.allbinary.input

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/awt/event/KeyEvent.rkt")
(provide (all-defined-out))

(define KeyUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.KeyUtil")))
(define (KeyUtil.jclassValue) KeyUtil%)
(JR.registerType "KeyUtil" KeyUtil%)

(define (KeyUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (KeyUtil.jnew_0)
  (define this (new KeyUtil% [jclass "KeyUtil"]))
  (KeyUtil.jinit_0 this)
  this)

(define (KeyUtil.jm_isNormallyDisplayed_1 _keyCode)
    (let ()
      (let/ec jreturn
        (let ([jswitch _keyCode]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
            (void) (jcase2))]
        [jcase2 (lambda () (void)
            (void) (jcase3))]
        [jcase3 (lambda () (void)
            (void) (jcase4))]
        [jcase4 (lambda () (void)
            (void) (jcase5))]
        [jcase5 (lambda () (void)
            (void) (jcase6))]
        [jcase6 (lambda () (void)
            (void) (jcase7))]
        [jcase7 (lambda () (void)
            (void) (jcase8))]
        [jcase8 (lambda () (void)
            (void) (jcase9))]
        [jcase9 (lambda () (void)
            (void) (jcase10))]
        [jcase10 (lambda () (void)
            (void) (jcase11))]
        [jcase11 (lambda () (void)
            (void) (jcase12))]
        [jcase12 (lambda () (void)
            (void) (jcase13))]
        [jcase13 (lambda () (void)
            (void) (jcase14))]
        [jcase14 (lambda () (void)
            (void) (jcase15))]
        [jcase15 (lambda () (void)
            (void) (jcase16))]
        [jcase16 (lambda () (void)
            (void) (jcase17))]
        [jcase17 (lambda () (void)
            (void) (jcase18))]
        [jcase18 (lambda () (void)
            (void) (jcase19))]
        [jcase19 (lambda () (void)
            (void) (jcase20))]
        [jcase20 (lambda () (void)
            (void) (jcase21))]
        [jcase21 (lambda () (void)
            (void) (jcase22))]
        [jcase22 (lambda () (void)
            (void) (jcase23))]
        [jcase23 (lambda () (void)
            (void) (jcase24))]
        [jcase24 (lambda () (void)
            (void) (jcase25))]
        [jcase25 (lambda () (void)
            (void) (jcase26))]
        [jcase26 (lambda () (void)
            (void) (jcase27))]
        [jcase27 (lambda () (void)
            (void) (jcase28))]
        [jcase28 (lambda () (void)
            (void) (jcase29))]
        [jcase29 (lambda () (void)
            (void) (jcase30))]
        [jcase30 (lambda () (void)
            (void) (jcase31))]
        [jcase31 (lambda () (void)
            (void) (jcase32))]
        [jcase32 (lambda () (void)
            (void) (jcase33))]
        [jcase33 (lambda () (void)
            (void) (jcase34))]
        [jcase34 (lambda () (void)
            (void) (jcase35))]
        [jcase35 (lambda () (void)
            (void) (jcase36))]
        [jcase36 (lambda () (void)
            (void) (jcase37))]
        [jcase37 (lambda () (void)
            (void) (jcase38))]
        [jcase38 (lambda () (void)
            (void) (jcase39))]
        [jcase39 (lambda () (void)
            (void) (jcase40))]
        [jcase40 (lambda () (void)
            (void) (jcase41))]
        [jcase41 (lambda () (void)
            (void) (jcase42))]
        [jcase42 (lambda () (void)
            (void) (jcase43))]
        [jcase43 (lambda () (void)
            (void) (jcase44))]
        [jcase44 (lambda () (void)
            (void) (jcase45))]
        [jcase45 (lambda () (void)
            (void) (jcase46))]
        [jcase46 (lambda () (void)
            (void) (jcase47))]
        [jcase47 (lambda () (void)
            (void) (jcase48))]
        [jcase48 (lambda () (void)
            (void) (jcase49))]
        [jcase49 (lambda () (void)
            (void) (jcase50))]
        [jcase50 (lambda () (void)
            (void) (jcase51))]
        [jcase51 (lambda () (void)
            (void) (jcase52))]
        [jcase52 (lambda () (void)
            (void) (jcase53))]
        [jcase53 (lambda () (void)
            (void) (jcase54))]
        [jcase54 (lambda () (void)
            (void) (jcase55))]
        [jcase55 (lambda () (void)
            (void) (jcase56))]
        [jcase56 (lambda () (void)
            (void) (jcase57))]
        [jcase57 (lambda () (void)
            (void) (jcase58))]
        [jcase58 (lambda () (void)
            (void) (jcase59))]
        [jcase59 (lambda () (void)
            (void) (jcase60))]
        [jcase60 (lambda () (void)
            (void) (jcase61))]
        [jcase61 (lambda () (void)
            (void) (jcase62))]
        [jcase62 (lambda () (void)
                (jreturn #t) (jcase63))]
        [jcase63 (lambda () (void)
                (jreturn #f))]) (cond
        [(or (equal? jswitch (KeyEvent.jstatic_VK_SPACE))) (jcase1)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_COMMA))) (jcase2)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_MINUS))) (jcase3)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_PERIOD))) (jcase4)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_SLASH))) (jcase5)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_0))) (jcase6)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_1))) (jcase7)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_2))) (jcase8)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_3))) (jcase9)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_4))) (jcase10)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_5))) (jcase11)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_6))) (jcase12)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_7))) (jcase13)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_8))) (jcase14)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_9))) (jcase15)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_SEMICOLON))) (jcase16)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_EQUALS))) (jcase17)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_A))) (jcase18)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_B))) (jcase19)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_C))) (jcase20)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_D))) (jcase21)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_E))) (jcase22)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_F))) (jcase23)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_G))) (jcase24)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_H))) (jcase25)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_I))) (jcase26)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_J))) (jcase27)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_K))) (jcase28)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_L))) (jcase29)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_M))) (jcase30)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_N))) (jcase31)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_O))) (jcase32)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_P))) (jcase33)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_Q))) (jcase34)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_R))) (jcase35)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_S))) (jcase36)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_T))) (jcase37)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_U))) (jcase38)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_V))) (jcase39)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_W))) (jcase40)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_X))) (jcase41)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_Y))) (jcase42)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_Z))) (jcase43)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_OPEN_BRACKET))) (jcase44)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_BACK_SLASH))) (jcase45)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_CLOSE_BRACKET))) (jcase46)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD0))) (jcase47)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD1))) (jcase48)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD2))) (jcase49)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD3))) (jcase50)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD4))) (jcase51)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD5))) (jcase52)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD6))) (jcase53)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD7))) (jcase54)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD8))) (jcase55)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_NUMPAD9))) (jcase56)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_MULTIPLY))) (jcase57)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_ADD))) (jcase58)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_SEPARATER))) (jcase59)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_SUBTRACT))) (jcase60)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_DECIMAL))) (jcase61)]
        [(or (equal? jswitch (KeyEvent.jstatic_VK_DIVIDE))) (jcase62)] [else (jcase63)])))))))



