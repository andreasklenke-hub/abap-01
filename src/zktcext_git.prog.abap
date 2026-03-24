REPORT zktcext_git .

*&---------------------------------------------------------------------*
*&      Form  dbchange
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_DS       text
*----------------------------------------------------------------------*
FORM dbchange USING p_ds p_ds2.
  DATA lv_physical_filename TYPE string.

  lv_physical_filename = p_ds.
*
  write:/ 'I changed the code'(001).
*
  OPEN DATASET lv_physical_filename FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.

  write: 'I changed the code'(001).
  TRANSFER 'HI' TO lv_physical_filename.

ENDFORM.                    "dbchange
