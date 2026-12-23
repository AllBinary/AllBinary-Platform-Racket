#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Double.rkt"
  "../../../java/lang/StringBuffer.rkt")
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./FixedPoint.rkt" (FixedPoint.jm_getInstance_0)])
(lazy-require ["./PGUtil.rkt" (PGUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define PathParser%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.PathParser")))
(define (PathParser.jclassValue) PathParser%)
(JR.registerType "PathParser" PathParser%)

(define (PathParser.jinit_0 this)
  (void))
(define (PathParser.jnew_0)
  (define this (new PathParser% [jclass "PathParser"]))
  (PathParser.jinit_0 this)
  this)

(define (PathParser.jm_tokenize_1 _d)
    (let ([_tokens JR.null][_sb JR.null][_c JR.null][_i JR.null][_res JR.null])
      (let/ec jreturn
        (set! _tokens (BasicArrayListD.jnew_0))
        (set! _sb (StringBuffer.jnew_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (string-length _d))
                (let/ec jcontinue
            (set! _c (JR.charAt _d _i))
            (if (or (or (or (or (= _c 32) (= _c (char->integer #\,))) (= _c 9)) (= _c 10)) (= _c 13))
                (begin
                (when (> (JR.valueCall _sb 'jm_length_0) 0)
                    (begin
                    (JR.send _tokens jm_add_1 (JR.send _sb jm_toString_0))
                    (JR.send _sb jm_setLength_1 0))))
                (if (or (or (or (or (or (or (or (or (or (= _c (char->integer #\M)) (= _c (char->integer #\m))) (= _c (char->integer #\L))) (= _c (char->integer #\l))) (= _c (char->integer #\V))) (= _c (char->integer #\v))) (= _c (char->integer #\C))) (= _c (char->integer #\c))) (= _c (char->integer #\Z))) (= _c (char->integer #\z)))
                (begin
                (when (> (JR.valueCall _sb 'jm_length_0) 0)
                    (begin
                    (JR.send _tokens jm_add_1 (JR.send _sb jm_toString_0))
                    (JR.send _sb jm_setLength_1 0)))
                (JR.send _tokens jm_add_1 (JR.charString _c)))
                (begin
                (send _sb jm_append_1 (JR.charString _c))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (> (JR.valueCall _sb 'jm_length_0) 0)
            (begin
            (JR.send _tokens jm_add_1 (JR.send _sb jm_toString_0))))
        (set! _res (JR.newArray JR.null (JR.send _tokens jm_size_0)))
        (JR.send _tokens jm_toArrayType_1 _res)
        (jreturn _res))))

(define (PathParser.jm_parsePath_4 _d _outX _outY _maxPoints)
    (let ([_tokens JR.null][_count JR.null][_fixedPoint JR.null][_curX JR.null][_curY JR.null][_startX JR.null][_startY JR.null][_idx JR.null][_tok JR.null][_cmd JR.null][_x1 JR.null][_y1 JR.null][_x2 JR.null][_y2 JR.null][_x3 JR.null][_y3 JR.null][_y JR.null][_x JR.null])
      (let/ec jreturn
        (set! _tokens (PathParser.jm_tokenize_1 _d))
        (set! _count (JR.typedArray #\I (vector 0)))
        (set! _fixedPoint (FixedPoint.jm_getInstance_0))
        (set! _curX 0)
        (set! _curY 0)
        (set! _startX 0)
        (set! _startY 0)
        (set! _idx 0)
        (let/ec jbreak (let jloop () (when (< _idx (JR.length _tokens))
                (let/ec jcontinue
            (set! _tok (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))
            (set! _cmd (JR.charAt _tok 0))
            (if (or (= _cmd (char->integer #\M)) (= _cmd (char->integer #\m)))
                (begin
                (set! _x (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (set! _y (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (when (= _cmd (char->integer #\m))
                    (begin
                    (set! _x (JR.i32 (+ _x _curX)))
                    (set! _y (JR.i32 (+ _y _curY)))))
                (set! _curX _x)
                (set! _curY _y)
                (set! _startX _x)
                (set! _startY _y)
                (vector-set! _outX (vector-ref _count 0) _curX)
                (vector-set! _outY (vector-ref _count 0) _curY)
                (JR.update! (vector-ref _count 0) jold (JR.i32 (+ jold 1))))
                (if (or (= _cmd (char->integer #\L)) (= _cmd (char->integer #\l)))
                (begin
                (set! _x (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (set! _y (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (when (= _cmd (char->integer #\l))
                    (begin
                    (set! _x (JR.i32 (+ _x _curX)))
                    (set! _y (JR.i32 (+ _y _curY)))))
                (set! _curX _x)
                (set! _curY _y)
                (vector-set! _outX (vector-ref _count 0) _curX)
                (vector-set! _outY (vector-ref _count 0) _curY)
                (JR.update! (vector-ref _count 0) jold (JR.i32 (+ jold 1))))
                (if (or (= _cmd (char->integer #\V)) (= _cmd (char->integer #\v)))
                (begin
                (set! _y (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (when (= _cmd (char->integer #\v))
                    (begin
                    (set! _y (JR.i32 (+ _y _curY)))))
                (set! _curY _y)
                (vector-set! _outX (vector-ref _count 0) _curX)
                (vector-set! _outY (vector-ref _count 0) _curY)
                (JR.update! (vector-ref _count 0) jold (JR.i32 (+ jold 1))))
                (if (or (= _cmd (char->integer #\C)) (= _cmd (char->integer #\c)))
                (begin
                (set! _x1 (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (set! _y1 (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (set! _x2 (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (set! _y2 (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (set! _x3 (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (set! _y3 (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                (when (= _cmd (char->integer #\c))
                    (begin
                    (set! _x1 (JR.i32 (+ _x1 _curX)))
                    (set! _y1 (JR.i32 (+ _y1 _curY)))
                    (set! _x2 (JR.i32 (+ _x2 _curX)))
                    (set! _y2 (JR.i32 (+ _y2 _curY)))
                    (set! _x3 (JR.i32 (+ _x3 _curX)))
                    (set! _y3 (JR.i32 (+ _y3 _curY)))))
                (JR.send (PGUtil.jm_getInstance_0) jm_flattenCubicBezier_12 _curX _curY _x1 _y1 _x2 _y2 _x3 _y3 _outX _outY _count _maxPoints)
                (set! _curX _x3)
                (set! _curY _y3))
                (when (or (= _cmd (char->integer #\Z)) (= _cmd (char->integer #\z)))
                (begin
                (set! _curX _startX)
                (set! _curY _startY)
                (vector-set! _outX (vector-ref _count 0) _curX)
                (vector-set! _outY (vector-ref _count 0) _curY)
                (JR.update! (vector-ref _count 0) jold (JR.i32 (+ jold 1)))))))))
            (let/ec jbreak (let jloop () (when (and (< _idx (JR.length _tokens)) (not (PathParser.jm_isCommand_1 (vector-ref _tokens _idx))))
                    (let/ec jcontinue
                (if (or (or (or (= _cmd (char->integer #\M)) (= _cmd (char->integer #\m))) (= _cmd (char->integer #\L))) (= _cmd (char->integer #\l)))
                    (begin
                    (set! _x (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                    (set! _y (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                    (when (or (= _cmd (char->integer #\m)) (= _cmd (char->integer #\l)))
                        (begin
                        (set! _x (JR.i32 (+ _x _curX)))
                        (set! _y (JR.i32 (+ _y _curY)))))
                    (set! _curX _x)
                    (set! _curY _y)
                    (vector-set! _outX (vector-ref _count 0) _curX)
                    (vector-set! _outY (vector-ref _count 0) _curY)
                    (JR.update! (vector-ref _count 0) jold (JR.i32 (+ jold 1))))
                    (when (or (= _cmd (char->integer #\V)) (= _cmd (char->integer #\v)))
                    (begin
                    (set! _y (JR.send _fixedPoint jm_toFixed_1 (Double.jm_parseDouble_1 (vector-ref _tokens (let ([jvalue _idx]) (set! _idx (JR.i32 (+ _idx 1))) jvalue)))))
                    (when (= _cmd (char->integer #\v))
                        (begin
                        (set! _y (JR.i32 (+ _y _curY)))))
                    (set! _curY _y)
                    (vector-set! _outX (vector-ref _count 0) _curX)
                    (vector-set! _outY (vector-ref _count 0) _curY)
                    (JR.update! (vector-ref _count 0) jold (JR.i32 (+ jold 1))))))) (jloop))))) (jloop))))
        (jreturn (vector-ref _count 0)))))

(define (PathParser.jm_isCommand_1 _tok)
    (let ([_c JR.null])
      (let/ec jreturn
        (set! _c (JR.charAt _tok 0))
        (jreturn (>= (JR.indexOf "MmLlVvCcZz" _c) 0)))))



