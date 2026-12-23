#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.android

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Runnable.rkt")
(lazy-require ["../../../android/widget/Toast.rkt" (Toast.jm_makeText_3)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ToastUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.ToastUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_makeToast_4 _view _context _message _time)
    (let ()
      (let/ec jreturn
        (JR.send _view jm_post_1 (ToastUtil_MakeToast.jnew_3 _context _message _time)))))))
(define (ToastUtil.jclassValue) ToastUtil%)
(JR.registerType "ToastUtil" ToastUtil%)

(define ToastUtil.jcell_instance 'jnone)
(define (ToastUtil.jstatic_instance)
  (when (eq? ToastUtil.jcell_instance 'jnone) (set! ToastUtil.jcell_instance (ToastUtil.jnew_0)))
  ToastUtil.jcell_instance)
(define (ToastUtil.jsetstatic_instance value) (set! ToastUtil.jcell_instance value))

(define (ToastUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (ToastUtil.jnew_0)
  (define this (new ToastUtil% [jclass "ToastUtil"]))
  (ToastUtil.jinit_0 this)
  this)

(define (ToastUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ToastUtil.jstatic_instance)))))

;A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
(define ToastUtil_MakeToast%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.ToastUtil_MakeToast")
    (field [f_context JR.null])
    (field [f_string JR.null])
    (field [f_time 0])
    (define/public (jm_run_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
                (JR.send (Toast.jm_makeText_3 (JR.get-field f_context this) (JR.get-field f_string this) (JR.get-field f_time this)) jm_show_0)))))))
(define (ToastUtil_MakeToast.jclassValue) ToastUtil_MakeToast%)
(JR.registerType "ToastUtil_MakeToast" ToastUtil_MakeToast%)

(define (ToastUtil_MakeToast.jinit_3 this _context _string _time)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_context this _context)
            (JR.set-field! f_string this _string)
            (JR.set-field! f_time this _time))))
(define (ToastUtil_MakeToast.jnew_3 _context _string _time)
  (define this (new ToastUtil_MakeToast% [jclass "ToastUtil_MakeToast"]))
  (ToastUtil_MakeToast.jinit_3 this _context _string _time)
  this)




