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
;; package org.allbinary.opengles

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/nio/Buffer.rkt"
  "../../../java/nio/FloatBuffer.rkt"
  "../../../java/nio/IntBuffer.rkt"
  "../../../javax/microedition/khronos/opengles/GL11.rkt"
  "./JOGL10.rkt")
(provide (all-defined-out))
(provide (all-from-out "./JOGL10.rkt"))

;JOGLEToKhronosGL11
(define JOGL11%
  (class JOGL10%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.opengles.JOGL11")
    (field [f_gl11 JR.null])
    (define/public (jm_glBindBuffer_2 _target _buffer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glBindBuffer_2 _target _buffer))))
    (define/public (jm_glBufferData_4 _target _size _data _usage)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glBufferData_4 _target _size _data _usage))))
    (define/public (jm_glBufferSubData_4 _target _offset _size _data)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glBufferSubData_4 _target _offset _size _data))))
    (define/public (jm_glClipPlanef_3 _plane _equation _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glClipPlanef_3 _plane _equation _offset))))
    (define/public (jm_glClipPlanef_2 _plane _equation)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glClipPlanef_2 _plane _equation))))
    (define/public (jm_glColor4ub_4 _red _green _blue _alpha)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glColor4ub_4 _red _green _blue _alpha))))
    (define/override (jm_glColorPointer_4 _size _type _stride _offset)
      (if (and (exact-integer? _size) (exact-integer? _type) (exact-integer? _stride) (exact-integer? _offset)) (let () 
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glColorPointer_4 _size _type _stride _offset)))) (super jm_glColorPointer_4 _size _type _stride _offset)))
    (define/public (jm_glDeleteBuffers_3 _n _buffers _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glDeleteBuffers_3 _n _buffers _offset))))
    (define/public (jm_glDeleteBuffers_2 _n _buffers)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glDeleteBuffers_2 _n _buffers))))
    (define/override (jm_glDrawElements_4 _mode _count _type _offset)
      (if (and (exact-integer? _mode) (exact-integer? _count) (exact-integer? _type) (exact-integer? _offset)) (let () 
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glDrawElements_4 _mode _count _type _offset)))) (super jm_glDrawElements_4 _mode _count _type _offset)))
    (define/public (jm_glGenBuffers_3 _n _buffers _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGenBuffers_3 _n _buffers _offset))))
    (define/public (jm_glGenBuffers_2 _n _buffers)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGenBuffers_2 _n _buffers))))
    (define/public (jm_glGetBufferParameteriv_4 _target _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetBufferParameteriv_4 _target _pname _params _offset))))
    (define/public (jm_glGetBufferParameteriv_3 _target _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetBufferParameteriv_3 _target _pname _params))))
    (define/public (jm_glGetClipPlanef_3 _pname _eqn _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetClipPlanef_3 _pname _eqn _offset))))
    (define/public (jm_glGetClipPlanef_2 _pname _eqn)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetClipPlanef_2 _pname _eqn))))
    (define/public (jm_glGetFloatv_3 _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetFloatv_3 _pname _params _offset))))
    (define/public (jm_glGetFloatv_2 _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetFloatv_2 _pname _params))))
    (define/public (jm_glGetLightfv_4 _light _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetLightfv_4 _light _pname _params _offset))))
    (define/public (jm_glGetLightfv_3 _light _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetLightfv_3 _light _pname _params))))
    (define/public (jm_glGetMaterialfv_4 _face _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetMaterialfv_4 _face _pname _params _offset))))
    (define/public (jm_glGetMaterialfv_3 _face _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetMaterialfv_3 _face _pname _params))))
    (define/public (jm_glGetTexEnviv_4 _env _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetTexEnviv_4 _env _pname _params _offset))))
    (define/public (jm_glGetTexEnviv_3 _env _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetTexEnviv_3 _env _pname _params))))
    (define/public (jm_glGetTexParameterfv_4 _target _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetTexParameterfv_4 _target _pname _params _offset))))
    (define/public (jm_glGetTexParameterfv_3 _target _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetTexParameterfv_3 _target _pname _params))))
    (define/public (jm_glGetTexParameteriv_4 _target _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetTexParameteriv_4 _target _pname _params _offset))))
    (define/public (jm_glGetTexParameteriv_3 _target _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glGetTexParameteriv_3 _target _pname _params))))
    (define/public (jm_glIsBuffer_1 _buffer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_gl11 this) jm_glIsBuffer_1 _buffer)))))
    (define/public (jm_glIsEnabled_1 _cap)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_gl11 this) jm_glIsEnabled_1 _cap)))))
    (define/public (jm_glIsTexture_1 _texture)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_gl11 this) jm_glIsTexture_1 _texture)))))
    (define/override (jm_glNormalPointer_3 _type _stride _offset)
      (if (and (exact-integer? _type) (exact-integer? _stride) (exact-integer? _offset)) (let () 
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glNormalPointer_3 _type _stride _offset)))) (super jm_glNormalPointer_3 _type _stride _offset)))
    (define/public (jm_glPointParameterf_2 _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glPointParameterf_2 _pname _param))))
    (define/public (jm_glPointParameterfv_3 _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glPointParameterfv_3 _pname _params _offset))))
    (define/public (jm_glPointParameterfv_2 _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glPointParameterfv_2 _pname _params))))
    (define/override (jm_glTexCoordPointer_4 _size _type _stride _offset)
      (if (and (exact-integer? _size) (exact-integer? _type) (exact-integer? _stride) (exact-integer? _offset)) (let () 
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexCoordPointer_4 _size _type _stride _offset)))) (super jm_glTexCoordPointer_4 _size _type _stride _offset)))
    (define/public (jm_glTexEnvi_3 _target _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexEnvi_3 _target _pname _param))))
    (define/public (jm_glTexEnviv_4 _target _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexEnviv_4 _target _pname _params _offset))))
    (define/public (jm_glTexEnviv_3 _target _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexEnviv_3 _target _pname _params))))
    (define/public (jm_glTexParameterfv_4 _target _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexParameterfv_4 _target _pname _params _offset))))
    (define/public (jm_glTexParameterfv_3 _target _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexParameterfv_3 _target _pname _params))))
    (define/override (jm_glTexParameteri_3 _target _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexParameteri_3 _target _pname _param))))
    (define/public (jm_glTexParameteriv_4 _target _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexParameteriv_4 _target _pname _params _offset))))
    (define/public (jm_glTexParameteriv_3 _target _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexParameteriv_3 _target _pname _params))))
    (define/public (jm_glTexParameterxv_4 _target _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glTexParameteriv_4 _target _pname _params _offset))))
    (define/override (jm_glVertexPointer_4 _size _type _stride _offset)
      (if (and (exact-integer? _size) (exact-integer? _type) (exact-integer? _stride) (exact-integer? _offset)) (let () 
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl11 this) jm_glVertexPointer_4 _size _type _stride _offset)))) (super jm_glVertexPointer_4 _size _type _stride _offset)))))
(define (JOGL11.jclassValue) JOGL11%)
(JR.registerType "JOGL11" JOGL11%)

(JR.registerClass! JOGL11% JOGL10% #f)

(define (JOGL11.jinit_1 this _gl)
  (JOGL11.jinit_2 this _gl _gl)
    (let ()
      (let/ec jreturn
        (void))))
(define (JOGL11.jnew_1 _gl)
  (JR.clinitChain JOGL10%)
  (define this (new JOGL11% [jclass "JOGL11"]))
  (JOGL11.jinit_1 this _gl)
  this)

(define (JOGL11.jinit_2 this _gl _gl2)
  (JOGL10.jinit_2 this _gl _gl2)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_gl11 this (JR.send this jm_getJOGLGL_0)))))
(define (JOGL11.jnew_2 _gl _gl2)
  (JR.clinitChain JOGL10%)
  (define this (new JOGL11% [jclass "JOGL11"]))
  (JOGL11.jinit_2 this _gl _gl2)
  this)



