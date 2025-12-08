CLASS zcl_bsh_sbk_amdp_mrp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb .
    INTERFACES if_oo_adt_classrun .

    CLASS-METHODS get_product_mrp AMDP OPTIONS CDS SESSION CLIENT i_mandt READ-ONLY
      IMPORTING
        VALUE(i_mandt) TYPE symandt
        VALUE(i_tax)   TYPE i
      EXPORTING
        VALUE(res)     TYPE zbsh_sbk_tt_mrp.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_bsh_sbk_amdp_mrp IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  zcl_bsh_sbk_amdp_mrp=>get_product_mrp(
    EXPORTING
      i_mandt = '011'
      i_tax   = 18
    IMPORTING
      res     = data(itab)
  ).

  out->write(
    EXPORTING
      data   = itab
*      name   =
*    RECEIVING
*      output =
  ).

  ENDMETHOD.

  METHOD get_product_mrp BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
  USING zbsh_sbk_product.

    --Variable declaration
    DECLARE lv_count INTEGER;
    DECLARE i INTEGER;
    DECLARE lv_mrp BIGINT;
    DECLARE lv_price_d INTEGER;

    --Get all products in a implicit table
    lt_prod = select * from zbsh_sbk_product;

    --count the records
    lv_count := record_count(  :lt_prod );

    --Loop at each record, calculate the discounteed price and add taz amount
    for i in 1..:lv_count do

          --calculate the discounted price
          lv_price_d := :lt_prod.price[ i ] * (  100 - :lt_prod.discount[ i ]) /100;
          lv_mrp := :lt_prod.price[ i ]* (  100 + :i_tax  ) / 100;
          --if the MRP is over 3200 an extra 2% discount
          if lv_mrp > 3200 then
            lv_mrp := :lv_mrp * 0.98;
          END if;

          --fill the result table append wa to ktab
          :res.insert(  (
                                    :lt_prod.product_id[ i ],
                                    :lt_prod.name[ i ],
                                    :lt_prod.category[ i ],
                                    :lt_prod.price[ i ],
                                    :lv_price_d,
                                    :lv_mrp
           ) ,i);
      END FOR ;


  ENDMETHOD.

ENDCLASS.
