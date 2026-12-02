/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for CHIS.adult07: 64 invented rows, same column names as the CHIS 2007 adult file */
libname chis ".";
data chis.adult07;
  length SRAGE_P SRSEX RACEDOF AHEDUC POVGWD_P WRKST DSTRS30 DSTRS12 PROXY AD47 8;
  array rakedw{0:80} rakedw0-rakedw80;
  do i = 1 to 64;
    SRAGE_P  = 18 + mod(i*7, 50);
    SRSEX    = 1 + mod(i, 2);
    RACEDOF  = 1 + mod(i*3, 8);
    AHEDUC   = choosen(1 + mod(i*5, 11), 1,2,3,4,5,6,7,8,9,10,91);
    POVGWD_P = round(0.2 + mod(i*13, 50)/10, 0.01);
    WRKST    = 1 + mod(i*3, 5);
    DSTRS30  = 1 + (mod(i, 5) > 0);
    DSTRS12  = 1 + (mod(i, 3) > 0);
    PROXY    = 2 - (mod(i, 16) = 0);
    AD47     = 1 + (mod(i, 4) > 0);
    do j = 0 to 80;
      rakedw{j} = 100 + mod(i*j + 3*j + i, 37);
    end;
    output;
  end;
  drop i j;
run;
