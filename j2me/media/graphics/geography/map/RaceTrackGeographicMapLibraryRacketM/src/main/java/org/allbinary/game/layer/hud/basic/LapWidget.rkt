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
  "../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"))

(define LapWidget%
  (class BasicHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.hud.basic.LapWidget")
    (inherit/super jm_paintString_2)
    (field [f_LAP_STR JR.null])
    (field [f_OF_STR JR.null])
    (field [f_string JR.null])
    (define/public (jm_update_1 _lapInfo)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LAP_STR this))
        (JR.send _stringBuffer jm_appendint_1 (JR.send _lapInfo jm_getCurrentLap_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_OF_STR this))
        (JR.send _stringBuffer jm_appendint_1 (JR.send _lapInfo jm_getTotalLaps_0))
        (JR.set-field! f_string this (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paintString_2 _graphics (JR.get-field f_string this)))))))
(define (LapWidget.jclassValue) LapWidget%)
(JR.registerType "LapWidget" LapWidget%)

(JR.registerClass! LapWidget% BasicHud% #f)

(define (LapWidget.jinit_3 this _location _direction _basicColor)
  (BasicHud.jinit_4 this _location _direction 2 _basicColor)
    (set-field! f_LAP_STR this "Lap ")
    (set-field! f_OF_STR this " of ")
    (set-field! f_string this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_updateMaxHeight this 15)
        (JR.set-field! f_updateMaxWidth this 40))))
(define (LapWidget.jnew_3 _location _direction _basicColor)
  (JR.clinitChain BasicHud%)
  (define this (new LapWidget% [jclass "LapWidget"]))
  (LapWidget.jinit_3 this _location _direction _basicColor)
  this)



