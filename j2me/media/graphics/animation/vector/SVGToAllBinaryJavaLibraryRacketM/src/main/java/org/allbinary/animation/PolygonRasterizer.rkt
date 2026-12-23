#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["./PathParser.rkt" (PathParser.jm_parsePath_4)])
(lazy-require ["./FixedPoint.rkt" (FixedPoint.jm_getInstance_0)])
(provide (all-defined-out))

(define PolygonRasterizer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.PolygonRasterizer")
    (define/public (jm_getPixelBuffer_6 _svgPath _pathX _pathY _pixelBuffer _width _height)
    (let ([_pointCount JR.null][_i JR.null])
      (let/ec jreturn
        (set! _pointCount (PathParser.jm_parsePath_4 _svgPath _pathX _pathY (JR.length _pathX)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _pixelBuffer))
                (let/ec jcontinue
            (vector-set! _pixelBuffer _i (JR.i32 #xFFFFFFFF)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send (PolygonRasterizer.jm_getInstance_0) jm_fillPolygon_7 _pathX _pathY _pointCount _pixelBuffer _width _height (JR.i32 #xFFFF00FF))
        (jreturn _pixelBuffer))))
    (define/public (jm_fillPolygon_7 _polyX _polyY _numPoints _buffer _width _height _colorRGB)
    (let ([_fixedPoint JR.null][_x JR.null][_y JR.null][_minY JR.null][_maxY JR.null][_i JR.null][_scanlineX JR.null][_intersectCount JR.null][_next JR.null][_x1 JR.null][_y1 JR.null][_x2 JR.null][_y2 JR.null][_interX JR.null][_temp JR.null][_j JR.null][_startX JR.null][_endX JR.null][_rowOffset JR.null][_pixelX JR.null][_scanY JR.null])
      (let/ec jreturn
        (when (< _numPoints 3)
            (begin
            (jreturn (void))))
        (set! _fixedPoint (FixedPoint.jm_getInstance_0))
        (set! _x (JR.newTypedArray #\I 0 _numPoints))
        (set! _y (JR.newTypedArray #\I 0 _numPoints))
        (set! _minY _height)
        (set! _maxY 0)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _numPoints)
                (let/ec jcontinue
            (vector-set! _x _i (JR.send _fixedPoint jm_toInt_1 (vector-ref _polyX _i)))
            (vector-set! _y _i (JR.send _fixedPoint jm_toInt_1 (vector-ref _polyY _i)))
            (when (< (vector-ref _y _i) _minY)
                (begin
                (set! _minY (vector-ref _y _i))))
            (when (> (vector-ref _y _i) _maxY)
                (begin
                (set! _maxY (vector-ref _y _i)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (< _minY 0)
            (begin
            (set! _minY 0)))
        (when (>= _maxY _height)
            (begin
            (set! _maxY (JR.i32 (- _height 1)))))
        (set! _scanlineX (JR.newTypedArray #\I 0 _numPoints))
        (begin
            (set! _scanY _minY)
            (let/ec jbreak (let jloop () (when (<= _scanY _maxY)
                (let/ec jcontinue
            (set! _intersectCount 0)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _numPoints)
                    (let/ec jcontinue
                (set! _next (JR.irem (JR.i32 (+ _i 1)) _numPoints))
                (set! _x1 (vector-ref _x _i))
                (set! _y1 (vector-ref _y _i))
                (set! _x2 (vector-ref _x _next))
                (set! _y2 (vector-ref _y _next))
                (when (or (and (< _y1 _scanY) (>= _y2 _scanY)) (and (< _y2 _scanY) (>= _y1 _scanY)))
                    (begin
                    (when (not (= _y2 _y1))
                        (begin
                        (set! _interX (JR.i32 (+ _x1 (JR.idiv (JR.i32 (* (JR.i32 (- _scanY _y1)) (JR.i32 (- _x2 _x1)))) (JR.i32 (- _y2 _y1))))))
                        (vector-set! _scanlineX (let ([jvalue _intersectCount]) (set! _intersectCount (JR.i32 (+ _intersectCount 1))) jvalue) _interX))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.i32 (- _intersectCount 1)))
                    (let/ec jcontinue
                (begin
                    (set! _j (JR.i32 (+ _i 1)))
                    (let/ec jbreak (let jloop () (when (< _j _intersectCount)
                        (let/ec jcontinue
                    (when (> (vector-ref _scanlineX _i) (vector-ref _scanlineX _j))
                        (begin
                        (set! _temp (vector-ref _scanlineX _i))
                        (vector-set! _scanlineX _i (vector-ref _scanlineX _j))
                        (vector-set! _scanlineX _j _temp))))
                        (set! _j (JR.i32 (+ _j 1))) (jloop))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _intersectCount)
                    (let/ec jcontinue
                (when (>= (JR.i32 (+ _i 1)) _intersectCount)
                    (begin
                    (jbreak (void))))
                (set! _startX (vector-ref _scanlineX _i))
                (set! _endX (vector-ref _scanlineX (JR.i32 (+ _i 1))))
                (when (< _startX 0)
                    (begin
                    (set! _startX 0)))
                (when (>= _endX _width)
                    (begin
                    (set! _endX (JR.i32 (- _width 1)))))
                (set! _rowOffset (JR.i32 (* _scanY _width)))
                (begin
                    (set! _pixelX _startX)
                    (let/ec jbreak (let jloop () (when (<= _pixelX _endX)
                        (let/ec jcontinue
                    (vector-set! _buffer (JR.i32 (+ _rowOffset _pixelX)) _colorRGB))
                        (set! _pixelX (JR.i32 (+ _pixelX 1))) (jloop))))))
                    (set! _i (JR.i32 (+ _i 2))) (jloop))))))
                (set! _scanY (JR.i32 (+ _scanY 1))) (jloop))))))))
    (define/public (jm_main_1 _args)
    (let ([_width JR.null][_height JR.null][_pathX JR.null][_pathY JR.null][_pixelBuffer JR.null][_svgPath JR.null])
      (let/ec jreturn
        (set! _width 100)
        (set! _height 100)
        (set! _pathX (JR.newTypedArray #\I 0 200))
        (set! _pathY (JR.newTypedArray #\I 0 200))
        (set! _pixelBuffer (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
        (set! _svgPath "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
        (JR.send (PolygonRasterizer.jm_getInstance_0) jm_getPixelBuffer_6 _svgPath _pathX _pathY _pixelBuffer _width _height))))))
(define (PolygonRasterizer.jclassValue) PolygonRasterizer%)
(JR.registerType "PolygonRasterizer" PolygonRasterizer%)

(define PolygonRasterizer.jcell_instance 'jnone)
(define (PolygonRasterizer.jstatic_instance)
  (when (eq? PolygonRasterizer.jcell_instance 'jnone) (set! PolygonRasterizer.jcell_instance (PolygonRasterizer.jnew_0)))
  PolygonRasterizer.jcell_instance)
(define (PolygonRasterizer.jsetstatic_instance value) (set! PolygonRasterizer.jcell_instance value))

(define (PolygonRasterizer.jinit_0 this)
  (void))
(define (PolygonRasterizer.jnew_0)
  (define this (new PolygonRasterizer% [jclass "PolygonRasterizer"]))
  (PolygonRasterizer.jinit_0 this)
  this)

(define (PolygonRasterizer.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PolygonRasterizer.jstatic_instance)))))



