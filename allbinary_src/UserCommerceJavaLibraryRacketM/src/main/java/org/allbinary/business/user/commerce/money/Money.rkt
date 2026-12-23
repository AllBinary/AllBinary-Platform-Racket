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
;; package org.allbinary.business.user.commerce.money

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Long.rkt"
  "../../../../../../java/lang/Float.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define Money%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.Money")
    (field [f_units JR.null])
    (field [f_DEFAULT_CURRENCY JR.null])
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (if (and (and (not (JR.null? (JR.get-field f_units this))) (> (JR.i64 (JR.toIntegral (JR.get-field f_units this))) 0)) (< (JR.i64 (JR.toIntegral (JR.get-field f_units this))) (Long.jstatic_MAX_VALUE)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_add_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (is-a? jp1 Money%)))
         ((lambda (_moreMoney)
    (let ()
      (let/ec jreturn
        (JR.send this jm_add_1 (JR.send _moreMoney jm_toString_0))))) jp1)]
        [else
         ((lambda (_usDollarStr)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_units this (JR.i64 (+ (JR.i64 (JR.toIntegral (JR.get-field f_units this))) (JR.send this jm_convertUsdToUnits_1 _usDollarStr))))))) jp1)]))
    (define/public (jm_subtract_1 _usDollarStr)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_units this (JR.i64 (- (JR.i64 (JR.toIntegral (JR.get-field f_units this))) (JR.send this jm_convertUsdToUnits_1 _usDollarStr)))))))
    (define/public (jm_multiply_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_multiplier)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_units this (JR.i32 (* (JR.i64 (JR.toIntegral (JR.get-field f_units this))) _multiplier)))))) jp1)]
        [else
         ((lambda (_multiplier)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_units this (JR.i64 (JR.toIntegral (JR.i32 (* (JR.i64 (JR.toIntegral (JR.get-field f_units this))) (JR.toDouble _multiplier))))))))) jp1)]))
    (define/public (jm_convertUnitsTo_1 _currency)
    (let ([_stringBuffer JR.null][_dollar JR.null][_cents JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (when (eq? (JR.compareTo _currency (JR.get-field f_DEFAULT_CURRENCY this)) 0)
            (begin
            (set! _dollar (JR.idiv (JR.i64 (JR.toIntegral (JR.get-field f_units this))) 100))
            (set! _cents (JR.i64 (- (JR.i64 (JR.toIntegral (JR.get-field f_units this))) (JR.i64 (* _dollar 100)))))
            (JR.send _stringBuffer jm_append_1 (JR.str _dollar))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
            (when (< _cents 10)
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_ZERO (CommonPhoneStrings.jm_getInstance_0)))))
            (JR.send _stringBuffer jm_append_1 (JR.str _cents))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_convertUsdToUnits_1 _usDollarStr)
    (let ([_localUnit JR.null][_index JR.null][_stringUtil JR.null][_dollarStr JR.null][_centsStr JR.null])
      (let/ec jreturn
        (set! _localUnit 0)
        (set! _index (JR.indexOf _usDollarStr (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0))))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _dollarStr (JR.get-field f_EMPTY_STRING _stringUtil))
        (set! _centsStr (JR.get-field f_EMPTY_STRING _stringUtil))
        (if (< _index 1)
            (begin
            (set! _dollarStr (JR.copyString _usDollarStr))
            (set! _centsStr "00"))
            (begin
            (set! _dollarStr (JR.copyString (JR.substring _usDollarStr 0 _index)))
            (set! _centsStr (JR.copyString (JR.substring _usDollarStr (JR.i32 (+ _index 1)))))))
        (set! _localUnit (JR.i64 (JR.toIntegral (JR.i32 (* (JR.i64 (JR.toIntegral _dollarStr)) 100)))))
        (set! _localUnit (JR.i64 (+ _localUnit (JR.i64 (JR.toIntegral _centsStr)))))
        (jreturn _localUnit))))
    (define/public (jm_getUnits_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i64 (JR.toIntegral (JR.get-field f_units this)))))))
    (define/public (jm_getUnitsLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_units this)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.copyString (JR.send this jm_convertUnitsTo_1 (JR.get-field f_DEFAULT_CURRENCY this)))))))))
(define (Money.jclassValue) Money%)
(JR.registerType "Money" Money%)

(define (Money.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (is-a? jp1 Money%)))
         ((lambda (_money)
    
    (set-field! f_DEFAULT_CURRENCY this "USD")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_units this (JR.send _money jm_getUnits_0))))) jp1)]
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_usDollarStr)
    
    (set-field! f_DEFAULT_CURRENCY this "USD")
    (let ()
      (let/ec jreturn
        (when (and (not (JR.null? _usDollarStr)) (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 _usDollarStr))
            (begin
            (JR.set-field! f_units this (JR.send this jm_convertUsdToUnits_1 _usDollarStr))))))) jp1)]
        [else
         ((lambda (_units)
    
    (set-field! f_DEFAULT_CURRENCY this "USD")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_units this _units)))) jp1)]))

(define (Money.jnew_1 jp1)
  (define this (new Money% [jclass "Money"]))
  (Money.jinit_1 this jp1)
  this)

(define (Money.jinit_0 this)
    
    (set-field! f_DEFAULT_CURRENCY this "USD")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_units this 0))))
(define (Money.jnew_0)
  (define this (new Money% [jclass "Money"]))
  (Money.jinit_0 this)
  this)



