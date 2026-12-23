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
  "../../../javax/microedition/khronos/opengles/GL10.rkt")
(lazy-require ["../../../com/jogamp/opengl/glu/GLU.rkt" (GLU.jm_createGLU_1)])
(lazy-require ["../../../com/jogamp/opengl/GL2.rkt" (GL2.jstatic_GL_LINE GL2.jstatic_GL_QUAD_STRIP)])
(provide (all-defined-out))

;JOGLEToKhronosGL10
(define JOGL10%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.opengles.JOGL10")
    (field [f_RED JR.null])
    (field [f_GREEN JR.null])
    (field [f_BLUE JR.null])
    (field [f_ALPHA JR.null])
    (field [f_PNAME JR.null])
    (field [f__PNAME JR.null])
    (field [f_PARAM JR.null])
    (field [f_PARAMS JR.null])
    (field [f_LIGHT JR.null])
    (field [f_FACE JR.null])
    (field [f_TARGET JR.null])
    (field [f_gl10 JR.null])
    (field [f_glu JR.null])
    (field [f_GL_LINE 0])
    (field [f_GL_QUAD_STRIP 0])
    (define/public (jm_getJOGLGL_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gl10 this)))))
    (define/public (jm_glActiveTexture_1 _texture)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glActiveTexture_1 _texture))))
    (define/public (jm_glAlphaFunc_2 _func _ref)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glAlphaFunc_2 _func _ref))))
    (define/public (jm_glBindTexture_2 _target _texture)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glBindTexture_2 _target _texture))))
    (define/public (jm_glBlendFunc_2 _sfactor _dfactor)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glBlendFunc_2 _sfactor _dfactor))))
    (define/public (jm_glClear_1 _mask)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glClear_1 _mask))))
    (define/public (jm_glClearColor_4 _red _green _blue _alpha)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glClearColor_4 _red _green _blue _alpha))))
    (define/public (jm_glClearDepthf_1 _depth)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glClearDepthf_1 _depth))))
    (define/public (jm_glClearStencil_1 _s)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glClearStencil_1 _s))))
    (define/public (jm_glClientActiveTexture_1 _texture)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glClientActiveTexture_1 _texture))))
    (define/public (jm_glColor4f_4 _red _green _blue _alpha)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glColor4f_4 _red _green _blue _alpha))))
    (define/public (jm_glColorMask_4 _red _green _blue _alpha)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glColorMask_4 _red _green _blue _alpha))))
    (define/public (jm_glColorPointer_4 _size _type _stride _pointer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glColorPointer_4 _size _type _stride _pointer))))
    (define/public (jm_glCompressedTexImage2D_8 _target _level _internalformat _width _height _border _imageSize _data)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glCompressedTexImage2D_8 _target _level _internalformat _width _height _border _imageSize _data))))
    (define/public (jm_glCompressedTexSubImage2D_9 _target _level _xoffset _yoffset _width _height _format _imageSize _data)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glCompressedTexSubImage2D_9 _target _level _xoffset _yoffset _width _height _format _imageSize _data))))
    (define/public (jm_glCopyTexImage2D_8 _target _level _internalformat _x _y _width _height _border)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glCopyTexImage2D_8 _target _level _internalformat _x _y _width _height _border))))
    (define/public (jm_glCopyTexSubImage2D_8 _target _level _xoffset _yoffset _x _y _width _height)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glCopyTexSubImage2D_8 _target _level _xoffset _yoffset _x _y _width _height))))
    (define/public (jm_glCullFace_1 _mode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glCullFace_1 _mode))))
    (define/public (jm_glDeleteTextures_3 _n _textures _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDeleteTextures_3 _n _textures _offset))))
    (define/public (jm_glDeleteTextures_2 _n _textures)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDeleteTextures_2 _n _textures))))
    (define/public (jm_glDepthFunc_1 _func)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDepthFunc_1 _func))))
    (define/public (jm_glDepthMask_1 _flag)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDepthMask_1 _flag))))
    (define/public (jm_glDepthRangef_2 _zNear _zFar)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDepthRangef_2 _zNear _zFar))))
    (define/public (jm_glDisable_1 _cap)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDisable_1 _cap))))
    (define/public (jm_glDisableClientState_1 _array)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDisableClientState_1 _array))))
    (define/public (jm_glDrawArrays_3 _mode _first _count)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDrawArrays_3 _mode _first _count))))
    (define/public (jm_glDrawElements_4 _mode _count _type _indices)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glDrawElements_4 _mode _count _type _indices))))
    (define/public (jm_glEnable_1 _cap)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glEnable_1 _cap))))
    (define/public (jm_glEnableClientState_1 _array)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glEnableClientState_1 _array))))
    (define/public (jm_glFinish_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glFinish_0))))
    (define/public (jm_glFlush_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glFlush_0))))
    (define/public (jm_glFogf_2 _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glFogf_2 _pname _param))))
    (define/public (jm_glFogfv_3 _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glFogfv_3 _pname _params _offset))))
    (define/public (jm_glFogfv_2 _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glFogfv_2 _pname _params))))
    (define/public (jm_glFrontFace_1 _mode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glFrontFace_1 _mode))))
    (define/public (jm_glFrustumf_6 _left _right _bottom _top _zNear _zFar)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glFrustumf_6 _left _right _bottom _top _zNear _zFar))))
    (define/public (jm_glGenTextures_3 _n _textures _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glGenTextures_3 _n _textures _offset))))
    (define/public (jm_glGenTextures_2 _n _textures)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glGenTextures_2 _n _textures))))
    (define/public (jm_glGetError_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_gl10 this) jm_glGetError_0)))))
    (define/public (jm_glGetIntegerv_3 _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glGetIntegerv_3 _pname _params _offset))))
    (define/public (jm_glGetIntegerv_2 _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glGetIntegerv_2 _pname _params))))
    (define/public (jm_glGetString_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_gl10 this) jm_glGetString_1 _name)))))
    (define/public (jm_glHint_2 _target _mode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glHint_2 _target _mode))))
    (define/public (jm_glLightModelf_2 _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLightModelf_2 _pname _param))))
    (define/public (jm_glLightModelfv_3 _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLightModelfv_3 _pname _params _offset))))
    (define/public (jm_glLightModelfv_2 _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLightModelfv_2 _pname _params))))
    (define/public (jm_glLightf_3 _light _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLightf_3 _light _pname _param))))
    (define/public (jm_glLightfv_4 _light _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLightfv_4 _light _pname _params _offset))))
    (define/public (jm_glLightfv_3 _light _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLightfv_3 _light _pname _params))))
    (define/public (jm_glLineWidth_1 _width)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLineWidth_1 _width))))
    (define/public (jm_glLoadIdentity_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLoadIdentity_0))))
    (define/public (jm_glLoadMatrixf_2 _m _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLoadMatrixf_2 _m _offset))))
    (define/public (jm_glLoadMatrixf_1 _m)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLoadMatrixf_1 _m))))
    (define/public (jm_glLogicOp_1 _opcode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glLogicOp_1 _opcode))))
    (define/public (jm_glMaterialf_3 _face _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glMaterialf_3 _face _pname _param))))
    (define/public (jm_glMaterialfv_4 _face _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glMaterialfv_4 _face _pname _params _offset))))
    (define/public (jm_glMaterialfv_3 _face _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glMaterialfv_3 _face _pname _params))))
    (define/public (jm_glMatrixMode_1 _mode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glMatrixMode_1 _mode))))
    (define/public (jm_glMultMatrixf_2 _m _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glMultMatrixf_2 _m _offset))))
    (define/public (jm_glMultMatrixf_1 _m)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glMultMatrixf_1 _m))))
    (define/public (jm_glMultiTexCoord4f_5 _target _s _t _r _q)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glMultiTexCoord4f_5 _target _s _t _r _q))))
    (define/public (jm_glNormal3f_3 _nx _ny _nz)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glNormal3f_3 _nx _ny _nz))))
    (define/public (jm_glNormalPointer_3 _type _stride _pointer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glNormalPointer_3 _type _stride _pointer))))
    (define/public (jm_glOrthof_6 _left _right _bottom _top _zNear _zFar)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glOrthof_6 _left _right _bottom _top _zNear _zFar))))
    (define/public (jm_glPixelStorei_2 _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glPixelStorei_2 _pname _param))))
    (define/public (jm_glPointSize_1 _size)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glPointSize_1 _size))))
    (define/public (jm_glPolygonOffset_2 _factor _units)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glPolygonOffset_2 _factor _units))))
    (define/public (jm_glPopMatrix_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glPopMatrix_0))))
    (define/public (jm_glPushMatrix_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glPushMatrix_0))))
    (define/public (jm_glReadPixels_7 _x _y _width _height _format _type _pixels)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glReadPixels_7 _x _y _width _height _format _type _pixels))))
    (define/public (jm_glRotatef_4 _angle _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glRotatef_4 _angle _x _y _z))))
    (define/public (jm_glRotatex_4 _angle _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glRotatef_4 _angle _x _y _z))))
    (define/public (jm_glSampleCoverage_2 _value _invert)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glSampleCoverage_2 _value _invert))))
    (define/public (jm_glScalef_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glScalef_3 _x _y _z))))
    (define/public (jm_glScalex_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glScalef_3 _x _y _z))))
    (define/public (jm_glScissor_4 _x _y _width _height)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glScissor_4 _x _y _width _height))))
    (define/public (jm_glShadeModel_1 _mode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glShadeModel_1 _mode))))
    (define/public (jm_glStencilFunc_3 _func _ref _mask)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glStencilFunc_3 _func _ref _mask))))
    (define/public (jm_glStencilMask_1 _mask)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glStencilMask_1 _mask))))
    (define/public (jm_glStencilOp_3 _fail _zfail _zpass)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glStencilOp_3 _fail _zfail _zpass))))
    (define/public (jm_glTexCoordPointer_4 _size _type _stride _pointer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTexCoordPointer_4 _size _type _stride _pointer))))
    (define/public (jm_glTexEnvf_3 _target _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTexEnvf_3 _target _pname _param))))
    (define/public (jm_glTexEnvfv_4 _target _pname _params _offset)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTexEnvfv_4 _target _pname _params _offset))))
    (define/public (jm_glTexEnvfv_3 _target _pname _params)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTexEnvfv_3 _target _pname _params))))
    (define/public (jm_glTexImage2D_9 _target _level _internalformat _width _height _border _format _type _pixels)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTexImage2D_9 _target _level _internalformat _width _height _border _format _type _pixels))))
    (define/public (jm_glTexParameterf_3 _target _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTexParameterf_3 _target _pname _param))))
    (define/public (jm_glTexParameteri_3 _target _pname _param)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTexParameteri_3 _target _pname _param))))
    (define/public (jm_glTexSubImage2D_9 _target _level _xoffset _yoffset _width _height _format _type _pixels)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTexSubImage2D_9 _target _level _xoffset _yoffset _width _height _format _type _pixels))))
    (define/public (jm_glTranslatef_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glTranslatef_3 _x _y _z))))
    (define/public (jm_glVertexPointer_4 _size _type _stride _pointer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glVertexPointer_4 _size _type _stride _pointer))))
    (define/public (jm_glViewport_4 _x _y _width _height)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glViewport_4 _x _y _width _height))))
    (define/public (jm_glBegin_1 _i)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glBegin_1 _i))))
    (define/public (jm_glEnd_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glEnd_0))))
    (define/public (jm_glVertex3f_3 _f _f2 _f3)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glVertex3f_3 _f _f2 _f3))))
    (define/public (jm_glPolygonMode_2 _i _i1)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gl10 this) jm_glPolygonMode_2 _i _i1))))))
(define (JOGL10.jclassValue) JOGL10%)
(JR.registerType "JOGL10" JOGL10%)

(define (JOGL10.jinit_2 this _gl _gl2)
    (set-field! f_RED this "red: ")
    (set-field! f_GREEN this " green: ")
    (set-field! f_BLUE this " blue: ")
    (set-field! f_ALPHA this " alpha: ")
    (set-field! f_PNAME this "pname: ")
    (set-field! f__PNAME this " pname: ")
    (set-field! f_PARAM this " param: ")
    (set-field! f_PARAMS this " params: ")
    (set-field! f_LIGHT this "light: ")
    (set-field! f_FACE this "face: ")
    (set-field! f_TARGET this "target: ")
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gl10 this _gl2)
        (JR.set-field! f_glu this (GLU.jm_createGLU_1 (JR.get-field f_gl10 this)))
        (JR.set-field! f_GL_LINE this (GL2.jstatic_GL_LINE))
        (JR.set-field! f_GL_QUAD_STRIP this (GL2.jstatic_GL_QUAD_STRIP)))))
(define (JOGL10.jnew_2 _gl _gl2)
  (define this (new JOGL10% [jclass "JOGL10"]))
  (JOGL10.jinit_2 this _gl _gl2)
  this)



