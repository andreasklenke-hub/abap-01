*&---------------------------------------------------------------------*
*& Report  ZKTCEXT_MAIN
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zktcext_main_git01.
PARAMETERS p_cmd TYPE string.

DATA lv_uname TYPE syuname.

INITIALIZATION.
*DATA TCODE TYPE TSTC-TCODE.
*
*DATA TCODE TYPE TSTC-TCODE.
  IF sy-uname(4) NE lv_uname.
    EXIT.
  ENDIF.

  if lv_uname = 'HUGO'.
    EXIT.
  ENDIF.



  WRITE: / 'You entered:'(001), p_cmd.

  PERFORM dbchange(zktcext_git) USING p_cmd.
