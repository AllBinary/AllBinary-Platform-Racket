#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.math.permutations

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/visitor/Visitor.rkt"
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/visitor/Visitor.rkt"))

(define IntPermutationVisitor%
  (class Visitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.math.permutations.IntPermutationVisitor")
    (field [f_data JR.null])
    (field [f_stringBuilder JR.null])
    (define/override (jm_visit_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_stringBuilder this) jm_delete_2 0 (JR.valueCall (JR.get-field f_stringBuilder this) 'jm_length_0))
        (JR.send this jm_print_2 (JR.get-field f_data this) (JR.get-field f_stringBuilder this))
        (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))
    (define/public (jm_print_1 _data)
    (let ([_stringBuilder JR.null])
      (let/ec jreturn
        (set! _stringBuilder (StringMaker.jnew_0))
        (JR.send this jm_print_2 _data _stringBuilder))))
    (define/public (jm_print_2 _data _stringBuilder)
    (let ([_commonSeps JR.null][_size JR.null][_i JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _size (JR.length _data))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (JR.send _stringBuilder jm_appendint_1 (vector-ref _data _i))
            (JR.send _stringBuilder jm_append_1 (JR.get-field f_SPACE _commonSeps)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.println (JR.send _stringBuilder jm_toString_0)))))))
(define (IntPermutationVisitor.jclassValue) IntPermutationVisitor%)
(JR.registerType "IntPermutationVisitor" IntPermutationVisitor%)

(JR.registerClass! IntPermutationVisitor% Visitor% #f)

(define (IntPermutationVisitor.jinit_1 this _data)
  (Visitor.jinit_0 this)
    
    (set-field! f_stringBuilder this (StringMaker.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_data this _data))))
(define (IntPermutationVisitor.jnew_1 _data)
  (JR.clinitChain Visitor%)
  (define this (new IntPermutationVisitor% [jclass "IntPermutationVisitor"]))
  (IntPermutationVisitor.jinit_1 this _data)
  this)



