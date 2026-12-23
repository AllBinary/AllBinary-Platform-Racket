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
;; package org.allbinary.logic.string.regex.replace

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/lang/System.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/J2SEUtil.rkt" (J2SEUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/AppUrlGlobals.rkt" (AppUrlGlobals.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_init_1)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define Replace%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.string.regex.replace.Replace")
    (field [f_logUtil JR.null])
    (field [f_j2seUtil JR.null])
    (field [f_REPLACERS_ JR.null])
    (field [f_ALL JR.null])
    (field [f_FOUND_KEY JR.null])
    (field [f_hashMap JR.null])
    (define/public (jm_all_1 _replace)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_upTo_2 _replace (Integer.jstatic_MIN_VALUE))))))
    (define/public (jm_upTo_2 _replace _total)
    (let ([_newStringBuffer JR.null][_totalNumberOfReplaces JR.null][_keys JR.null][_values JR.null][_keyArray JR.null][_size JR.null][_foundTotal JR.null][_index JR.null][_nextKey JR.null][_end JR.null][_nextSecondKey JR.null][_begin2 JR.null][_begin JR.null][_end2 JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _newStringBuffer (StringMaker.jnew_0))
        (set! _totalNumberOfReplaces 0)
        (set! _keys JR.null)
        (set! _values JR.null)
        (set! _keyArray (JR.send (JR.get-field f_j2seUtil this) jm_getHashMapAsArray_1 (JR.get-field f_hashMap this)))
        (set! _size (JR.length _keyArray))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (< _index2 _size)
                (let/ec jcontinue
            (set! _keys (vector-ref _keyArray _index2))
            (set! _values (JR.send (JR.get-field f_hashMap this) jm_get_1 _keys))
            (set! _foundTotal 0)
            (set! _index 0)
            (set! _nextKey JR.null)
            (set! _end 0)
            (set! _nextSecondKey JR.null)
            (set! _begin2 0)
            (let/ec jbreak (let jloop () (when (< _index (string-length _replace))
                    (let/ec jcontinue
                (set! _begin (JR.indexOf _replace (vector-ref _keys 0) _index))
                (if (not (= _begin (JR.i32 (- 1))))
                    (begin
                    (set! _foundTotal (JR.i64 (+ _foundTotal 1)))
                    (when (= (remainder _foundTotal 100) 0)
                        (begin
                        (JR.println (JR.concat (JR.get-field f_FOUND_KEY this) (JR.str _foundTotal)))))
                    (set! _nextKey (vector-ref _keys 0))
                    (set! _end (JR.i32 (+ _begin (string-length _nextKey))))
                    (JR.send _newStringBuffer jm_delete_2 0 (JR.valueCall _newStringBuffer 'jm_length_0))
                    (JR.send _newStringBuffer jm_append_1 (JR.substring _replace 0 _begin))
                    (JR.send _newStringBuffer jm_append_1 (vector-ref _values 0))
                    (set! _index (JR.valueCall _newStringBuffer 'jm_length_0))
                    (JR.send _newStringBuffer jm_append_1 (JR.substring _replace _end (string-length _replace)))
                    (set! _replace (JR.send _newStringBuffer jm_toString_0))
                    (when (> (JR.length _keys) 1)
                        (begin
                        (set! _nextSecondKey (vector-ref _keys 1))
                        (set! _begin2 (JR.indexOf _replace _nextSecondKey _index))
                        (when (not (= _begin2 (JR.i32 (- 1))))
                            (begin
                            (set! _end2 (JR.i32 (+ _begin2 (string-length _nextSecondKey))))
                            (JR.send _newStringBuffer jm_delete_2 0 (JR.valueCall _newStringBuffer 'jm_length_0))
                            (JR.send _newStringBuffer jm_append_1 (JR.substring _replace 0 _begin2))
                            (JR.send _newStringBuffer jm_append_1 (vector-ref _values 1))
                            (set! _index (JR.valueCall _newStringBuffer 'jm_length_0))
                            (JR.send _newStringBuffer jm_append_1 (JR.substring _replace _end2 (string-length _replace)))
                            (set! _replace (JR.send _newStringBuffer jm_toString_0))))))
                    (set! _totalNumberOfReplaces (JR.i32 (+ _totalNumberOfReplaces 1)))
                    (when (and (not (= _total (Integer.jstatic_MIN_VALUE))) (>= _totalNumberOfReplaces _total))
                        (begin
                        (jbreak (void)))))
                    (begin
                    (jbreak (void))))) (jloop)))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (when (> _totalNumberOfReplaces 0)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_REPLACE (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Total Number Of Replaces: " (JR.str _totalNumberOfReplaces)) this (JR.get-field f_ALL this))))))
        (jreturn _replace))))
    (define/public (jm_line_1 _replace)
    (let ([_newStringBuffer JR.null][_totalNumberOfReplaces JR.null][_key JR.null][_value JR.null][_keyArray JR.null][_size JR.null][_index JR.null][_begin JR.null][_end JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _newStringBuffer (StringMaker.jnew_0))
        (set! _totalNumberOfReplaces 0)
        (set! _key JR.null)
        (set! _value JR.null)
        (set! _keyArray (JR.send (JR.get-field f_j2seUtil this) jm_getHashMapAsArray_1 (JR.get-field f_hashMap this)))
        (set! _size (JR.length _keyArray))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (< _index2 _size)
                (let/ec jcontinue
            (set! _key (vector-ref _keyArray _index2))
            (set! _value (JR.send (JR.get-field f_hashMap this) jm_get_1 _key))
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (string-length _replace))
                    (let/ec jcontinue
                (JR.send _newStringBuffer jm_delete_2 0 (JR.valueCall _newStringBuffer 'jm_length_0))
                (set! _begin (JR.indexOf _replace _key _index))
                (if (not (= _begin (JR.i32 (- 1))))
                    (begin
                    (JR.println (JR.get-field f_FOUND_KEY this))
                    (set! _end (JR.i32 (+ (JR.indexOf _replace 10 (JR.i32 (+ _begin (string-length _key)))) 1)))
                    (when (>= _end 0)
                        (begin
                        (JR.send _newStringBuffer jm_append_1 (JR.substring _replace 0 _begin))
                        (set! _index (JR.valueCall _newStringBuffer 'jm_length_0))
                        (JR.send _newStringBuffer jm_append_1 (JR.substring _replace _end (string-length _replace)))
                        (set! _replace (JR.send _newStringBuffer jm_toString_0))
                        (set! _totalNumberOfReplaces (JR.i32 (+ _totalNumberOfReplaces 1))))))
                    (begin
                    (jbreak (void))))) (jloop)))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_REPLACE (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Total Number Of Replaces: " (JR.str _totalNumberOfReplaces)) this (JR.get-field f_ALL this))))
        (jreturn _replace))))))
(define (Replace.jclassValue) Replace%)
(JR.registerType "Replace" Replace%)

(define (Replace.jinit_2 this jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)))
         ((lambda (_key _value)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_j2seUtil this (J2SEUtil.jm_getInstance_0))
    (set-field! f_REPLACERS_ this "Replacers: ")
    (set-field! f_ALL this "all")
    (set-field! f_FOUND_KEY this "found key total: ")
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send (JR.get-field f_hashMap this) jm_put_2 (vector _key) (vector _value))))) jp1 jp2)]
        [else
         ((lambda (_keys _values)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_j2seUtil this (J2SEUtil.jm_getInstance_0))
    (set-field! f_REPLACERS_ this "Replacers: ")
    (set-field! f_ALL this "all")
    (set-field! f_FOUND_KEY this "found key total: ")
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send (JR.get-field f_hashMap this) jm_put_2 _keys _values)))) jp1 jp2)]))

(define (Replace.jnew_2 jp1 jp2)
  (define this (new Replace% [jclass "Replace"]))
  (Replace.jinit_2 this jp1 jp2)
  this)

(define (Replace.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_j2seUtil this (J2SEUtil.jm_getInstance_0))
    (set-field! f_REPLACERS_ this "Replacers: ")
    (set-field! f_ALL this "all")
    (set-field! f_FOUND_KEY this "found key total: ")
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hashMap this _hashMap))))
(define (Replace.jnew_1 _hashMap)
  (define this (new Replace% [jclass "Replace"]))
  (Replace.jinit_1 this _hashMap)
  this)

(define (Replace.jm_main_1 _args)
    (let ([_stringUtil JR.null][_appUrlGlobals JR.null][_testString JR.null][_replace JR.null][_replaceCat JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (set! _appUrlGlobals (AppUrlGlobals.jnew_0))
            (JR.send _appUrlGlobals jm_setWebappPath_1 "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
            (URLGLOBALS.jm_init_1 _appUrlGlobals)
            (set! _testString "\"super gun\" big tank \"goodgunriflegun")
            (set! _replace (Replace.jnew_2 "gun" "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"))
            (JR.println (JR.concat "Old String: " _testString))
            (set! _testString (JR.send _replace jm_all_1 _testString))
            (JR.println (JR.concat "New String: " _testString))
            (set! _replaceCat (Replace.jnew_2 "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz" (JR.get-field f_EMPTY_STRING _stringUtil)))
            (set! _testString (JR.send _replaceCat jm_all_1 _testString))
            (JR.println (JR.concat "New String: " _testString))))))



