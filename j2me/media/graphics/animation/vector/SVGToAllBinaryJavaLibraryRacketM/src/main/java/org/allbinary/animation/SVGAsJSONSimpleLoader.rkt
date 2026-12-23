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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/System.rkt"
  "../../../java/lang/Double.rkt")
(lazy-require ["../../../org/allbinary/graphics/GraphicsStrings.rkt" (GraphicsStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/math/PositionStrings.rkt" (PositionStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../org/json/me/JSONArray.rkt" (JSONArray.jclassValue)])
(lazy-require ["../../../org/json/me/JSONObject.rkt" (JSONObject.jnew_1 JSONObject.jclassValue)])
(lazy-require ["./ShapeTypeFactory.rkt" (ShapeTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define SVGAsJSONSimpleLoader%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.SVGAsJSONSimpleLoader")
    (field [f_graphicsStrings JR.null])
    (field [f_shapeTypeFactory JR.null])
    (field [f_KEY_SVG JR.null])
    (field [f_KEY_X1 JR.null])
    (field [f_KEY_Y1 JR.null])
    (field [f_KEY_X2 JR.null])
    (field [f_KEY_Y2 JR.null])
    (field [f_KEY_CX JR.null])
    (field [f_KEY_CY JR.null])
    (field [f_KEY_R JR.null])
    (field [f_KEY_X JR.null])
    (field [f_KEY_Y JR.null])
    (field [f_ERROR_PARSE_SVG_JSON JR.null])
    (field [f_ERROR_MISSING_KEY_PREFIX JR.null])
    (field [f_ERROR_INVALID_NUMBER_PREFIX JR.null])
    (field [f_ERROR_EXPECTED_OBJECT_PREFIX JR.null])
    (field [f_EMPTY_POINTS JR.null])
    (field [f_SHAPE_SEPARATOR JR.null])
    (field [f_CIRCLE_SEGMENTS 0])
    (define/public (jm_load_1 _svgAsJson)
    (let ([_root JR.null][_svgValue JR.null][_svg JR.null][_pointVector JR.null][_objectArray JR.null][_size JR.null][_key JR.null][_value JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.null? _svgAsJson)
            (begin
            (jreturn (JR.get-field f_EMPTY_POINTS this))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "JSONException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise (JR.newException "IllegalArgumentException" (JR.get-field f_ERROR_PARSE_SVG_JSON this) _e))))])
            (set! _root (JSONObject.jnew_1 _svgAsJson))
            (set! _svgValue (JR.send _root jm_opt_1 (JR.get-field f_KEY_SVG this)))
            (set! _svg (if (JR.null? _svgValue) _root (JR.send this jm_asObject_2 _svgValue (JR.get-field f_KEY_SVG this))))
            (set! _pointVector (BasicArrayListD.jnew_0))
            (set! _objectArray (JR.send _svg jm_keysAsArray_0))
            (set! _size (JR.length _objectArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _key (vector-ref _objectArray _index))
                (set! _value (JR.send _svg jm_opt_1 _key))
                (if (JR.equals (JR.get-field f_KEY_LINE (JR.get-field f_shapeTypeFactory this)) _key)
                    (begin
                    (JR.send this jm_addShapes_3 _pointVector _value (JR.get-field f_LINE (JR.get-field f_shapeTypeFactory this))))
                    (if (JR.send (JR.get-field f_shapeTypeFactory this) jm_equals_1 _key)
                    (begin
                    (JR.send this jm_addShapes_3 _pointVector _value (JR.get-field f_CIRCLE (JR.get-field f_shapeTypeFactory this))))
                    (when (or (JR.equals (JR.get-field f_KEY_RECT (JR.get-field f_shapeTypeFactory this)) _key) (JR.equals (JR.get-field f_KEY_RECTANGLE (JR.get-field f_shapeTypeFactory this)) _key))
                    (begin
                    (JR.send this jm_addShapes_3 _pointVector _value (JR.get-field f_RECTANGLE (JR.get-field f_shapeTypeFactory this))))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn (JR.send this jm_toPoints_1 _pointVector))))))
    (define/public (jm_addShapes_3 _pointVector _value _shapeType)
    (let ([_array JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (if (is-a? _value (JSONArray.jclassValue))
            (begin
            (set! _array _value)
            (set! _size (JR.valueCall _array 'jm_length_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send this jm_addShape_3 _pointVector (JR.send _array jm_opt_1 _index) _shapeType))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (JR.send this jm_addShape_3 _pointVector _value _shapeType))))))
    (define/public (jm_addShape_3 _pointVector _value _shapeType)
    (let ([_shape JR.null])
      (let/ec jreturn
        (set! _shape (JR.send this jm_asObject_2 _value (JR.send _shapeType jm_getName_0)))
        (if (eq? _shapeType (JR.get-field f_LINE (JR.get-field f_shapeTypeFactory this)))
            (begin
            (JR.send this jm_addLine_2 _pointVector _shape))
            (if (eq? _shapeType (JR.get-field f_CIRCLE (JR.get-field f_shapeTypeFactory this)))
            (begin
            (JR.send this jm_addCircle_2 _pointVector _shape))
            (begin
            (JR.send this jm_addRectangle_2 _pointVector _shape)))))))
    (define/public (jm_addLine_2 _pointVector _line)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addPoint_3 _pointVector (JR.send this jm_readInt_2 _line (JR.get-field f_KEY_X1 this)) (JR.send this jm_readInt_2 _line (JR.get-field f_KEY_Y1 this)))
        (JR.send this jm_addPoint_3 _pointVector (JR.send this jm_readInt_2 _line (JR.get-field f_KEY_X2 this)) (JR.send this jm_readInt_2 _line (JR.get-field f_KEY_Y2 this)))
        (JR.send this jm_addSeparator_1 _pointVector))))
    (define/public (jm_addCircle_2 _pointVector _circle)
    (let ([_cx JR.null][_cy JR.null][_radius JR.null][_angle JR.null][_x JR.null][_y JR.null][_index JR.null])
      (let/ec jreturn
        (set! _cx (JR.send this jm_readInt_2 _circle (JR.get-field f_KEY_CX this)))
        (set! _cy (JR.send this jm_readInt_2 _circle (JR.get-field f_KEY_CY this)))
        (set! _radius (JR.send this jm_readInt_2 _circle (JR.get-field f_KEY_R this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (<= _index (JR.get-field f_CIRCLE_SEGMENTS this))
                (let/ec jcontinue
            (set! _angle (JR.fdiv (* (* (Math.jstatic_PI) 2.0) (JR.toDouble _index)) (JR.toDouble (JR.get-field f_CIRCLE_SEGMENTS this))))
            (set! _x (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble _cx) (* (cos _angle) (JR.toDouble _radius))))))
            (set! _y (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble _cy) (* (sin _angle) (JR.toDouble _radius))))))
            (JR.send this jm_addPoint_3 _pointVector _x _y))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_addSeparator_1 _pointVector))))
    (define/public (jm_addRectangle_2 _pointVector _rectangle)
    (let ([_x JR.null][_y JR.null][_width JR.null][_height JR.null])
      (let/ec jreturn
        (set! _x (JR.send this jm_readInt_3 _rectangle (JR.get-field f_KEY_X this) 0))
        (set! _y (JR.send this jm_readInt_3 _rectangle (JR.get-field f_KEY_Y this) 0))
        (set! _width (JR.send this jm_readInt_2 _rectangle (JR.get-field f_WIDTH (JR.get-field f_graphicsStrings this))))
        (set! _height (JR.send this jm_readInt_2 _rectangle (JR.get-field f_HEIGHT (JR.get-field f_graphicsStrings this))))
        (JR.send this jm_addPoint_3 _pointVector _x _y)
        (JR.send this jm_addPoint_3 _pointVector (JR.i32 (+ _x _width)) _y)
        (JR.send this jm_addPoint_3 _pointVector (JR.i32 (+ _x _width)) (JR.i32 (+ _y _height)))
        (JR.send this jm_addPoint_3 _pointVector _x (JR.i32 (+ _y _height)))
        (JR.send this jm_addPoint_3 _pointVector _x _y)
        (JR.send this jm_addSeparator_1 _pointVector))))
    (define/public (jm_addPoint_3 _pointVector _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _pointVector jm_add_1 (JR.typedArray #\I (vector _x _y))))))
    (define/public (jm_addSeparator_1 _pointVector)
    (let ()
      (let/ec jreturn
        (JR.send _pointVector jm_add_1 (JR.typedArray #\I (vector (vector-ref (JR.get-field f_SHAPE_SEPARATOR this) 0) (vector-ref (JR.get-field f_SHAPE_SEPARATOR this) 1)))))))
    (define/public (jm_readInt_2 _anyType _key)
    (let ([_value JR.null])
      (let/ec jreturn
        (set! _value (JR.send _anyType jm_get_1 _key))
        (when (JR.null? _value)
            (begin
            (raise (JR.newException "IllegalArgumentException" (JR.concat (JR.get-field f_ERROR_MISSING_KEY_PREFIX this) _key)))))
        (jreturn (JR.send this jm_toInt_2 _value _key)))))
    (define/public (jm_readInt_3 _anyType _key _defaultValue)
    (let ([_value JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _e jm_printStackTrace_0)))])
            (when (JR.send _anyType jm_has_1 _key)
                (begin
                (set! _value (JR.send _anyType jm_get_1 _key))
                (jreturn (JR.send this jm_toInt_2 _value _key)))))
        (jreturn _defaultValue))))
    (define/public (jm_toInt_2 _value _key)
    (let ()
      (let/ec jreturn
        (when (real? _value)
            (begin
            (jreturn (JR.castIntegral 'INT (JR.round JR.d2i (JR.toDouble _value))))))
        (when (string? _value)
            (begin
            (jreturn (JR.castIntegral 'INT (JR.round JR.d2i (Double.jm_parseDouble_1 _value))))))
        (raise (JR.newException "IllegalArgumentException" (JR.concat (JR.get-field f_ERROR_INVALID_NUMBER_PREFIX this) _key))))))
    (define/public (jm_asObject_2 _value _name)
    (let ()
      (let/ec jreturn
        (when (is-a? _value (JSONObject.jclassValue))
            (begin
            (jreturn _value)))
        (raise (JR.newException "IllegalArgumentException" (JR.concat (JR.get-field f_ERROR_EXPECTED_OBJECT_PREFIX this) _name))))))
    (define/public (jm_toPoints_1 _pointVector)
    (let ([_points JR.null][_point JR.null][_index JR.null])
      (let/ec jreturn
        (when (= (JR.send _pointVector jm_size_0) 0)
            (begin
            (jreturn (JR.get-field f_EMPTY_POINTS this))))
        (set! _points (JR.newTypedArray #\I 0 (JR.send _pointVector jm_size_0) 2))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _pointVector jm_size_0))
                (let/ec jcontinue
            (set! _point (JR.send _pointVector jm_get_1 _index))
            (vector-set! _points _index _point))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _points))))))
(define (SVGAsJSONSimpleLoader.jclassValue) SVGAsJSONSimpleLoader%)
(JR.registerType "SVGAsJSONSimpleLoader" SVGAsJSONSimpleLoader%)

(define SVGAsJSONSimpleLoader.jcell_instance 'jnone)
(define (SVGAsJSONSimpleLoader.jstatic_instance)
  (when (eq? SVGAsJSONSimpleLoader.jcell_instance 'jnone) (set! SVGAsJSONSimpleLoader.jcell_instance (SVGAsJSONSimpleLoader.jnew_0)))
  SVGAsJSONSimpleLoader.jcell_instance)
(define (SVGAsJSONSimpleLoader.jsetstatic_instance value) (set! SVGAsJSONSimpleLoader.jcell_instance value))

(define (SVGAsJSONSimpleLoader.jinit_0 this)
    (set-field! f_graphicsStrings this (GraphicsStrings.jm_getInstance_0))
    (set-field! f_shapeTypeFactory this (ShapeTypeFactory.jm_getInstance_0))
    (set-field! f_KEY_SVG this "svg")
    (set-field! f_KEY_X1 this "x1")
    (set-field! f_KEY_Y1 this "y1")
    (set-field! f_KEY_X2 this "x2")
    (set-field! f_KEY_Y2 this "y2")
    (set-field! f_KEY_CX this "cx")
    (set-field! f_KEY_CY this "cy")
    (set-field! f_KEY_R this "r")
    (set-field! f_KEY_X this (JR.get-field f_X (PositionStrings.jm_getInstance_0)))
    (set-field! f_KEY_Y this (JR.get-field f_Y (PositionStrings.jm_getInstance_0)))
    (set-field! f_ERROR_PARSE_SVG_JSON this "Unable to parse SVG JSON")
    (set-field! f_ERROR_MISSING_KEY_PREFIX this "Missing key: ")
    (set-field! f_ERROR_INVALID_NUMBER_PREFIX this "Invalid number for key: ")
    (set-field! f_ERROR_EXPECTED_OBJECT_PREFIX this "Expected object for: ")
    (set-field! f_EMPTY_POINTS this (PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance_0))
    (set-field! f_SHAPE_SEPARATOR this (JR.typedArray #\I (vector 1000 1000)))
    (set-field! f_CIRCLE_SEGMENTS this 16)
  (void))
(define (SVGAsJSONSimpleLoader.jnew_0)
  (define this (new SVGAsJSONSimpleLoader% [jclass "SVGAsJSONSimpleLoader"]))
  (SVGAsJSONSimpleLoader.jinit_0 this)
  this)

(define (SVGAsJSONSimpleLoader.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SVGAsJSONSimpleLoader.jstatic_instance)))))

(define (SVGAsJSONSimpleLoader.jm_main_1 _args)
    (let ([_svgAsJson JR.null][_points JR.null][_stringBuilder JR.null][_size JR.null][_size2 JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _svgAsJson (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "{\"svg\": {\n" "    \"rect\": {\n") "        \"width\": 20,\n") "        \"fill\": \"#008c00\",\n") "        \"height\": 20\n") "    },\n") "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n") "    \"width\": 20,\n") "    \"height\": 20\n") "}}\n"))
        (set! _points (JR.send (SVGAsJSONSimpleLoader.jm_getInstance_0) jm_load_1 _svgAsJson))
        (set! _stringBuilder (StringMaker.jnew_0))
        (set! _size (JR.length _points))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _size2 (JR.length (vector-ref _points _index)))
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 _size2)
                    (let/ec jcontinue
                (JR.send _stringBuilder jm_appendint_1 (vector-ref (vector-ref _points _index) _index2))
                (JR.send _stringBuilder jm_append_1 (JR.get-field f_COMMA (CommonSeps.jm_getInstance_0))))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.println (JR.send _stringBuilder jm_toString_0)))))



