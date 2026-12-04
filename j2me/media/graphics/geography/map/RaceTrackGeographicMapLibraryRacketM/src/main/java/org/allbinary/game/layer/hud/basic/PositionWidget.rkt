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
;; package org.allbinary.game.layer.hud.basic

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"))

;super.paint(graphics, positionString, currentPostString, offset2, offset);
(define PositionWidget%
  (class BasicHud%
    (super-new)
    (inherit/super jm_paintString_2)
    (field [f_position 0])
    (field [f_positionString JR.null])
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_position this)))))
    (define/public (jm_set_1 _position)
    (let ()
      (let/ec jreturn
        (set-field! f_position this _position)
        (set-field! f_positionString this (PositionWidget.jm_toString_1 (send this jm_get_0))))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paintString_2 _graphics (get-field f_positionString this)))))))
(define (PositionWidget.jclassValue) PositionWidget%)

(JR.registerClass! PositionWidget% BasicHud% #f)

(define (PositionWidget.jinit_4 this _position _location _direction _basicColor)
  (BasicHud.jinit_4 this _location _direction 2 _basicColor)
    
    (set-field! f_positionString this (get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (set-field! f_updateMaxHeight this 10)
        (set-field! f_updateMaxWidth this 40))))
(define (PositionWidget.jnew_4 _position _location _direction _basicColor)
  (JR.clinitChain BasicHud%)
  (define this (new PositionWidget% [jclass "PositionWidget"]))
  (PositionWidget.jinit_4 this _position _location _direction _basicColor)
  this)

(define (PositionWidget.jm_toString_1 _position)
  (JR.clinitChain BasicHud%)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 (JR.str _position))
        (if (= _position 1)
            (begin
            (send _stringBuffer jm_append_1 "st"))
            (if (= _position 2)
            (begin
            (send _stringBuffer jm_append_1 "nd"))
            (if (= _position 3)
            (begin
            (send _stringBuffer jm_append_1 "rd"))
            (begin
            (send _stringBuffer jm_append_1 "th")))))
        (jreturn (send _stringBuffer jm_toString_0)))))



